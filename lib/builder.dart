/// The build_runner builder of dox_grpc: `protos/**.proto` of the app to
/// Dart, in `lib/generated/`, with the same file and class names as
/// protoc. An app opts in with `protos/**` in the sources of its
/// `build.yaml` (`dox grpc:install` adds it).
library;

import 'dart:async';

import 'package:build/build.dart';

import 'src/codegen/proto_ast.dart';
import 'src/codegen/proto_generator.dart';
import 'src/codegen/proto_parser.dart';

Builder doxProtoBuilder(BuilderOptions options) => DoxProtoBuilder();

/// One `.proto` file to its `.pb.dart`, `.pbenum.dart` and `.pbgrpc.dart`
class DoxProtoBuilder implements Builder {
  static const String _from = 'protos/';
  static const String _to = 'lib/generated/';

  /// the imports that dox_grpc has (the well-known types)
  static const String _ownPrefix = 'google/protobuf/';

  @override
  Map<String, List<String>> get buildExtensions => <String, List<String>>{
    'protos/{{}}.proto': <String>[
      'lib/generated/{{}}.pb.dart',
      'lib/generated/{{}}.pbenum.dart',
      'lib/generated/{{}}.pbgrpc.dart',
    ],
  };

  @override
  Future<void> build(BuildStep step) async {
    String path = step.inputId.path.substring(_from.length);
    Map<String, String> sources = <String, String>{};
    await _collect(step, path, sources);
    Map<String, String> out = ProtoGenerator().generate(
      sources,
      only: <String>{path},
      importOf: _importOf,
    );
    for (String file in out.keys) {
      await step.writeAsString(
        AssetId(step.inputId.package, '$_to$file'),
        out[file]!,
      );
    }
  }

  /// [path] and all it imports, by their path from `protos/`
  Future<void> _collect(
    BuildStep step,
    String path,
    Map<String, String> sources,
  ) async {
    if (sources.containsKey(path)) return;
    AssetId id = path.startsWith(_ownPrefix)
        ? AssetId('dox_grpc', 'lib/protos/$path')
        : AssetId(step.inputId.package, '$_from$path');
    if (!await step.canRead(id)) {
      throw ProtoSyntaxError(
        step.inputId.path,
        0,
        0,
        'Import "$path" is not found in protos/',
      );
    }
    String text = await step.readAsString(id);
    sources[path] = text;
    ProtoFile file = ProtoParser(path, text).parse();
    for (String import in file.imports) {
      await _collect(step, import, sources);
    }
  }

  /// the well-known types come from dox_grpc, the rest are relative
  static String _importOf(String from, String to) {
    if (to.startsWith(_ownPrefix)) {
      String base = to.substring(0, to.length - '.proto'.length);
      return 'package:dox_grpc/protobuf/$base.pb.dart';
    }
    return ProtoGenerator.relativeImport(from, to);
  }
}
