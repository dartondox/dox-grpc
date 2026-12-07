import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dox_core/dox_core.dart';
import 'package:grpc/grpc.dart' show GrpcError;
import 'package:grpc/service_api.dart';

import 'grpc.dart';
import 'grpc_call.dart';
import 'grpc_options.dart';
import 'grpc_status.dart';
import 'idle_watch.dart';
import 'pb/pb.dart';
import 'wire.dart';

/// A unary method whose handler may answer at once (no Future). A
/// handler that returns a value is answered in the same call.
class DoxUnaryMethod<Q, R> extends ServiceMethod<Q, R> {
  DoxUnaryMethod(
    String name,
    this.direct,
    Q Function(List<int>) decode,
    List<int> Function(R) encode,
  ) : super(name, _wrap(direct), false, false, decode, encode);

  /// the handler, with the request itself
  final FutureOr<R> Function(ServiceCall, Q) direct;

  /// for the usual path (streams): the handler with a Future request
  static Future<R> Function(ServiceCall, Future<Q>) _wrap<Q, R>(
    FutureOr<R> Function(ServiceCall, Q) direct,
  ) {
    return (ServiceCall call, Future<Q> request) async =>
        direct(call, await request);
  }

  /// calls [direct] with [request]: a dynamic call would be slow
  FutureOr<Object?> callDirect(ServiceCall call, Object? request) {
    return direct(call, request as Q);
  }
}

/// Reads the whole body of a unary call whose body came after its head.
/// null when the client left, or when it sent nothing for the idle
/// timeout (then the call ended with `DEADLINE_EXCEEDED`).
final class UnaryBody extends IdleEntry {
  UnaryBody(this._stream, this._options);

  final GrpcStream _stream;
  final GrpcOptions _options;
  final BytesBuilder _parts = BytesBuilder(copy: false);
  final Completer<Uint8List?> _done = Completer<Uint8List?>();
  final Zone _zone = Zone.current;
  StreamSubscription<Uint8List>? _body;

  Future<Uint8List?> read() {
    _body = _stream.body.listen(_part, onError: _failed, onDone: _ended);
    Duration? idle = _options.idleTimeout;
    if (idle != null) IdleWatch.of(idle).add(this);
    return _done.future;
  }

  /// the first 5 bytes: the frame head, for the size check
  final Uint8List _head = Uint8List(5);
  int _size = 0;

  void _part(Uint8List part) {
    if (_done.isCompleted) return;
    touched = true;
    for (int i = 0; i < part.length && _size + i < 5; i++) {
      _head[_size + i] = part[i];
    }
    _size += part.length;
    // like GrpcMessageReader: a message over the limit is refused before
    // it is read, and the body never grows past one message of the limit
    int max = _options.maxReceiveMessageSize;
    if (_size >= 5) {
      int length = _head[1] << 24 | _head[2] << 16 | _head[3] << 8 | _head[4];
      if (length > max || _size > 5 + max) {
        return _refuse(
          GrpcException(
            GrpcStatus.resourceExhausted,
            'Received message larger than max ($length vs. $max)',
          ),
        );
      }
    }
    _parts.add(part);
  }

  void _ended() {
    IdleWatch.remove(this);
    if (!_done.isCompleted) _done.complete(_parts.takeBytes());
  }

  void _failed(Object _) {
    IdleWatch.remove(this);
    if (!_done.isCompleted) _done.complete(null);
  }

  @override
  void idleFired() => _zone.runGuarded(_onIdle);

  void _onIdle() {
    if (_done.isCompleted) return;
    _refuse(
      GrpcException(
        GrpcStatus.deadlineExceeded,
        'No message for ${_options.idleTimeout!.inSeconds} s (idle timeout)',
      ),
    );
  }

  /// ends the call with [error] as a trailers-only answer
  void _refuse(GrpcException error) {
    IdleWatch.remove(this);
    _done.complete(null);
    _body?.cancel();
    _parts.clear();
    Map<String, String> status = GrpcCall.statusOf(error, null, null);
    try {
      // a trailers-only answer
      _stream.start(HttpStatus.ok);
      status.forEach(_stream.setHeader);
    } finally {
      _stream.end();
    }
  }
}

/// The usual unary call: one whole, plain request message, no deadline.
/// Like a plain route: decode, run the handler, write the answer. No
/// streams, no timers. A handler that returns a Future also gets the
/// cancel of the client and the idle timeout, like the usual path.
final class UnaryLane extends IdleEntry implements ServiceCall {
  UnaryLane(
    this._stream,
    this._service,
    this._options,
    this._errors,
    this._request,
    this._debug,
  );

  final GrpcStream _stream;
  final Service _service;
  final GrpcOptions _options;
  final ExceptionHandler _errors;
  final HttpRequest _request;
  final bool _debug;

  Map<String, String>? _clientMetadata;
  Map<String, String>? _headers;
  Map<String, String>? _trailers;
  bool _headWritten = false;
  bool _ended = false;
  bool _canceled = false;

  /// true when a call of [method] can take the lane, by its head: unary,
  /// no deadline, no gzip
  static bool fits(
    GrpcStream stream,
    ServiceMethod<dynamic, dynamic> method,
    GrpcOptions options,
  ) {
    if (method.streamingRequest || method.streamingResponse) return false;
    if (options.gzipResponses) return false;
    HttpHeaders headers = stream.requestHeaders;
    if (headers.value('grpc-timeout') != null) return false;
    String? te = headers.value('te');
    return te == null || te == 'trailers';
  }

  /// the request message of [whole] when it is one plain frame in the
  /// limit, else null (the usual path gives the error)
  static Uint8List? messageOf(Uint8List whole, GrpcOptions options) {
    if (whole.length < 5 || whole[0] != 0) return null;
    int length = whole[1] << 24 | whole[2] << 16 | whole[3] << 8 | whole[4];
    if (whole.length != 5 + length) return null;
    if (length > options.maxReceiveMessageSize) return null;
    return Uint8List.sublistView(whole, 5);
  }

  /// how many calls took the lane, for the tests
  static int runs = 0;

  /// Runs the call. null when it ended at once, else a Future that
  /// completes when it ended.
  Future<void>? run(ServiceMethod<dynamic, dynamic> method, Uint8List bytes) {
    _method = method;
    runs++;
    Object? result;
    try {
      _service.$onMetadata(this);
      if (_ended) return null;
      Object? request = method.requestDeserializer(bytes);
      result = method is DoxUnaryMethod
          ? method.callDirect(this, request)
          : (method.handler as dynamic)(
              this,
              RequestFuture.of(method).value(request),
            );
    } catch (error, stackTrace) {
      _fail(error, stackTrace);
      return null;
    }
    if (result is Future<Object?>) {
      _watch();
      return result.then(_answer, onError: _fail);
    }
    _answer(result);
    return null;
  }

  /// the zone of the call: the cancel and the idle end run in it
  final Zone _zone = Zone.current;

  /// for a handler that waits: the cancel of the client and the idle timeout
  void _watch() {
    if (_ended) return;
    _stream.onGone(_onGoneNow);
    Duration? idle = _options.idleTimeout;
    if (idle != null) IdleWatch.of(idle).add(this);
  }

  void _onGoneNow() => _zone.runGuarded(_cancel);

  /// the client reset the stream or left: no status, the stream ends when
  /// the handler ends
  void _cancel() {
    _canceled = true;
    IdleWatch.remove(this);
  }

  @override
  void idleFired() => _zone.runGuarded(_onIdle);

  /// Idle: the status waits for the handler (up to the hold limit, like
  /// the usual path), so the stream counts until the handler ended.
  void _onIdle() {
    if (_ended) return;
    _canceled = true;
    _idle = GrpcException(
      GrpcStatus.deadlineExceeded,
      'No message for ${_options.idleTimeout!.inSeconds} s (idle timeout)',
    );
    _hold = Timer(GrpcCall.defaultHoldLimit, _endIdle);
  }

  GrpcException? _idle;
  Timer? _hold;

  void _endIdle() => _endWith(_idle!);

  void _answer(Object? message) {
    if (_ended) return;
    if (_canceled) {
      _endWith(_idle ?? GrpcException(GrpcStatus.cancelled, 'Cancelled'));
      return;
    }
    Uint8List frame;
    try {
      frame = _frameOf(message);
    } catch (error, stackTrace) {
      _fail(error, stackTrace);
      return;
    }
    if (frame.length - 5 > _options.maxSendMessageSize) {
      _endWith(
        GrpcException(
          GrpcStatus.resourceExhausted,
          'The response message is larger than the limit',
        ),
      );
      return;
    }
    _ended = true;
    IdleWatch.remove(this);
    if (!_headWritten) _writeHead();
    _stream.add(frame);
    Map<String, String>? custom = _trailers;
    if (custom != null && custom.isNotEmpty) custom.forEach(_setCustomTrailer);
    _stream
      ..setOkTrailer()
      ..end();
  }

  /// the bytes of [message], with no frame head
  static Uint8List bytesOf(DoxMessage message) => Pb.toBytes(message);

  Uint8List _frameOf(Object? message) {
    if (message is DoxMessage) {
      int size = message.wireSize;
      Uint8List out = Uint8List(5 + size);
      out[1] = size >> 24;
      out[2] = size >> 16;
      out[3] = size >> 8;
      out[4] = size;
      message.writeTo(out, 5);
      return out;
    }
    return GrpcWire.frame(_methodSerialize(message));
  }

  ServiceMethod<dynamic, dynamic>? _method;

  List<int> _methodSerialize(Object? message) {
    return _method!.serialize(message);
  }

  void _fail(Object error, StackTrace stackTrace) {
    if (error is! GrpcException &&
        error is! GrpcError &&
        !(error is IHttpException && error.code < 500)) {
      _errors.reportFor(_request, error, stackTrace);
    }
    _endWith(GrpcServiceRoute.toGrpcException(error, debug: _debug));
  }

  void _endWith(GrpcException error) {
    if (_ended) return;
    _ended = true;
    IdleWatch.remove(this);
    _hold?.cancel();
    GrpcException? idle = _idle;
    if (idle != null) error = idle;
    if (_canceled && idle == null) {
      // the client is gone: no status
      _stream.end();
      return;
    }
    // each trailer alone: a bad one of the handler does not lose the status
    Map<String, String> status = GrpcCall.statusOf(error, _trailers, null);
    _trailers = null;
    try {
      if (_headWritten) {
        status.forEach(_setCustomTrailer);
      } else {
        // no message: a trailers-only answer, the status in the head
        _writeHead();
        status.forEach(_setCustomHeader);
      }
    } catch (badMetadata, stackTrace) {
      // a value the server refuses: report it, the call still ends
      _errors.reportFor(_request, badMetadata, stackTrace);
    } finally {
      _stream.end();
    }
  }

  void _writeHead() {
    _headWritten = true;
    _stream.start(HttpStatus.ok);
    _headers?.forEach(_setCustomHeader);
    _headers = null;
  }

  /// like `GrpcCall`: the call sets its own head lines, and a value the
  /// server refuses is dropped and reported
  void _setCustomHeader(String name, String value) {
    String lower = name.toLowerCase();
    if (lower.startsWith(':') ||
        lower == 'content-type' ||
        lower == 'grpc-accept-encoding' ||
        lower == 'grpc-encoding') {
      return;
    }
    try {
      _stream.setHeader(lower, value);
    } catch (error, stackTrace) {
      _errors.reportFor(_request, error, stackTrace);
    }
  }

  void _setCustomTrailer(String name, String value) {
    String lower = name.toLowerCase();
    if (lower.startsWith(':') || lower == 'content-type') return;
    try {
      _stream.setTrailer(lower, value);
    } catch (error, stackTrace) {
      _errors.reportFor(_request, error, stackTrace);
    }
  }

  // ---- ServiceCall ----

  @override
  Map<String, String> get clientMetadata {
    Map<String, String>? metadata = _clientMetadata;
    if (metadata != null) return metadata;
    metadata = _clientMetadata = <String, String>{};
    _stream.requestHeaders.forEach(_addMetadata);
    return metadata;
  }

  void _addMetadata(String name, List<String> values) {
    if (name.startsWith(':') ||
        name.startsWith('grpc-') ||
        name == 'content-type' ||
        name == 'te') {
      return;
    }
    _clientMetadata![name] = values.join(',');
  }

  @override
  Map<String, String>? get headers =>
      _headWritten ? null : _headers ??= <String, String>{};

  @override
  Map<String, String>? get trailers =>
      _ended ? null : _trailers ??= <String, String>{};

  @override
  DateTime? get deadline => null;

  @override
  bool get isTimedOut => false;

  @override
  bool get isCanceled => _canceled;

  @override
  X509Certificate? get clientCertificate => null;

  @override
  InternetAddress? get remoteAddress => _stream.remoteAddress;

  @override
  void sendHeaders() {
    if (_headWritten) throw GrpcError.internal('Headers already sent');
    _writeHead();
    _stream.flush().ignore();
  }

  @override
  void sendTrailers({int? status, String? message}) {
    _endWith(GrpcException(GrpcStatus.fromCode(status ?? 0), message));
  }
}
