// Makes test/codegen/dox from test/codegen/protos with the Dox generator.
// ignore_for_file: avoid_print
import 'dart:io';

import 'package:dox_grpc/src/codegen/proto_generator.dart';

void main() {
  Directory protos = Directory('test/codegen/protos');
  Map<String, String> sources = <String, String>{
    for (File f in protos.listSync(recursive: true).whereType<File>())
      if (f.path.endsWith('.proto'))
        f.path.substring(protos.path.length + 1): f.readAsStringSync(),
  };
  Map<String, String> out = ProtoGenerator().generate(sources);
  for (String path in out.keys) {
    File f = File('test/codegen/dox/$path')..createSync(recursive: true);
    f.writeAsStringSync(out[path]!);
  }
  print('${out.length} files');
}
