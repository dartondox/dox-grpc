import 'proto_ast.dart';
import 'proto_parser.dart';

/// A message or an enum that a field or a method can name
class ProtoType {
  ProtoType({
    required this.fullName,
    required this.dartName,
    required this.file,
    this.message,
    this.enumType,
  });

  /// eg. `pkg.Outer.Inner`
  final String fullName;

  /// eg. `Outer_Inner`
  final String dartName;

  /// the file that has it
  final ProtoFile file;
  final ProtoMessage? message;
  final ProtoEnum? enumType;

  bool get isEnum => enumType != null;
}

/// All the files of one build, and the names in them
class ProtoSchema {
  final Map<String, ProtoFile> files = <String, ProtoFile>{};
  final Map<String, ProtoType> _types = <String, ProtoType>{};

  /// Adds [file] and its messages and enums. Throws on a name used twice.
  void add(ProtoFile file) {
    files[file.path] = file;
    for (ProtoMessage m in file.messages) {
      _addMessage(file, m, '');
    }
    for (ProtoEnum e in file.enums) {
      _addEnum(file, e, '');
    }
  }

  void _addMessage(ProtoFile file, ProtoMessage m, String outer) {
    String dart = '$outer${DartNames.className(m.name)}';
    _put(
      ProtoType(fullName: m.fullName, dartName: dart, file: file, message: m),
    );
    for (ProtoMessage inner in m.messages) {
      _addMessage(file, inner, '${dart}_');
    }
    for (ProtoEnum e in m.enums) {
      _addEnum(file, e, '${dart}_');
    }
  }

  void _addEnum(ProtoFile file, ProtoEnum e, String outer) {
    _put(
      ProtoType(
        fullName: e.fullName,
        dartName: '$outer${DartNames.className(e.name)}',
        file: file,
        enumType: e,
      ),
    );
  }

  void _put(ProtoType type) {
    ProtoType? other = _types[type.fullName];
    if (other != null) {
      throw ProtoSyntaxError(
        type.file.path,
        0,
        0,
        '"${type.fullName}" is also in ${other.file.path}',
      );
    }
    _types[type.fullName] = type;
  }

  /// The type that [name] means in [scope] (a message or package name),
  /// by the protobuf rules: the inner scope first, then each outer one.
  /// A name that starts with `.` is from the root.
  ProtoType resolve(String name, String scope, ProtoFile from) {
    ProtoType? found;
    if (name.startsWith('.')) {
      found = _types[name.substring(1)];
    } else {
      String first = name.split('.').first;
      String rest = name.substring(first.length);
      String s = scope;
      while (true) {
        String candidate = s.isEmpty ? first : '$s.$first';
        // the first part must name something in this scope (a type, or a
        // package), then the rest is looked up inside it
        ProtoType? hit = _types['$candidate$rest'];
        if (hit != null) {
          found = hit;
          break;
        }
        if (s.isEmpty) break;
        int dot = s.lastIndexOf('.');
        s = dot < 0 ? '' : s.substring(0, dot);
      }
    }
    if (found == null) {
      throw ProtoSyntaxError(from.path, 0, 0, 'Unknown type "$name"');
    }
    if (found.file != from && !_sees(from, found.file)) {
      throw ProtoSyntaxError(
        from.path,
        0,
        0,
        '"$name" is in ${found.file.path}: import it',
      );
    }
    return found;
  }

  /// true when [from] imports [target]
  bool _sees(ProtoFile from, ProtoFile target) {
    return from.imports.contains(target.path);
  }
}

/// Dart names, the same as protoc makes them where it matters to apps
abstract final class DartNames {
  static const Set<String> _keywords = <String>{
    'abstract',
    'as',
    'assert',
    'async',
    'await',
    'base',
    'break',
    'case',
    'catch',
    'class',
    'const',
    'continue',
    'covariant',
    'default',
    'deferred',
    'do',
    'dynamic',
    'else',
    'enum',
    'export',
    'extends',
    'extension',
    'external',
    'factory',
    'false',
    'final',
    'finally',
    'for',
    'Function',
    'get',
    'hide',
    'if',
    'implements',
    'import',
    'in',
    'interface',
    'is',
    'late',
    'library',
    'mixin',
    'new',
    'null',
    'of',
    'on',
    'operator',
    'part',
    'required',
    'rethrow',
    'return',
    'sealed',
    'set',
    'show',
    'static',
    'super',
    'switch',
    'sync',
    'this',
    'throw',
    'true',
    'try',
    'type',
    'typedef',
    'var',
    'void',
    'when',
    'while',
    'with',
    'yield',
  };

  /// names that the generated class has itself
  static const Set<String> _members = <String>{
    'hashCode',
    'runtimeType',
    'toString',
    'noSuchMethod',
    'wireSize',
    'writeTo',
    'writeToBuffer',
    'fromBuffer',
    'info_',
  };

  /// names that a generated enum has itself
  static const Set<String> _enumMembers = <String>{
    'value',
    'values',
    'valueOf',
    'name',
    'hashCode',
    'runtimeType',
    'toString',
    'noSuchMethod',
  };

  /// the name of an enum value: `_` after a keyword or a member name
  static String enumValueName(String name) {
    return _keywords.contains(name) || _enumMembers.contains(name)
        ? '${name}_'
        : name;
  }

  static String className(String name) {
    return _keywords.contains(name) ? '${name}_' : name;
  }

  /// `delay_ms` → `delayMs`
  static String fieldName(String name) {
    String camel = _camel(name);
    if (_keywords.contains(camel) || _members.contains(camel)) {
      return '${camel}_';
    }
    return camel;
  }

  /// `delay_ms` → `DelayMs`, for `hasDelayMs()`
  static String upperName(String name) {
    String camel = _camel(name);
    return camel.isEmpty ? camel : camel[0].toUpperCase() + camel.substring(1);
  }

  /// the method name of an rpc: `GetSum` → `getSum`
  static String methodName(String name) {
    String camel = name.isEmpty
        ? name
        : name[0].toLowerCase() + name.substring(1);
    return _keywords.contains(camel) ? '${camel}_' : camel;
  }

  static String _camel(String name) {
    StringBuffer out = StringBuffer();
    bool upper = false;
    for (int i = 0; i < name.length; i++) {
      String c = name[i];
      if (c == '_') {
        upper = out.isNotEmpty;
        continue;
      }
      out.write(upper ? c.toUpperCase() : c);
      upper = false;
    }
    String s = out.toString();
    return s.isEmpty ? s : s[0].toLowerCase() + s.substring(1);
  }
}
