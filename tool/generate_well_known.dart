// Makes lib/protobuf/google/protobuf from lib/protos/google/protobuf.
// Run it after a change of the generator: dart run tool/generate_well_known.dart
// ignore_for_file: avoid_print
import 'dart:io';

import 'package:dox_grpc/src/codegen/proto_generator.dart';

void main() {
  Directory protos = Directory('lib/protos');
  Map<String, String> sources = <String, String>{
    for (File f in protos.listSync(recursive: true).whereType<File>())
      if (f.path.endsWith('.proto'))
        f.path.substring(protos.path.length + 1): f.readAsStringSync(),
  };
  Map<String, String> out = ProtoGenerator().generate(sources);
  for (String path in out.keys) {
    File('lib/protobuf/$path')
      ..createSync(recursive: true)
      ..writeAsStringSync(out[path]!);
  }
  print('${out.length} files');
}
