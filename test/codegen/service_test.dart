import 'dart:async';
import 'dart:math';

import 'package:dox_core/dox_core.dart';
import 'package:dox_grpc/dox_grpc.dart';
import 'package:dox_http_server/dox_http_server.dart';
import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart'
    show
        ClientChannel,
        ChannelOptions,
        ChannelCredentials,
        GrpcError,
        StatusCode;
import 'package:test/test.dart';

import 'dox/all_types.pbgrpc.dart' as dox;
import 'reference/all_types.pbgrpc.dart' as ref;

/// the generated service base, with all four kinds of call
class Calls extends dox.CallsServiceBase {
  @override
  dox.Scalars unary(ServiceCall call, dox.Scalars request) {
    if (request.fString == 'fail') {
      throw GrpcException(GrpcStatus.notFound, 'none');
    }
    return dox.Scalars(fInt64: request.fInt64 * 2, fString: request.fString);
  }

  @override
  Stream<dox.Outer> serverStream(ServiceCall call, dox.Scalars request) async* {
    for (int i = 0; i < request.fInt32; i++) {
      yield dox.Outer(cNumber: i);
    }
  }

  @override
  Future<dox.Empty> clientStream(
    ServiceCall call,
    Stream<dox.Scalars> request,
  ) async {
    await request.drain<void>();
    return dox.Empty();
  }

  @override
  Stream<dox.Outer> bidi(ServiceCall call, Stream<dox.Outer> request) {
    return request.map(_echo);
  }

  static dox.Outer _echo(dox.Outer o) =>
      dox.Outer(cText: 'got ${o.cText}', inner: o.inner);
}

void main() {
  late ClientChannel channel;
  late ref.CallsClient client;

  setUpAll(() async {
    Grpc.register(Calls());
    Dox().initialize(
      AppConfig(
        appKey: String.fromCharCodes(
          List<int>.generate(32, (int _) => 0x61 + Random.secure().nextInt(26)),
        ),
        serverPort: 0,
        totalIsolate: 1,
        http2: true,
      ),
    );
    await Dox().startServer(server: DoxHttpServer.binder);
    channel = ClientChannel(
      '127.0.0.1',
      port: Dox().server.httpServer.port,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    client = ref.CallsClient(channel);
  });

  tearDownAll(() async {
    await channel.shutdown();
    await Dox().server.close();
  });

  test('unary: a sync handler of the generated base', () async {
    ref.Scalars reply = await client.unary(
      ref.Scalars(fInt64: Int64(21), fString: 'ü'),
    );
    expect(reply.fInt64, Int64(42));
    expect(reply.fString, 'ü');
  });

  test('unary: an error keeps its gRPC code', () async {
    expect(
      client.unary(ref.Scalars(fString: 'fail')),
      throwsA(
        isA<GrpcError>().having(
          (GrpcError e) => e.code,
          'code',
          StatusCode.notFound,
        ),
      ),
    );
  });

  test('server stream', () async {
    List<ref.Outer> out = await client
        .serverStream(ref.Scalars(fInt32: 3))
        .toList();
    expect(out.map(_number), <int>[0, 1, 2]);
  });

  test('client stream', () async {
    ref.Empty reply = await client.clientStream(
      Stream<ref.Scalars>.fromIterable(<ref.Scalars>[
        ref.Scalars(fInt32: 1),
        ref.Scalars(fInt32: 2),
      ]),
    );
    expect(reply, ref.Empty());
  });

  test('bidi, with a nested message', () async {
    List<ref.Outer> out = await client
        .bidi(
          Stream<ref.Outer>.fromIterable(<ref.Outer>[
            ref.Outer(
              cText: 'a',
              inner: ref.Outer_Inner(name: 'n'),
            ),
            ref.Outer(cText: 'b'),
          ]),
        )
        .toList();
    expect(out.map(_text), <String>['got a', 'got b']);
    expect(out.first.inner.name, 'n');
  });
}

int _number(ref.Outer o) => o.cNumber;

String _text(ref.Outer o) => o.cText;
