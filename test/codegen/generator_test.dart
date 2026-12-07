import 'dart:io';

import 'package:dox_grpc/src/codegen/proto_generator.dart';
import 'package:dox_grpc/src/codegen/proto_parser.dart';
import 'package:test/test.dart';

/// the `.proto` files under [folder], by their path from it
Map<String, String> protosIn(String folder) {
  Directory dir = Directory(folder);
  return <String, String>{
    for (File f in dir.listSync(recursive: true).whereType<File>())
      if (f.path.endsWith('.proto'))
        f.path.substring(dir.path.length + 1): f.readAsStringSync(),
  };
}

/// the generator gives the files that are in [out]: run the tool in the
/// reason after a change of the generator
void sameAsCommitted(String protos, String out, String tool) {
  Map<String, String> made = ProtoGenerator().generate(protosIn(protos));
  for (String path in made.keys) {
    File committed = File('$out/$path');
    expect(committed.existsSync(), isTrue, reason: 'run $tool');
    expect(made[path], committed.readAsStringSync(), reason: 'run $tool');
  }
}

/// the error of the generator for [text], as `file:line:column: message`
String errorOf(
  String text, [
  Map<String, String> more = const <String, String>{},
]) {
  try {
    ProtoGenerator().generate(<String, String>{'a.proto': text, ...more});
  } on ProtoSyntaxError catch (e) {
    return '$e';
  }
  fail('no error');
}

void main() {
  test('the test files are the output of the generator', () {
    sameAsCommitted(
      'test/codegen/protos',
      'test/codegen/dox',
      'dart run tool/generate_test_protos.dart',
    );
  });

  test('the well-known types are the output of the generator', () {
    sameAsCommitted(
      'lib/protos',
      'lib/protobuf',
      'dart run tool/generate_well_known.dart',
    );
  });

  test('a file with no service has no .pbgrpc.dart', () {
    Map<String, String> out = ProtoGenerator().generate(<String, String>{
      'a/b.proto': 'syntax = "proto3"; message M { int32 x = 1; }',
    });
    expect(
      out.keys,
      unorderedEquals(<String>['a/b.pb.dart', 'a/b.pbenum.dart']),
    );
  });

  test('imports between folders are relative', () {
    expect(
      ProtoGenerator.relativeImport('a/b.proto', 'a/c.proto'),
      'c.pb.dart',
    );
    expect(
      ProtoGenerator.relativeImport('a/b.proto', 'd/e.proto'),
      '../d/e.pb.dart',
    );
    expect(
      ProtoGenerator.relativeImport('b.proto', 'd/e.proto'),
      'd/e.pb.dart',
    );
  });

  test('comments, options, reserved and empty statements are read', () {
    Map<String, String> out = ProtoGenerator().generate(<String, String>{
      'a.proto': '''
        /* a block
           comment */
        syntax = "proto3"; // a line comment
        option java_package = "x.y";
        option (my.opt).a = { b: 1 };
        package p.q;
        ;
        message M {
          option deprecated = true;
          reserved 2, 15, 9 to 11;
          reserved "foo";
          int32 x = 1 [deprecated = true, json_name = "xx"];
          int32 h = 0x10;
        }
        enum E { option allow_alias = true; A = 0; B = 1; C = 1 [deprecated = true]; }
        service S { rpc Go (M) returns (M) { option idempotency_level = NO_SIDE_EFFECTS; } }
      ''',
    });
    expect(out['a.pb.dart'], contains('class M implements'));
    expect(out['a.pbgrpc.dart'], contains('class SServiceBase'));
  });

  test('errors say where and why', () {
    expect(
      errorOf('syntax = "proto3"; message M { int32 x = 1 }'),
      startsWith('a.proto:1:'),
    );
    expect(
      errorOf('syntax = "proto3"; message M { Missing x = 1; }'),
      contains('Unknown type "Missing"'),
    );
    expect(
      errorOf('syntax = "proto3"; message M { int32 x = 1; int32 y = 1; }'),
      contains('used twice'),
    );
    expect(
      errorOf('syntax = "proto3"; message M { int32 x = 0; }'),
      contains('Field number 0'),
    );
    expect(
      errorOf('syntax = "proto3"; message M { map<double, int32> m = 1; }'),
      contains('map key'),
    );
    expect(
      errorOf('syntax = "proto2"; message M { optional group G = 1 {} }'),
      contains('Groups'),
    );
    expect(errorOf('edition = "2023";'), contains('Editions'));
    expect(
      errorOf('syntax = "proto3"; import "none.proto";'),
      contains('not found'),
    );
    expect(
      errorOf('syntax = "proto3"; message M { /* no end'),
      contains('no end'),
    );
    expect(
      errorOf('syntax = "proto3"; message M { p.O o = 1; }', <String, String>{
        'o.proto': 'syntax = "proto3"; package p; message O {}',
      }),
      contains('import it'),
    );
  });

  test('a name is found from the inner scope out, as protoc does', () {
    Map<String, String> out = ProtoGenerator().generate(<String, String>{
      'a.proto': '''
        syntax = "proto3";
        package p;
        message A { message B {} B b = 1; }
        message C { A.B b = 1; .p.A.B c = 2; }
      ''',
    });
    expect(out['a.pb.dart'], contains('A_B? _b;'));
  });
}
