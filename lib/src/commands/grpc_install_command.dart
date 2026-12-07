import 'dart:io';

import 'package:dox_annotation/command.dart';
import 'package:dox_annotation/install.dart';

/// `dox grpc:install`. `dox add grpc` runs it. It sets up gRPC in an app:
/// a sample `.proto` file, `protos/**` in the build.yaml sources (for the
/// dox_grpc builder), a `GrpcRouter` with the health service, and the
/// `APP_HTTP2` key in `.env`. It never overwrites a file and never changes
/// a key that is there, so it is safe to run twice.
class GrpcInstallCommand extends Command {
  /// [root] is the app folder (the current folder by default). [runner]
  /// runs `dart`, tests pass a fake one.
  GrpcInstallCommand({this.root, this.runner});

  final Directory? root;
  final ProcessRunner? runner;

  @override
  String get name => 'grpc:install';

  @override
  String get description => 'Set up gRPC in this app';

  @override
  String get usage => 'grpc:install';

  @override
  Future<void> run(List<String> args) async {
    if (args.isNotEmpty) {
      print('Unknown option. grpc:install has no options.');
      exitCode = 1;
      return;
    }
    Installer installer = Installer(root: root, runner: runner);

    await installer.addDependency('dox_grpc');

    installer.writeFile('protos/greeter.proto', greeterProto);
    bool protoc = _hasProtocCode(installer);
    bool sources = !protoc && _addProtoSources(installer);
    if (protoc) {
      installer.note('skipped  build.yaml (lib/generated has protoc code)');
    }
    installer.writeFile('lib/routes/grpc.dart', grpcRouter);
    installer.addEnv('APP_HTTP2', 'true');

    installer.printSummary(<String>[
      'Turn on HTTP/2 in lib/config/app.dart: set `http2: true`. Or let '
          'APP_HTTP2 in .env control it: add `bool? get appHttp2;` to AppEnv, '
          'run `dart run build_runner build`, and set '
          '`http2: env.appHttp2 ?? false`.',
      'Run `dart run build_runner build`, so the app finds GrpcRouter (a '
          'router in lib/routes is picked up by itself). If your app lists '
          'its routers by hand, add `GrpcRouter()` to that list.',
      if (protoc)
        'lib/generated has code from protoc, so build.yaml is not changed. '
            'To use the faster dox_grpc builder: delete that code, add '
            '`protos/**` to the build.yaml sources and run build_runner. The '
            'builder makes no client stubs.',
      if (!sources && !protoc)
        'Add `protos/**` to `targets: \$default: sources:` in build.yaml, so '
            'the dox_grpc builder reads the .proto files.',
      if (!protoc)
        'The same build_runner run makes the Dart code of protos/greeter.proto '
            'in lib/generated/greeter.pb.dart and greeter.pbgrpc.dart.',
      'Write a service class that extends `GreeterServiceBase` (from '
          'lib/generated/greeter.pbgrpc.dart), and register it in '
          'lib/routes/grpc.dart.',
      'Read the gRPC docs: https://dartondox.dev/latest/digging-deeper/grpc/',
    ]);
  }

  /// an app set up before the builder: its lib/generated has protoc code.
  /// The builder would write over it, so the install keeps it.
  static bool _hasProtocCode(Installer installer) {
    Directory dir = Directory('${installer.root.path}/lib/generated');
    if (!dir.existsSync()) return false;
    for (FileSystemEntity f in dir.listSync(recursive: true)) {
      if (f is File &&
          f.path.endsWith('.pb.dart') &&
          f.readAsStringSync().contains('package:protobuf/')) {
        return true;
      }
    }
    return false;
  }

  /// Adds `protos/**` to the build.yaml sources. Makes a build.yaml when
  /// there is none. Returns false when it cannot (a build.yaml with no
  /// `sources:` list): the summary then tells the user to add it.
  static bool _addProtoSources(Installer installer) {
    File file = File('${installer.root.path}/build.yaml');
    if (!file.existsSync()) {
      installer.writeFile('build.yaml', buildYaml);
      return true;
    }
    String text = file.readAsStringSync();
    if (text.contains('protos/**')) {
      installer.note('skipped  build.yaml (it has protos/**)');
      return true;
    }
    // the sources of the `$default` target only
    int target = text.indexOf(r'$default:');
    RegExpMatch? list = target < 0
        ? null
        : RegExp(
            r'^([ \t]*)sources:[ \t]*\r?\n([ \t]*)- ',
            multiLine: true,
          ).firstMatch(text.substring(target, _blockEnd(text, target)));
    if (list == null) {
      installer.note('skipped  build.yaml (no sources: list)');
      return false;
    }
    int at = target + list.start + list.group(0)!.length - 2;
    file.writeAsStringSync(
      '${text.substring(0, at)}- protos/**\n${list.group(2)}'
      '${text.substring(at)}',
    );
    installer.note('added    protos/** to build.yaml');
    return true;
  }

  /// the end of the YAML block that starts at [at]: the next line that is
  /// not deeper than the line of [at]
  static int _blockEnd(String text, int at) {
    int lineStart = text.lastIndexOf('\n', at) + 1;
    int indent = at - lineStart;
    int i = text.indexOf('\n', at);
    while (i >= 0 && i + 1 < text.length) {
      int start = i + 1;
      int end = text.indexOf('\n', start);
      String line = text.substring(start, end < 0 ? text.length : end);
      String body = line.trimLeft();
      if (body.isNotEmpty &&
          !body.startsWith('#') &&
          line.length - body.length <= indent) {
        return start;
      }
      i = end;
    }
    return text.length;
  }

  /// `build.yaml` for an app that has none: the default sources and
  /// `protos/**`
  static const String buildYaml = r'''
# protos/** lets the dox_grpc builder read the .proto files.
targets:
  $default:
    sources:
      - lib/**
      - bin/**
      - test/**
      - protos/**
      - pubspec.yaml
      - $package$
''';

  /// `protos/greeter.proto`, a small sample service
  static const String greeterProto = '''
// `dart run build_runner build` makes lib/generated/greeter.pb.dart and greeter.pbgrpc.dart
syntax = "proto3";

package greeter;

service Greeter {
  rpc SayHello (HelloRequest) returns (HelloReply);
}

message HelloRequest {
  string name = 1;
}

message HelloReply {
  string message = 1;
}
''';

  /// `lib/routes/grpc.dart`. It has no prefix and no middleware: gRPC
  /// clients call `/<package.Service>/<method>` and nothing else.
  static const String grpcRouter = '''
import 'package:dox_core/dox_core.dart';
import 'package:dox_grpc/dox_grpc.dart';

/// Registers the gRPC services. Do not add a `prefix` here: gRPC clients call
/// `/<package.Service>/<method>` exactly. To protect a service, register it
/// inside `Route.middleware`, after the health service.
class GrpcRouter extends Router {
  @override
  void register() {
    Grpc.register(HealthService());

    // Register your own services here, for example:
    // Grpc.register(GreeterService());
  }
}
''';
}
