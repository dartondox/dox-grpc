import 'dart:async';

import 'package:dox_grpc/src/grpc_call.dart';
import 'package:grpc/service_api.dart';
import 'package:test/test.dart';

Future<String> _handler(ServiceCall call, Future<int> request) async {
  return 'got ${await request}';
}

int _read(List<int> bytes) => bytes.first;

List<int> _write(String text) => text.codeUnits;

void main() {
  test('a typed request Future completes in any error zone', () async {
    ServiceMethod<int, String> method = ServiceMethod<int, String>(
      'Get',
      _handler,
      false,
      false,
      _read,
      _write,
    );
    List<Object> uncaught = <Object>[];
    // Dox serves each port in its own zone: the first call comes from
    // one, a later call from another
    Future<Object?> inZone(int value) {
      Completer<Object?> done = Completer<Object?>();
      runZonedGuarded(() {
        Future<dynamic> request = RequestFuture.of(method).value(value);
        expect(request, isA<Future<int>>());
        request.then(done.complete);
      }, (Object error, StackTrace _) => uncaught.add(error));
      return done.future.timeout(const Duration(seconds: 2));
    }

    expect(await inZone(1), 1);
    expect(await inZone(2), 2);
    expect(await RequestFuture.of(method).value(3), 3);
    expect(uncaught, isEmpty);
  });
}
