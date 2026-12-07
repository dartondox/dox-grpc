import 'package:dart_style/dart_style.dart';

import 'dart_writer.dart';
import 'proto_ast.dart';
import 'proto_parser.dart';
import 'proto_schema.dart';

/// Makes the Dart files of a set of `.proto` files. The output of
/// `a/b.proto` is `a/b.pb.dart`, `a/b.pbenum.dart` and, with a service,
/// `a/b.pbgrpc.dart`, all under one output folder.
class ProtoGenerator {
  /// [sources]: the text of each `.proto` file, by its path from the
  /// `protos` folder (eg. `a/b.proto`). Imports are found among them.
  ///
  /// [only]: make the files of these paths only (the others are imports).
  /// [importOf]: the import of the `.pb.dart` of `to` from the file of
  /// `from`. By default it is a relative path.
  Map<String, String> generate(
    Map<String, String> sources, {
    Set<String>? only,
    String Function(String from, String to)? importOf,
  }) {
    String Function(String from, String to) imports =
        importOf ?? relativeImport;
    ProtoSchema schema = ProtoSchema();
    List<ProtoFile> files = <ProtoFile>[];
    for (String path in sources.keys.toList()..sort()) {
      ProtoFile file = ProtoParser(path, sources[path]!).parse();
      for (String import in file.imports) {
        if (!sources.containsKey(import)) {
          throw ProtoSyntaxError(path, 0, 0, 'Import "$import" is not found');
        }
      }
      schema.add(file);
      files.add(file);
    }
    Map<String, String> out = <String, String>{};
    for (ProtoFile file in files) {
      if (only != null && !only.contains(file.path)) continue;
      String base = _withoutExtension(file.path);
      GeneratedFiles g = DartWriter(
        schema,
        file,
        importOf: (String other) => imports(file.path, other),
      ).write();
      out['$base.pb.dart'] = _format(g.pb);
      out['$base.pbenum.dart'] = _format(g.pbenum);
      String? grpc = g.pbgrpc;
      if (grpc != null) out['$base.pbgrpc.dart'] = _format(grpc);
    }
    return out;
  }

  /// the code as `dart format` writes it
  static final DartFormatter _formatter = DartFormatter(
    languageVersion: DartFormatter.latestLanguageVersion,
  );

  static String _format(String code) => _formatter.format(code);

  static String _withoutExtension(String path) =>
      path.endsWith('.proto') ? path.substring(0, path.length - 6) : path;

  /// the import, from the output of [from], of the `.pb.dart` of [to]
  static String relativeImport(String from, String to) {
    List<String> a = from.split('/')..removeLast();
    List<String> b = _withoutExtension(to).split('/');
    String file = '${b.removeLast()}.pb.dart';
    int same = 0;
    while (same < a.length && same < b.length && a[same] == b[same]) {
      same++;
    }
    List<String> parts = <String>[
      for (int i = same; i < a.length; i++) '..',
      ...b.sublist(same),
      file,
    ];
    return parts.join('/');
  }
}
