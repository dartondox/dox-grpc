import 'proto_ast.dart';
import 'proto_schema.dart';

/// The Dart files of one `.proto` file, with the same names as protoc:
/// `x.pb.dart` (messages), `x.pbenum.dart` (enums) and `x.pbgrpc.dart`
/// (services).
class GeneratedFiles {
  GeneratedFiles(this.pb, this.pbenum, this.pbgrpc);

  final String pb;
  final String pbenum;

  /// null when the file has no service
  final String? pbgrpc;
}

/// how one scalar type is read, sized and written
class _Scalar {
  const _Scalar(
    this.dart,
    this.wire,
    this.read,
    this.write,
    this.fixedSize,
    this.zero,
  );

  final String dart;

  /// the wire type
  final int wire;

  /// the read call on the reader `r`
  final String read;

  /// the write call: `$pb.Pb.<write>(out, at, v)`
  final String write;

  /// bytes of one value, 0 when it is a varint
  final int fixedSize;

  /// the default value
  final String zero;
}

const Map<String, _Scalar> _scalars = <String, _Scalar>{
  'double': _Scalar(r'$core.double', 1, 'double_()', 'double_', 8, '0.0'),
  'float': _Scalar(r'$core.double', 5, 'float()', 'float', 4, '0.0'),
  'int32': _Scalar(r'$core.int', 0, 'int32()', 'varint', 0, '0'),
  'int64': _Scalar(r'$core.int', 0, 'varint()', 'varint', 0, '0'),
  'uint32': _Scalar(r'$core.int', 0, 'uint32()', 'varint', 0, '0'),
  'uint64': _Scalar(r'$core.int', 0, 'varint()', 'varint', 0, '0'),
  'sint32': _Scalar(r'$core.int', 0, 'sint32()', 'varint', 0, '0'),
  'sint64': _Scalar(r'$core.int', 0, 'sint64()', 'varint', 0, '0'),
  'fixed32': _Scalar(r'$core.int', 5, 'fixed32()', 'fixed32', 4, '0'),
  'fixed64': _Scalar(r'$core.int', 1, 'fixed64()', 'fixed64', 8, '0'),
  'sfixed32': _Scalar(r'$core.int', 5, 'sfixed32()', 'fixed32', 4, '0'),
  'sfixed64': _Scalar(r'$core.int', 1, 'fixed64()', 'fixed64', 8, '0'),
  'bool': _Scalar(r'$core.bool', 0, 'boolean()', 'varint', 0, 'false'),
};

enum _Kind { scalar, string, bytes, enumType, message }

/// a field type, resolved
class _Type {
  _Type(this.kind, this.dart, {this.scalar, this.proto, this.type});

  final _Kind kind;
  final String dart;
  final _Scalar? scalar;

  /// the scalar name as written (`sint32`)
  final String? proto;
  final ProtoType? type;

  bool get isZigzag => proto == 'sint32' || proto == 'sint64';

  bool get packable => kind == _Kind.scalar || kind == _Kind.enumType;

  int get wire => switch (kind) {
    _Kind.scalar => scalar!.wire,
    _Kind.enumType => 0,
    _ => 2,
  };

  String get zero => switch (kind) {
    _Kind.scalar => scalar!.zero,
    _Kind.string => "''",
    _Kind.bytes => r'const <$core.int>[]',
    _Kind.enumType => '$dart(${type!.enumType!.values.first.number})',
    _Kind.message => '$dart()',
  };
}

/// the helpers of protoc for some well-known types, by full name
const Map<String, String> _extras = <String, String>{
  'google.protobuf.Timestamp': r'''
  /// [time] as a Timestamp, like protoc
  factory Timestamp.fromDateTime($core.DateTime time) {
    $core.int micros = time.microsecondsSinceEpoch;
    $core.int seconds = micros ~/ 1000000;
    $core.int rest = micros - seconds * 1000000;
    if (rest < 0) {
      seconds -= 1;
      rest += 1000000;
    }
    return Timestamp(seconds: seconds, nanos: rest * 1000);
  }

  /// the time in UTC, like protoc
  $core.DateTime toDateTime() => $core.DateTime.fromMicrosecondsSinceEpoch(
    seconds * 1000000 + nanos ~/ 1000,
    isUtc: true,
  );

''',
  'google.protobuf.Duration': r'''
  /// [duration] as a Duration message, like protoc
  factory Duration.fromDart($core.Duration duration) {
    $core.int micros = duration.inMicroseconds;
    $core.int seconds = micros ~/ 1000000;
    return Duration(
      seconds: seconds,
      nanos: (micros - seconds * 1000000) * 1000,
    );
  }

  /// the Dart Duration, like protoc
  $core.Duration toDart() =>
      $core.Duration(microseconds: seconds * 1000000 + nanos ~/ 1000);

''',
};

/// Writes the Dart code of one `.proto` file
class DartWriter {
  DartWriter(this._schema, this._file, {required this.importOf});

  final ProtoSchema _schema;
  final ProtoFile _file;

  /// the Dart import of the `.pb.dart` file of another `.proto` file
  final String Function(String protoPath) importOf;

  /// files this one needs, by their import
  final Set<String> _imports = <String>{};

  GeneratedFiles write() {
    String base = _baseName(_file.path);
    StringBuffer enums = StringBuffer();
    StringBuffer messages = StringBuffer();
    for (ProtoEnum e in _file.enums) {
      _enum(enums, e, DartNames.className(e.name));
    }
    for (ProtoMessage m in _file.messages) {
      _message(messages, enums, m, DartNames.className(m.name));
    }

    String pbenum = '${_header()}$_coreImport\n${enums.toString()}';

    StringBuffer pb = StringBuffer(_header())
      ..writeln("import 'dart:typed_data' as \$typed;")
      ..writeln()
      ..writeln("import 'package:dox_grpc/dox_grpc.dart' as \$pb;")
      ..writeln();
    String ownEnums = "import '$base.pbenum.dart';";
    List<String> imports = <String>[ownEnums, ..._imports.toList()..sort()];
    for (String i in imports) {
      pb.writeln(i);
    }
    pb
      ..writeln()
      ..writeln("export '$base.pbenum.dart';")
      ..writeln()
      ..writeln(_coreImport)
      ..write(messages);

    String? pbgrpc;
    if (_file.services.isNotEmpty) pbgrpc = _services(base);
    return GeneratedFiles(pb.toString(), pbenum, pbgrpc);
  }

  static const String _coreImport = "import 'dart:core' as \$core;\n";

  String _header() =>
      '// Made by dox_grpc from ${_file.path}. Do not edit: run build_runner.\n'
      '// ignore_for_file: type=lint, unused_import, unused_element\n\n';

  static String _baseName(String path) {
    String name = path.split('/').last;
    return name.endsWith('.proto') ? name.substring(0, name.length - 6) : name;
  }

  // ---- enums ----

  void _enum(StringBuffer out, ProtoEnum e, String dart) {
    out
      ..writeln(
        '/// enum ${e.fullName}. A value this code does not know is kept.',
      )
      ..writeln('extension type const $dart(\$core.int value) {');
    Set<int> seen = <int>{};
    for (ProtoEnumValue v in e.values) {
      out.writeln(
        '  static const $dart ${DartNames.enumValueName(v.name)} = $dart(${v.number});',
      );
    }
    out
      ..writeln()
      ..writeln('  static const \$core.List<$dart> values = <$dart>[');
    for (ProtoEnumValue v in e.values) {
      if (seen.add(v.number)) {
        out.writeln('    ${DartNames.enumValueName(v.name)},');
      }
    }
    out
      ..writeln('  ];')
      ..writeln()
      ..writeln(
        '  /// the value of [number], or null when this code does not know it',
      )
      ..writeln(
        '  static $dart? valueOf(\$core.int number) => switch (number) {',
      );
    seen.clear();
    for (ProtoEnumValue v in e.values) {
      if (seen.add(v.number)) {
        out.writeln('    ${v.number} => ${DartNames.enumValueName(v.name)},');
      }
    }
    out
      ..writeln('    _ => null,')
      ..writeln('  };')
      ..writeln()
      ..writeln('  /// the name in the .proto file, or the number')
      ..writeln('  \$core.String get name => switch (value) {');
    seen.clear();
    for (ProtoEnumValue v in e.values) {
      if (seen.add(v.number)) out.writeln("    ${v.number} => '${v.name}',");
    }
    out
      ..writeln("    _ => '\$value',")
      ..writeln('  };')
      ..writeln('}')
      ..writeln();
  }

  // ---- messages ----

  _Type _typeOf(String name, ProtoMessage m) {
    _Scalar? s = _scalars[name];
    if (s != null) return _Type(_Kind.scalar, s.dart, scalar: s, proto: name);
    if (name == 'string') return _Type(_Kind.string, r'$core.String');
    if (name == 'bytes') return _Type(_Kind.bytes, r'$core.List<$core.int>');
    ProtoType t = _schema.resolve(name, m.fullName, _file);
    if (t.file != _file) _imports.add("import '${importOf(t.file.path)}';");
    return _Type(
      t.isEnum ? _Kind.enumType : _Kind.message,
      t.dartName,
      type: t,
    );
  }

  /// true when the field knows if it was set: a message, a oneof member,
  /// `optional`, or any proto2 field that is not repeated
  bool _hasPresence(ProtoField f, _Type t) {
    if (f.isRepeated) return false;
    if (t.kind == _Kind.message || f.oneof != null) return true;
    if (f.label == ProtoLabel.optional || f.label == ProtoLabel.required) {
      return true;
    }
    return !_file.isProto3;
  }

  bool _packed(ProtoField f, _Type t) {
    if (!f.isRepeated || f.isMap || !t.packable) return false;
    return f.packed ?? _file.isProto3;
  }

  void _message(
    StringBuffer out,
    StringBuffer enums,
    ProtoMessage m,
    String dart,
  ) {
    for (ProtoEnum e in m.enums) {
      _enum(enums, e, '${dart}_${DartNames.className(e.name)}');
    }
    List<_FieldCode> fields = <_FieldCode>[
      for (ProtoField f in m.fields) _fieldCode(f, m),
    ];
    // written in field number order, as protobuf asks
    List<_FieldCode> byNumber = fields.toList()..sort(_FieldCode.byNumber);

    // oneof kinds
    for (ProtoOneof o in m.oneofs) {
      String kind = '${dart}_${DartNames.upperName(o.name)}';
      out.writeln('enum $kind {');
      for (ProtoField f in o.fields) {
        out.writeln('  ${_caseName(f, m)},');
      }
      out
        ..writeln('  notSet,')
        ..writeln('}')
        ..writeln();
    }

    out
      ..writeln('/// message ${m.fullName}')
      ..writeln('class $dart implements \$pb.DoxMessage {');

    // constructor
    if (fields.isEmpty) {
      out.writeln('  $dart();');
    } else {
      out.writeln('  $dart({');
      for (_FieldCode f in fields) {
        out.writeln('    ${f.paramType}? ${f.name},');
      }
      out.writeln('  }) {');
      for (_FieldCode f in fields) {
        if (f.field.isRepeated) {
          out.writeln(
            f.field.isMap
                ? '    if (${f.name} != null) this.${f.name}.addEntries(${f.name});'
                : '    if (${f.name} != null) this.${f.name}.addAll(${f.name});',
          );
        } else {
          out.writeln('    if (${f.name} != null) this.${f.name} = ${f.name};');
        }
      }
      out.writeln('  }');
    }
    out
      ..writeln()
      ..writeln('  factory $dart.fromBuffer(\$core.List<\$core.int> bytes) =>')
      ..writeln('      \$read(\$pb.PbReader(bytes));')
      ..writeln()
      ..writeln('  static $dart \$decode(\$core.List<\$core.int> bytes) =>')
      ..writeln('      \$read(\$pb.PbReader(bytes));')
      ..writeln()
      ..writeln('  /// for a service method: [m] as bytes')
      ..writeln(
        '  static \$core.List<\$core.int> \$encode($dart m) => \$pb.Pb.toBytes(m);',
      )
      ..writeln();

    // oneof storage
    for (ProtoOneof o in m.oneofs) {
      String n = DartNames.fieldName(o.name);
      String kind = '${dart}_${DartNames.upperName(o.name)}';
      out
        ..writeln('  \$core.int _${n}Case = 0;')
        ..writeln('  \$core.Object? _$n;')
        ..writeln()
        ..writeln(
          '  $kind which${DartNames.upperName(o.name)}() => switch (_${n}Case) {',
        );
      for (ProtoField f in o.fields) {
        out.writeln('    ${f.number} => $kind.${_caseName(f, m)},');
      }
      out
        ..writeln('    _ => $kind.notSet,')
        ..writeln('  };')
        ..writeln()
        ..writeln('  void clear${DartNames.upperName(o.name)}() {')
        ..writeln('    _${n}Case = 0;')
        ..writeln('    _$n = null;')
        ..writeln('  }')
        ..writeln();
    }

    for (_FieldCode f in fields) {
      out.write(f.members);
    }
    out.write(_extras[m.fullName] ?? '');

    // size
    out
      ..writeln('  /// the size of the last [wireSize], for an outer message')
      ..writeln('  \$core.int \$cachedSize = 0;')
      ..writeln()
      ..writeln('  @\$core.override')
      ..writeln('  \$core.int get wireSize {')
      ..writeln('    \$core.int n = 0;');
    for (_FieldCode f in byNumber) {
      out.write(f.size);
    }
    out
      ..writeln('    return \$cachedSize = n;')
      ..writeln('  }')
      ..writeln()
      ..writeln('  @\$core.override')
      ..writeln('  \$core.int writeTo(\$typed.Uint8List out, \$core.int at) {');
    for (_FieldCode f in byNumber) {
      out.write(f.write);
    }
    out
      ..writeln('    return at;')
      ..writeln('  }')
      ..writeln()
      ..writeln('  /// the message as bytes, like protoc')
      ..writeln('  \$typed.Uint8List writeToBuffer() => \$pb.Pb.toBytes(this);')
      ..writeln()
      ..writeln(
        '  /// reads into [into] (a new one by default): a message field that',
      )
      ..writeln('  /// comes again merges into the one before, like protoc')
      ..writeln('  static $dart \$read(\$pb.PbReader r, [$dart? into]) {')
      ..writeln('    $dart m = into ?? $dart();')
      ..writeln('    while (r.more) {')
      ..writeln('      \$core.int tag = r.tag();')
      ..writeln('      switch (tag) {');
    for (_FieldCode f in fields) {
      out.write(f.read);
    }
    out
      ..writeln('        default:')
      ..writeln('          r.skip(tag);')
      ..writeln('      }')
      ..writeln('    }')
      ..writeln('    return m;')
      ..writeln('  }')
      ..writeln()
      ..writeln('  /// reads a message inside another one: its length, then it')
      ..writeln('  static $dart \$readFrom(\$pb.PbReader r, [$dart? into]) {')
      ..writeln('    \$core.int outer = r.enter();')
      ..writeln('    $dart m = \$read(r, into);')
      ..writeln('    r.leave(outer);')
      ..writeln('    return m;')
      ..writeln('  }')
      ..writeln();

    // ==, hashCode, toString
    out
      ..writeln('  @\$core.override')
      ..writeln('  \$core.bool operator ==(\$core.Object other) =>')
      ..write('      other is $dart');
    for (_FieldCode f in fields) {
      out.write(' &&\n      ${f.equals}');
    }
    out
      ..writeln(';')
      ..writeln()
      ..writeln('  @\$core.override')
      ..write('  \$core.int get hashCode => ');
    if (fields.isEmpty) {
      out.writeln('0;');
    } else if (fields.length == 1) {
      out.writeln('${fields.single.hash}.hashCode;');
    } else {
      out.writeln('\$core.Object.hashAll(<\$core.Object?>[');
      for (_FieldCode f in fields) {
        out.writeln('    ${f.hash},');
      }
      out.writeln('  ]);');
    }
    out
      ..writeln()
      ..writeln('  @\$core.override')
      ..write("  \$core.String toString() => '$dart(");
    out.write(fields.map(_toStringPart).join(', '));
    out
      ..writeln(")';")
      ..writeln('}')
      ..writeln();

    for (ProtoMessage inner in m.messages) {
      _message(out, enums, inner, '${dart}_${DartNames.className(inner.name)}');
    }
  }

  /// the stored value, not the getter: an unset message field would give
  /// a new message, and a recursive type would never end
  static String _toStringPart(_FieldCode f) => '${f.name}: \${${f.show}}';

  // ---- one field ----

  _FieldCode _fieldCode(ProtoField f, ProtoMessage m) {
    _Type t = _typeOf(f.type, m);
    String name = _fieldName(f, m);
    String upper = DartNames.upperName(f.name);
    if (f.isMap) return _mapField(f, m, t, name);
    if (f.isRepeated) return _repeatedField(f, t, name);
    if (f.oneof != null) return _oneofField(f, t, name, upper);
    if (_hasPresence(f, t)) return _presenceField(f, t, name, upper);
    return _plainField(f, t, name);
  }

  /// the Dart name of [f]: `_` after it when it is the name of a method
  /// that another field (or a oneof) of [m] gives, eg. `has_x` next to `x`
  static String _fieldName(ProtoField f, ProtoMessage m) {
    String name = DartNames.fieldName(f.name);
    Set<String> methods = _methodsOf[m] ??= <String>{
      for (ProtoField other in m.fields)
        for (String verb in const <String>['has', 'clear', 'ensure'])
          '$verb${DartNames.upperName(other.name)}',
      for (ProtoOneof o in m.oneofs)
        for (String verb in const <String>['which', 'clear'])
          '$verb${DartNames.upperName(o.name)}',
    };
    return methods.contains(name) ? '${name}_' : name;
  }

  /// the name of [f] in the enum of its oneof: not a name a Dart enum has
  static String _caseName(ProtoField f, ProtoMessage m) {
    String name = _fieldName(f, m);
    return _enumNames.contains(name) ? '${name}_' : name;
  }

  static const Set<String> _enumNames = <String>{
    'values',
    'index',
    'name',
    'notSet',
  };

  static final Expando<Set<String>> _methodsOf = Expando<Set<String>>();

  static int _tag(int number, int wire) => number << 3 | wire;

  static int _varintSize(int v) {
    int n = 1;
    while (v >= 0x80) {
      v >>= 7;
      n++;
    }
    return n;
  }

  /// writes the tag of [number] with [wire]
  static String _writeTag(int number, int wire, String indent) {
    int tag = _tag(number, wire);
    if (tag < 0x80) return '${indent}out[at++] = $tag;\n';
    return '${indent}at = \$pb.Pb.varint(out, at, $tag);\n';
  }

  /// the size of value [v] of [t], with no tag. [cached]: a message gives
  /// the size of its last wireSize.
  static String _valueSize(_Type t, String v, {required bool cached}) {
    switch (t.kind) {
      case _Kind.scalar:
        _Scalar s = t.scalar!;
        if (s.fixedSize > 0) return '${s.fixedSize}';
        if (t.proto == 'bool') return '1';
        if (t.isZigzag) return '\$pb.Pb.varintSize(\$pb.Pb.zigzag($v))';
        return '\$pb.Pb.varintSize($v)';
      case _Kind.enumType:
        return '\$pb.Pb.varintSize($v.value)';
      case _Kind.string:
        return '\$pb.Pb.lengthDelimitedSize(\$pb.Pb.utf8Size($v))';
      case _Kind.bytes:
        return '\$pb.Pb.lengthDelimitedSize($v.length)';
      case _Kind.message:
        String size = cached ? '$v.\$cachedSize' : '$v.wireSize';
        return '\$pb.Pb.lengthDelimitedSize($size)';
    }
  }

  /// writes value [v] of [t], with no tag
  static String _writeValue(_Type t, String v, String indent) {
    switch (t.kind) {
      case _Kind.scalar:
        _Scalar s = t.scalar!;
        if (t.proto == 'bool') {
          return '${indent}out[at++] = $v ? 1 : 0;\n';
        }
        if (t.isZigzag) {
          return '${indent}at = \$pb.Pb.varint(out, at, \$pb.Pb.zigzag($v));\n';
        }
        return '${indent}at = \$pb.Pb.${s.write}(out, at, $v);\n';
      case _Kind.enumType:
        return '${indent}at = \$pb.Pb.varint(out, at, $v.value);\n';
      case _Kind.string:
        return '${indent}at = \$pb.Pb.string(out, at, $v, \$pb.Pb.utf8Size($v));\n';
      case _Kind.bytes:
        return '${indent}at = \$pb.Pb.bytes(out, at, $v);\n';
      case _Kind.message:
        return '${indent}at = \$pb.Pb.message(out, at, $v, $v.\$cachedSize);\n';
    }
  }

  /// reads one value of [t] from `r`
  static String _readValue(_Type t) {
    switch (t.kind) {
      case _Kind.scalar:
        return 'r.${t.scalar!.read}';
      case _Kind.enumType:
        return '${t.dart}(r.int32())';
      case _Kind.string:
        return 'r.string()';
      case _Kind.bytes:
        return 'r.bytes()';
      case _Kind.message:
        return '${t.dart}.\$readFrom(r)';
    }
  }

  /// the `!= zero` test of a proto3 field with no presence
  static String _isSet(_Type t, String v) {
    switch (t.kind) {
      case _Kind.scalar:
        if (t.proto == 'bool') return v;
        // -0.0 is written too, as other protobuf code does
        if (t.scalar!.dart == r'$core.double') {
          return '($v != 0 || $v.isNegative)';
        }
        return '$v != 0';
      case _Kind.enumType:
        return '$v.value != 0';
      case _Kind.string:
      case _Kind.bytes:
        return '$v.isNotEmpty';
      case _Kind.message:
        return '$v != null';
    }
  }

  static String _equal(_Type t, String a, String b) {
    if (t.kind == _Kind.bytes) return '\$pb.Pb.listEquals($a, $b)';
    return '$a == $b';
  }

  /// the proto2 `[default = ...]` as Dart, else the zero value
  String _default(ProtoField f, _Type t) {
    String? d = f.defaultValue;
    if (d == null) return t.zero;
    switch (t.kind) {
      case _Kind.string:
        return _dartString(d);
      case _Kind.enumType:
        return '${t.dart}.${DartNames.enumValueName(d)}';
      case _Kind.scalar:
        if (t.scalar!.dart == r'$core.double') {
          if (d == 'inf') return r'$core.double.infinity';
          if (d == '-inf') return r'$core.double.negativeInfinity';
          if (d == 'nan') return r'$core.double.nan';
          String lower = d.toLowerCase();
          if (lower.startsWith('0x') || lower.startsWith('-0x')) {
            return '${_intOf(d)}.0';
          }
          if (lower.contains('e')) {
            // `5.e3` and `.5e3` are not Dart
            return '${double.parse(lower)}';
          }
          if (lower.endsWith('.')) return '${lower}0';
          if (lower.startsWith('.')) return '0$lower';
          if (lower.startsWith('-.')) return '-0${lower.substring(1)}';
          return lower.contains('.') ? lower : '$d.0';
        }
        if (t.scalar!.dart == r'$core.bool') return d;
        return '${_intOf(d)}';
      case _Kind.bytes:
        // the text of the default, one byte for each char (its escapes are
        // bytes)
        return 'const <\$core.int>[${d.codeUnits.map(_byteOf).join(', ')}]';
      default:
        return t.zero;
    }
  }

  static String _byteOf(int c) => '${c & 0xff}';

  /// [s] as a Dart string literal
  static String _dartString(String s) {
    StringBuffer out = StringBuffer("'");
    for (int c in s.runes) {
      switch (c) {
        case 0x5C:
          out.write(r'\\');
        case 0x27:
          out.write(r"\'");
        case 0x24:
          out.write(r'\$');
        case 0x0A:
          out.write(r'\n');
        case 0x0D:
          out.write(r'\r');
        case 0x09:
          out.write(r'\t');
        case < 0x20 || 0x7F:
          out.write('\\x${c.toRadixString(16).padLeft(2, '0')}');
        default:
          out.writeCharCode(c);
      }
    }
    out.write("'");
    return out.toString();
  }

  /// a proto integer (decimal, `0x` hex or `0` octal) as its value
  /// a uint64 above 2^63 - 1 is its 64 bits, like the codec reads it
  static int _intOf(String d) {
    bool minus = d.startsWith('-');
    String digits = minus ? d.substring(1) : d;
    BigInt v;
    if (digits.length > 2 && (digits[1] == 'x' || digits[1] == 'X')) {
      v = BigInt.parse(digits.substring(2), radix: 16);
    } else if (digits.length > 1 && digits.startsWith('0')) {
      v = BigInt.parse(digits.substring(1), radix: 8);
    } else {
      v = BigInt.parse(digits);
    }
    return (minus ? -v : v).toSigned(64).toInt();
  }

  _FieldCode _plainField(ProtoField f, _Type t, String name) {
    // `this.`: a field can have the name of a local or a parameter
    String self = 'this.$name';
    String members = '  ${t.dart} $name = ${t.zero};\n\n';
    int tagSize = _varintSize(_tag(f.number, t.wire));
    String size =
        '    if (${_isSet(t, self)}) n += $tagSize + ${_valueSize(t, self, cached: false)};\n';
    String write =
        '    if (${_isSet(t, self)}) {\n'
        '${_writeTag(f.number, t.wire, '      ')}'
        '${_writeValue(t, self, '      ')}'
        '    }\n';
    String read =
        '        case ${_tag(f.number, t.wire)}:\n'
        '          m.$name = ${_readValue(t)};\n';
    return _FieldCode(
      field: f,
      name: name,
      paramType: t.dart,
      members: members,
      size: size,
      write: write,
      read: read,
      equals: _equal(t, self, 'other.$name'),
      hash: t.kind == _Kind.bytes ? '\$pb.Pb.listHash($self)' : self,
      show: self,
    );
  }

  _FieldCode _presenceField(ProtoField f, _Type t, String name, String upper) {
    String zero = _default(f, t);
    String members =
        '  ${t.dart}? _$name;\n'
        '  ${t.dart} get $name => _$name ?? $zero;\n'
        '  set $name(${t.dart} value) => _$name = value;\n'
        '  \$core.bool has$upper() => _$name != null;\n'
        '  void clear$upper() => _$name = null;\n'
        '${t.kind == _Kind.message ? '  /// sets an empty message when it is not set, and gives it\n  ${t.dart} ensure$upper() => _$name ??= ${t.dart}();\n' : ''}'
        '\n';
    int tagSize = _varintSize(_tag(f.number, t.wire));
    String v = '_$name!';
    String size =
        '    if (_$name != null) n += $tagSize + ${_valueSize(t, v, cached: false)};\n';
    String write =
        '    if (_$name != null) {\n'
        '${_writeTag(f.number, t.wire, '      ')}'
        '${_writeValue(t, v, '      ')}'
        '    }\n';
    String read =
        '        case ${_tag(f.number, t.wire)}:\n'
        '          m._$name = ${t.kind == _Kind.message ? '${t.dart}.\$readFrom(r, m._$name)' : _readValue(t)};\n';
    return _FieldCode(
      field: f,
      name: name,
      paramType: t.dart,
      members: members,
      size: size,
      write: write,
      read: read,
      equals: t.kind == _Kind.bytes
          ? '\$pb.Pb.listEquals(_$name, other._$name)'
          : '_$name == other._$name',
      hash: t.kind == _Kind.bytes ? '\$pb.Pb.listHash(_$name)' : '_$name',
      show: '_$name',
    );
  }

  _FieldCode _oneofField(ProtoField f, _Type t, String name, String upper) {
    String o = DartNames.fieldName(f.oneof!);
    String zero = _default(f, t);
    int n = f.number;
    String members =
        '  ${t.dart} get $name => _${o}Case == $n ? _$o as ${t.dart} : $zero;\n'
        '  set $name(${t.dart} value) {\n'
        '    _${o}Case = $n;\n'
        '    _$o = value;\n'
        '  }\n'
        '  \$core.bool has$upper() => _${o}Case == $n;\n'
        '  void clear$upper() {\n'
        '    if (_${o}Case != $n) return;\n'
        '    _${o}Case = 0;\n'
        '    _$o = null;\n'
        '  }\n\n';
    int tagSize = _varintSize(_tag(n, t.wire));
    String v = '(_$o as ${t.dart})';
    String size =
        '    if (_${o}Case == $n) n += $tagSize + ${_valueSize(t, v, cached: false)};\n';
    String write =
        '    if (_${o}Case == $n) {\n'
        '${_writeTag(n, t.wire, '      ')}'
        '${_writeValue(t, v, '      ')}'
        '    }\n';
    String read =
        '        case ${_tag(n, t.wire)}:\n'
        '          m.$name = ${t.kind == _Kind.message ? '${t.dart}.\$readFrom(r, m._${o}Case == $n ? m._$o as ${t.dart} : null)' : _readValue(t)};\n';
    return _FieldCode(
      field: f,
      name: name,
      paramType: t.dart,
      members: members,
      size: size,
      write: write,
      read: read,
      // the case and the value: one test per oneof is enough, but each
      // member gives its own (it is cheap)
      equals: t.kind == _Kind.bytes
          ? '_${o}Case == other._${o}Case && (_${o}Case != $n || \$pb.Pb.listEquals(this.$name, other.$name))'
          : '_${o}Case == other._${o}Case && (_${o}Case != $n || this.$name == other.$name)',
      hash: t.kind == _Kind.bytes
          ? '(_${o}Case == $n ? \$pb.Pb.listHash(_$o as \$core.List<\$core.int>) : null)'
          : '(_${o}Case == $n ? _$o : null)',
      show: '(_${o}Case == $n ? _$o : null)',
    );
  }

  _FieldCode _repeatedField(ProtoField f, _Type t, String name) {
    String members =
        '  \$core.List<${t.dart}>? _$name;\n'
        '  \$core.List<${t.dart}> get $name => _$name ??= <${t.dart}>[];\n\n';
    bool packed = _packed(f, t);
    StringBuffer size = StringBuffer();
    StringBuffer write = StringBuffer();
    String list = 'l$name';
    size.writeln('    \$core.List<${t.dart}>? $list = _$name;');
    write.writeln('    \$core.List<${t.dart}>? $list = _$name;');
    if (packed) {
      int tagSize = _varintSize(_tag(f.number, 2));
      String data = '_${name}Packed';
      members =
          '$members  /// the bytes of the packed values, from [wireSize]\n'
          '  \$core.int $data = 0;\n\n';
      size.writeln('    if ($list != null && $list.isNotEmpty) {');
      if (t.kind == _Kind.scalar && t.scalar!.fixedSize > 0) {
        size.writeln('      $data = $list.length * ${t.scalar!.fixedSize};');
      } else if (t.proto == 'bool') {
        size.writeln('      $data = $list.length;');
      } else {
        size
          ..writeln('      \$core.int d = 0;')
          ..writeln('      for (${t.dart} v in $list) {')
          ..writeln('        d += ${_valueSize(t, 'v', cached: false)};')
          ..writeln('      }')
          ..writeln('      $data = d;');
      }
      size
        ..writeln('      n += $tagSize + \$pb.Pb.lengthDelimitedSize($data);')
        ..writeln('    }');
      write
        ..writeln('    if ($list != null && $list.isNotEmpty) {')
        ..write(_writeTag(f.number, 2, '      '))
        ..writeln('      at = \$pb.Pb.varint(out, at, $data);')
        ..writeln('      for (${t.dart} v in $list) {')
        ..write(_writeValue(t, 'v', '        '))
        ..writeln('      }')
        ..writeln('    }');
    } else {
      int tagSize = _varintSize(_tag(f.number, t.wire));
      size
        ..writeln('    if ($list != null) {')
        ..writeln('      for (${t.dart} v in $list) {')
        ..writeln(
          '        n += $tagSize + ${_valueSize(t, 'v', cached: false)};',
        )
        ..writeln('      }')
        ..writeln('    }');
      write
        ..writeln('    if ($list != null) {')
        ..writeln('      for (${t.dart} v in $list) {')
        ..write(_writeTag(f.number, t.wire, '        '))
        ..write(_writeValue(t, 'v', '        '))
        ..writeln('      }')
        ..writeln('    }');
    }
    // a reader takes both forms of a packable field
    StringBuffer read = StringBuffer()
      ..writeln('        case ${_tag(f.number, t.wire)}:')
      ..writeln(
        '          (m._$name ??= <${t.dart}>[]).add(${_readValue(t)});',
      );
    if (t.packable) {
      read
        ..writeln('        case ${_tag(f.number, 2)}:')
        ..writeln('          \$core.int outer = r.enter();')
        ..writeln(
          '          \$core.List<${t.dart}> into = m._$name ??= <${t.dart}>[];',
        )
        ..writeln('          while (r.more) {')
        ..writeln('            into.add(${_readValue(t)});')
        ..writeln('          }')
        ..writeln('          r.leave(outer);');
    }
    return _FieldCode(
      field: f,
      name: name,
      paramType: '\$core.Iterable<${t.dart}>',
      members: members,
      size: size.toString(),
      write: write.toString(),
      read: read.toString(),
      equals: '\$pb.Pb.listEquals(_$name, other._$name)',
      hash: '\$pb.Pb.listHash(_$name)',
      show: '_$name',
    );
  }

  _FieldCode _mapField(ProtoField f, ProtoMessage m, _Type value, String name) {
    _Type key = _typeOf(f.mapKey!, m);
    String mapType = '\$core.Map<${key.dart}, ${value.dart}>';
    String members =
        '  $mapType? _$name;\n'
        '  $mapType get $name => _$name ??= <${key.dart}, ${value.dart}>{};\n\n';
    int tagSize = _varintSize(_tag(f.number, 2));
    int keyTag = _tag(1, key.wire);
    int valueTag = _tag(2, value.wire);
    String entry(bool cached) =>
        '${_varintSize(keyTag)} + ${_valueSize(key, 'k', cached: cached)} + '
        '${_varintSize(valueTag)} + ${_valueSize(value, 'v', cached: cached)}';
    String size =
        '    $mapType? m$name = _$name;\n'
        '    if (m$name != null) {\n'
        '      for (${key.dart} k in m$name.keys) {\n'
        '        ${value.dart} v = m$name[k]!;\n'
        '        n += $tagSize + \$pb.Pb.lengthDelimitedSize(${entry(false)});\n'
        '      }\n'
        '    }\n';
    String write =
        '    $mapType? m$name = _$name;\n'
        '    if (m$name != null) {\n'
        '      for (${key.dart} k in m$name.keys) {\n'
        '        ${value.dart} v = m$name[k]!;\n'
        '${_writeTag(f.number, 2, '        ')}'
        '        at = \$pb.Pb.varint(out, at, ${entry(true)});\n'
        '${_writeTag(1, key.wire, '        ')}'
        '${_writeValue(key, 'k', '        ')}'
        '${_writeTag(2, value.wire, '        ')}'
        '${_writeValue(value, 'v', '        ')}'
        '      }\n'
        '    }\n';
    String read =
        '        case ${_tag(f.number, 2)}:\n'
        '          \$core.int outer = r.enter();\n'
        '          ${key.dart} k = ${key.zero};\n'
        '          ${value.dart} v = ${value.zero};\n'
        '          while (r.more) {\n'
        '            \$core.int t = r.tag();\n'
        '            switch (t) {\n'
        '              case $keyTag:\n'
        '                k = ${_readValue(key)};\n'
        '              case $valueTag:\n'
        '                v = ${_readValue(value)};\n'
        '              default:\n'
        '                r.skip(t);\n'
        '            }\n'
        '          }\n'
        '          r.leave(outer);\n'
        '          (m._$name ??= <${key.dart}, ${value.dart}>{})[k] = v;\n';
    return _FieldCode(
      field: f,
      name: name,
      paramType: '\$core.Iterable<\$core.MapEntry<${key.dart}, ${value.dart}>>',
      members: members,
      size: size,
      write: write,
      read: read,
      equals: '\$pb.Pb.mapEquals(_$name, other._$name)',
      hash: '\$pb.Pb.mapHash(_$name)',
      show: '_$name',
    );
  }

  // ---- services ----

  String _services(String base) {
    StringBuffer out = StringBuffer(_header())
      ..writeln("import 'dart:async' as \$async;")
      ..writeln()
      ..writeln("import 'package:dox_grpc/dox_grpc.dart' as \$pb;")
      ..writeln()
      ..writeln("import '$base.pb.dart';");
    Set<String> imports = <String>{};
    StringBuffer body = StringBuffer();
    for (ProtoService s in _file.services) {
      // like protoc: `Greeter` → `GreeterServiceBase`, `FooService` →
      // `FooServiceBase`
      String serviceName = DartNames.className(s.name);
      String dart = serviceName.endsWith('Service')
          ? '${serviceName}Base'
          : '${serviceName}ServiceBase';
      body
        ..writeln()
        ..writeln('/// service ${s.fullName}')
        ..writeln('abstract class $dart extends \$pb.Service {')
        ..writeln('  $dart() {');
      StringBuffer methods = StringBuffer();
      for (ProtoMethod m in s.methods) {
        ProtoType input = _schema.resolve(m.input, _file.package, _file);
        ProtoType output = _schema.resolve(m.output, _file.package, _file);
        for (ProtoType t in <ProtoType>[input, output]) {
          if (t.message == null) {
            throw StateError('${m.name}: ${t.fullName} is not a message');
          }
          if (t.file != _file) {
            imports.add("import '${importOf(t.file.path)}';");
          }
        }
        String q = input.dartName;
        String r = output.dartName;
        String name = DartNames.methodName(m.name);
        if (!m.clientStreaming && !m.serverStreaming) {
          body
            ..writeln('    \$addMethod(')
            ..writeln('      \$pb.DoxUnaryMethod<$q, $r>(')
            ..writeln("        '${m.name}',")
            ..writeln('        $name,')
            ..writeln('        $q.\$decode,')
            ..writeln('        $r.\$encode,')
            ..writeln('      ),')
            ..writeln('    );');
          methods
            ..writeln()
            ..writeln(
              '  /// rpc ${m.name}. Give the answer, or a Future of it.',
            )
            ..writeln(
              '  \$async.FutureOr<$r> $name(\$pb.ServiceCall call, $q request);',
            );
          continue;
        }
        String handler = m.clientStreaming ? name : '${name}_Pre';
        body
          ..writeln('    \$addMethod(')
          ..writeln('      \$pb.ServiceMethod<$q, $r>(')
          ..writeln("        '${m.name}',")
          ..writeln('        $handler,')
          ..writeln('        ${m.clientStreaming},')
          ..writeln('        ${m.serverStreaming},')
          ..writeln('        $q.\$decode,')
          ..writeln('        $r.\$encode,')
          ..writeln('      ),')
          ..writeln('    );');
        String requestType = m.clientStreaming ? '\$async.Stream<$q>' : q;
        String result = m.serverStreaming
            ? '\$async.Stream<$r>'
            : '\$async.Future<$r>';
        if (!m.clientStreaming) {
          methods
            ..writeln()
            ..writeln(
              '  \$async.Stream<$r> ${name}_Pre(\$pb.ServiceCall call, \$async.Future<$q> request) async* {',
            )
            ..writeln('    yield* $name(call, await request);')
            ..writeln('  }');
        }
        methods
          ..writeln()
          ..writeln('  /// rpc ${m.name}')
          ..writeln(
            '  $result $name(\$pb.ServiceCall call, $requestType request);',
          );
      }
      body
        ..writeln('  }')
        ..writeln()
        ..writeln('  @\$core.override')
        ..writeln("  \$core.String get \$name => '${s.fullName}';")
        ..write(methods)
        ..writeln('}');
    }
    for (String i in imports.toList()..sort()) {
      out.writeln(i);
    }
    out
      ..writeln()
      ..writeln("export '$base.pb.dart';")
      ..writeln()
      ..write(_coreImport)
      ..write(body);
    return out.toString();
  }
}

/// the code of one field, in its parts
class _FieldCode {
  _FieldCode({
    required this.field,
    required this.name,
    required this.paramType,
    required this.members,
    required this.size,
    required this.write,
    required this.read,
    required this.equals,
    required this.hash,
    required this.show,
  });

  final ProtoField field;
  final String name;
  final String paramType;
  final String members;
  final String size;
  final String write;
  final String read;
  final String equals;
  final String hash;

  /// the stored value, for toString
  final String show;

  static int byNumber(_FieldCode a, _FieldCode b) =>
      a.field.number.compareTo(b.field.number);
}
