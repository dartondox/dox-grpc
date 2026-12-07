import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:dox_core/dox_core.dart';
import 'package:dox_grpc/dox_grpc.dart';
import 'package:dox_grpc/src/generated/grpc/health/v1/health.pbgrpc.dart';
import 'package:dox_grpc/src/unary_lane.dart';
import 'package:dox_http_server/dox_http_server.dart';
import 'package:grpc/grpc.dart';
import 'package:protobuf/protobuf.dart' show GeneratedMessage;
import 'package:test/test.dart';

import 'generated/echo.pb.dart';
import 'generated/echo.pbgrpc.dart' show EchoClient;

/// `EchoReply { string text = 1; }` that writes itself
class RawReply implements DoxMessage {
  RawReply(this.text);

  final String text;
  late final List<int> _bytes = utf8.encode(text);

  @override
  int get wireSize => _bytes.isEmpty ? 0 : 2 + _bytes.length;

  @override
  int writeTo(Uint8List out, int at) {
    if (_bytes.isEmpty) return at;
    out[at] = 0x0a;
    out[at + 1] = _bytes.length; // the tests send short texts
    out.setRange(at + 2, at + 2 + _bytes.length, _bytes);
    return at + 2 + _bytes.length;
  }
}

/// the Echo service with a unary method that may answer at once
class SyncEcho extends Service {
  SyncEcho() {
    $addMethod(
      DoxUnaryMethod<EchoRequest, Object>(
        'Unary',
        unary,
        EchoRequest.fromBuffer,
        _encode,
      ),
    );
  }

  @override
  String get $name => 'dox.test.Echo';

  static List<int> _encode(Object value) =>
      (value as EchoReply).writeToBuffer();

  FutureOr<Object> unary(ServiceCall call, EchoRequest request) {
    switch (request.text) {
      case 'async':
        return Future<Object>.delayed(
          const Duration(milliseconds: 10),
          () => EchoReply(text: 'later'),
        );
      case 'raw':
        return RawReply('written in place');
      case 'meta':
        call.headers!['x-echo'] = call.clientMetadata!['x-in'] ?? '';
        call.headers!['content-type'] = 'text/plain'; // the call keeps its own
        call.trailers!['x-out'] = 'bye';
        return EchoReply(text: 'meta');
      case 'fail':
        throw GrpcException(
          GrpcStatus.notFound,
          'no ü 100%\n',
          <GeneratedMessage>[EchoReply(text: 'why')],
        );
      case 'asyncFail':
        return Future<Object>.error(GrpcError.permissionDenied('no'));
      case 'boom':
        throw StateError('secret');
      case 'badTrailer':
        call.trailers!['x-bad'] = 'café';
        throw GrpcException(GrpcStatus.notFound, 'none');
      case 'slow':
        return _untilCanceled(call);
    }
    return EchoReply(text: request.text);
  }
}

/// completes when the handler of 'slow' saw the cancel
Completer<bool> sawCancel = Completer<bool>();

Future<Object> _untilCanceled(ServiceCall call) async {
  for (int i = 0; i < 400 && !call.isCanceled; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  sawCancel.complete(call.isCanceled);
  return EchoReply(text: 'late');
}

class Quiet extends ExceptionHandler {
  final List<Object> reported = <Object>[];

  @override
  void report(Object error, StackTrace stackTrace) => reported.add(error);
}

void main() {
  late ClientChannel channel;
  late EchoClient echo;
  Quiet errors = Quiet();

  setUpAll(() async {
    Grpc.register(SyncEcho());
    Grpc.register(HealthService());
    Dox().initialize(
      AppConfig(
        appKey: String.fromCharCodes(
          List<int>.generate(32, (int _) => 0x61 + Random.secure().nextInt(26)),
        ),
        serverPort: 0,
        totalIsolate: 1,
        http2: true,
        // below the gRPC limit (4 MiB): the call must refuse a big
        // message before the server refuses the body
        maxBodySize: 1 << 20,
        exceptionHandler: errors,
      ),
    );
    await Dox().startServer(server: DoxHttpServer.binder);
    channel = ClientChannel(
      '127.0.0.1',
      port: Dox().server.httpServer.port,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    echo = EchoClient(channel);
  });

  tearDownAll(() async {
    await channel.shutdown();
    await Dox().server.close();
  });

  Matcher grpcCode(int code) =>
      isA<GrpcError>().having((GrpcError e) => e.code, 'code', code);

  test('a handler that answers at once takes the lane', () async {
    int before = UnaryLane.runs;
    expect((await echo.unary(EchoRequest(text: 'hi'))).text, 'hi');
    expect(UnaryLane.runs, before + 1);
  });

  test('a handler that returns a Future', () async {
    expect((await echo.unary(EchoRequest(text: 'async'))).text, 'later');
  });

  test('a DoxMessage answer is written in place', () async {
    EchoReply reply = await echo.unary(EchoRequest(text: 'raw'));
    expect(reply.text, 'written in place');
  });

  test('headers and trailers of the handler', () async {
    ResponseFuture<EchoReply> call = echo.unary(
      EchoRequest(text: 'meta'),
      options: CallOptions(metadata: <String, String>{'x-in': 'hello'}),
    );
    expect((await call).text, 'meta');
    Map<String, String> headers = await call.headers;
    expect(headers['x-echo'], 'hello');
    expect(headers['content-type'], 'application/grpc');
    expect((await call.trailers)['x-out'], 'bye');
  });

  test('GrpcException: status, message and details', () async {
    try {
      await echo.unary(EchoRequest(text: 'fail'));
      fail('no error');
    } on GrpcError catch (e) {
      expect(e.code, StatusCode.notFound);
      expect(e.message, 'no ü 100%\n');
      expect(e.details, hasLength(1));
    }
  });

  test('a Future that fails keeps its gRPC code', () async {
    expect(
      echo.unary(EchoRequest(text: 'asyncFail')),
      throwsA(grpcCode(StatusCode.permissionDenied)),
    );
  });

  test('another error is INTERNAL and reported, its text hidden', () async {
    errors.reported.clear();
    try {
      await echo.unary(EchoRequest(text: 'boom'));
      fail('no error');
    } on GrpcError catch (e) {
      expect(e.code, StatusCode.internal);
      expect(e.message, isNot(contains('secret')));
    }
    expect(errors.reported.single, isA<StateError>());
  });

  test('a stock generated method (async) takes the lane too', () async {
    int before = UnaryLane.runs;
    HealthCheckResponse res = await HealthClient(channel)
        .check(HealthCheckRequest());
    expect(res.status, HealthCheckResponse_ServingStatus.SERVING);
    expect(UnaryLane.runs, before + 1);
  });

  test('a call with a deadline takes the full path', () async {
    int before = UnaryLane.runs;
    EchoReply reply = await echo.unary(
      EchoRequest(text: 'hi'),
      options: CallOptions(timeout: const Duration(seconds: 5)),
    );
    expect(reply.text, 'hi');
    expect(UnaryLane.runs, before);
  });

  test('a trailer the server refuses does not lose the status', () async {
    await expectLater(
      echo.unary(EchoRequest(text: 'badTrailer')),
      throwsA(grpcCode(StatusCode.notFound)),
    );
  });

  test('a message over the limit is RESOURCE_EXHAUSTED', () async {
    // 5 MiB comes in many reads: the body comes after the head
    await expectLater(
      echo.unary(EchoRequest(text: 'x' * (5 << 20))),
      throwsA(grpcCode(StatusCode.resourceExhausted)),
    );
    expect((await echo.unary(EchoRequest(text: 'after'))).text, 'after');
  });

  test('a handler that waits sees the cancel of the client', () async {
    sawCancel = Completer<bool>();
    ResponseFuture<EchoReply> call = echo.unary(EchoRequest(text: 'slow'));
    call.ignore();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await call.cancel();
    expect(await sawCancel.future, isTrue);
  });
}
