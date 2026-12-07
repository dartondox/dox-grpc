import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:dox_core/dox_core.dart';
import 'package:dox_grpc/src/generated/google/rpc/status.pb.dart' as rpc;
import 'package:dox_grpc/src/grpc.dart';
import 'package:dox_grpc/src/grpc_options.dart';
import 'package:dox_grpc/src/pb/pb.dart';
import 'package:dox_grpc/src/unary_lane.dart';
import 'package:dox_grpc/src/grpc_status.dart';
import 'package:dox_grpc/src/idle_watch.dart';
import 'package:dox_grpc/src/wire.dart';
import 'package:grpc/grpc.dart' show GrpcError, ServerInterceptor;
import 'package:grpc/service_api.dart';
import 'package:protobuf/protobuf.dart';
import 'package:protobuf/well_known_types/google/protobuf/any.pb.dart';

/// One gRPC call: reads the request messages, runs the service method,
/// and writes the answer with its status in the trailers.
class GrpcCall extends IdleEntry implements ServiceCall {
  GrpcCall(
    this._stream,
    this._service,
    this._method,
    this._options, {
    required this._errors,
    required this._request,
    required this._debug,
    this._holdLimit = defaultHoldLimit,
  });

  /// How long a status waits for a handler that does not end, after the
  /// deadline or the idle timeout fired. It is the same as `ZOMBIE_WAIT` in
  /// `dox_http_native`: after this time the native server stops counting
  /// the call. Without it, a client that stays connected would wait for
  /// ever for a handler that hangs.
  static const Duration defaultHoldLimit = Duration(seconds: 30);

  final GrpcStream _stream;
  final Service _service;
  final Duration _holdLimit;

  /// null when the service has no such method
  final ServiceMethod<dynamic, dynamic>? _method;
  final GrpcOptions _options;
  final ExceptionHandler _errors;
  final HttpRequest _request;

  /// show the text of unknown errors to the client
  final bool _debug;

  /// made on first use: a unary call that came whole needs none
  late final GrpcMessageReader _reader = GrpcMessageReader(
    _options.maxReceiveMessageSize,
  );
  bool _readerMade = false;

  /// completes when the call ended (sent, failed or cancelled)
  final Completer<void> _finished = Completer<void>();

  /// made on first use: most calls never read them
  Map<String, String>? _clientMetadata;
  Map<String, String>? _headers;
  Map<String, String>? _trailers;

  /// true once [_headers] / [_trailers] went out: the getters give null
  bool _headersSent = false;
  bool _trailersSent = false;

  DateTime? _deadline;

  /// A cancel this close to the deadline counts as the deadline (see
  /// [_cancel]).
  static const Duration _deadlineSlack = Duration(milliseconds: 50);
  Timer? _timer;
  bool _timedOut = false;
  bool _canceled = false;

  /// true once the call has its end (a status, or the client left)
  bool _ended = false;

  /// true once the response headers are set on the response
  bool _headWritten = false;

  /// true once the handler ended (its answer stream is done or failed)
  bool _handlerDone = false;

  /// the status that waits to go out, see [_finish]
  Map<String, String>? _status;

  /// ends the wait for the handler when it takes too long, see [_holdLimit]
  Timer? _holdTimer;

  /// true once [_finish] ran. It runs only once.
  bool _finishRan = false;

  /// completes when a single answer that is still on its way ends, see
  /// [_stopAll]
  Completer<void>? _lateAnswer;

  /// true while the Future of a unary handler runs, see [_startSingle]
  bool _singleRunning = false;
  bool _received = false;

  /// the one message of a call with a single request. It goes to the
  /// handler only when the client is done, so a call with a bad second
  /// message never runs the handler.
  dynamic _single;

  /// frames that wait their turn, see [_pump]. Made on first use.
  late final Queue<GrpcFrame> _queued = Queue<GrpcFrame>();

  /// true while [_incoming] is held paused because of [_queued]
  bool _holding = false;

  /// true while a pump waits for the next event loop turn
  bool _turnPending = false;

  /// the `grpc-encoding` of the request, lower case. Read only for a
  /// compressed message.
  late final String? _requestEncoding = _stream.requestHeaders
      .value('grpc-encoding')
      ?.toLowerCase();
  bool _gzipResponses = false;

  StreamSubscription<Uint8List>? _incoming;
  StreamController<dynamic>? _requests;
  StreamSubscription<dynamic>? _responses;

  @override
  Map<String, String> get clientMetadata {
    Map<String, String>? metadata = _clientMetadata;
    if (metadata != null) return metadata;
    metadata = _clientMetadata = <String, String>{};
    _stream.requestHeaders.forEach(_addMetadata);
    return metadata;
  }

  @override
  Map<String, String>? get headers {
    if (_headersSent) return null;
    return _headers ??= <String, String>{};
  }

  @override
  Map<String, String>? get trailers {
    if (_trailersSent) return null;
    return _trailers ??= <String, String>{};
  }

  @override
  DateTime? get deadline => _deadline;

  /// true once the deadline passed (our timer ran, or the client cancelled
  /// at its deadline before our timer did)
  @override
  bool get isTimedOut => _timedOut;

  @override
  bool get isCanceled => _canceled;

  @override
  X509Certificate? get clientCertificate => null;

  @override
  InternetAddress? get remoteAddress => _stream.remoteAddress;

  /// Runs the call. Completes when it ended.
  /// [body]: the whole body when the caller read it already (a unary
  /// call whose body came after its head), else the stream gives it.
  Future<void> run({Uint8List? body}) {
    HttpHeaders requestHeaders = _stream.requestHeaders;
    _gzipResponses =
        _options.gzipResponses &&
        (requestHeaders.value('grpc-accept-encoding') ?? '')
            .toLowerCase()
            .split(',')
            .map(_trim)
            .contains('gzip');

    ServiceMethod<dynamic, dynamic>? method = _method;
    // a missing `te` is fine. When it is there, it must be `trailers`.
    String? te = requestHeaders.value('te');
    if (te != null && te != 'trailers' && te.toLowerCase() != 'trailers') {
      _endWith(
        GrpcException(GrpcStatus.internal, 'The te header must be trailers'),
      );
      return _finished.future;
    }
    if (method == null) {
      _endWith(
        GrpcException(
          GrpcStatus.unimplemented,
          'Method not found: ${_request.uri.path}',
        ),
      );
      return _finished.future;
    }

    String? rawTimeout = requestHeaders.value('grpc-timeout');
    Duration? timeout = GrpcWire.parseTimeout(rawTimeout);
    if (rawTimeout != null && timeout == null) {
      _endWith(
        GrpcException(GrpcStatus.internal, 'Malformed grpc-timeout header'),
      );
      return _finished.future;
    }

    _stream.onGone(_onGoneNow);
    if (timeout != null) {
      _deadline = DateTime.now().add(timeout);
      _timer = Timer(timeout, _onTimeout);
    }

    _touch();
    Uint8List? whole = body ?? _stream.wholeBody;
    if (whole != null && !method.streamingRequest) {
      // The usual unary call: the body came whole with the request. No
      // body stream, the handler starts now.
      try {
        _service.$onMetadata(this);
      } catch (error, stackTrace) {
        _endWith(_toException(error, stackTrace));
        return _finished.future;
      }
      if (_ended) return _finished.future;
      if (!_oneFrame(whole)) {
        if (whole.isNotEmpty) _onPart(whole);
        _onBodyDone();
      }
      return _finished.future;
    }
    StreamSubscription<Uint8List> incoming = _incoming = _stream.body.listen(
      _onPart,
      onError: _onBodyError,
      onDone: _onBodyDone,
    );
    if (!method.streamingRequest) {
      // One request message: no request stream. The handler starts when
      // the client is done, see [_startSingle].
      try {
        _service.$onMetadata(this);
      } catch (error, stackTrace) {
        _endWith(_toException(error, stackTrace));
      }
      return _finished.future;
    }
    // read only when the method listens to its requests
    incoming.pause();
    // the gate tells us when the handler reads again, see [_pump]
    StreamController<dynamic> requests = _requests = method.createRequestStream(
      _RequestGate(incoming, this),
    );

    try {
      _service.$onMetadata(this);
    } catch (error, stackTrace) {
      _endWith(_toException(error, stackTrace));
      return _finished.future;
    }
    if (_ended) return _finished.future;

    _responses = method
        .handle(this, requests.stream, const <ServerInterceptor>[])
        .listen(
          _onMessage,
          onError: _onMethodError,
          onDone: _onMethodDone,
          cancelOnError: true,
        );
    return _finished.future;
  }

  @override
  void sendHeaders() {
    if (_headWritten) throw GrpcError.internal('Headers already sent');
    _writeHead();
    _stream.flush().ignore();
  }

  @override
  void sendTrailers({int? status, String? message}) {
    GrpcStatus code = GrpcStatus.fromCode(status ?? 0);
    _endWith(GrpcException(code, message));
  }

  // ---- the request ----

  void _addMetadata(String name, List<String> values) {
    if (name.startsWith(':') ||
        name.startsWith('grpc-') ||
        name == 'content-type' ||
        name == 'te') {
      return;
    }
    _clientMetadata![name] = values.join(',');
  }

  /// The usual unary body: one whole frame. Read in place, with no reader
  /// and no queue. false when [whole] is not one frame: then the reader
  /// does it (and gives the errors).
  bool _oneFrame(Uint8List whole) {
    if (whole.length < 5 || whole[0] > 1) return false;
    int length = whole[1] << 24 | whole[2] << 16 | whole[3] << 8 | whole[4];
    if (whole.length != 5 + length) return false;
    if (length > _options.maxReceiveMessageSize) return false;
    _touch();
    // the body is the call's own: a view, no copy
    if (!_handleFrame(
      GrpcFrame(whole[0] == 1, Uint8List.sublistView(whole, 5)),
    )) {
      return true;
    }
    _startSingle();
    return true;
  }

  /// One part of the body. The frames go to [_queued] and [_pump] hands
  /// them over. The usual part (one message) is done at once.
  void _onPart(Uint8List part) {
    if (_ended) return;
    _touch();
    _readerMade = true;
    try {
      _queued.addAll(_reader.add(part));
    } on GrpcException catch (error) {
      _failRequest(error);
      return;
    }
    _pump();
  }

  /// Hands the queued frames to the handler, while it reads. When the
  /// handler pauses its request stream, the rest waits here and the body is
  /// held, so one big part with many small messages can not fill the memory
  /// of a slow handler. A zipped message is done one per event loop turn,
  /// so a small zipped part with hundreds of messages can not hold the
  /// isolate. The usual part (one message) needs no wait.
  void _pump() {
    if (_turnPending) return;
    ServiceMethod<dynamic, dynamic> method = _method!;
    while (_queued.isNotEmpty && !_ended) {
      if (method.streamingRequest && _requests!.isPaused) break;
      GrpcFrame frame = _queued.removeFirst();
      if (!_handleFrame(frame)) return;
      if (_queued.isEmpty || !method.streamingRequest) continue;
      // The request stream gives its events later. Wait for that, so a
      // handler that pauses on the first message is seen before the next
      // one. A zipped message waits a whole event loop turn.
      _turnPending = true;
      if (frame.compressed) {
        Future<void>.delayed(Duration.zero, _nextTurn);
      } else {
        scheduleMicrotask(_nextTurn);
      }
      break;
    }
    if (_ended) return;
    if (_queued.isNotEmpty && !_holding) {
      _holding = true;
      _incoming?.pause();
    } else if (_queued.isEmpty && _holding) {
      _holding = false;
      _incoming?.resume();
    }
  }

  void _nextTurn() {
    _turnPending = false;
    _pump();
  }

  /// the handler resumed its request stream. Later, so the controller is
  /// in its new state.
  void _onHandlerResume() {
    if (_queued.isNotEmpty) scheduleMicrotask(_pump);
  }

  /// false when the call ended because of this frame
  bool _handleFrame(GrpcFrame frame) {
    try {
      _onFrame(frame);
    } on GrpcException catch (error) {
      _failRequest(error);
      return false;
    }
    return !_ended;
  }

  void _onFrame(GrpcFrame frame) {
    ServiceMethod<dynamic, dynamic> method = _method!;
    if (_received && !method.streamingRequest) {
      throw GrpcException(GrpcStatus.unimplemented, 'Too many requests');
    }
    Uint8List data = frame.data;
    if (frame.compressed) {
      String? encoding = _requestEncoding;
      if (encoding == 'gzip') {
        data = GrpcWire.gzipDecode(data, _options.maxReceiveMessageSize);
      } else if (encoding == null || encoding == 'identity') {
        throw GrpcException(
          GrpcStatus.internal,
          'A compressed message, but no grpc-encoding',
        );
      } else {
        throw GrpcException(
          GrpcStatus.unimplemented,
          'Message compressed with $encoding, which is not supported',
        );
      }
    }
    dynamic message;
    try {
      message = method.deserialize(data);
    } catch (_) {
      throw GrpcException(
        GrpcStatus.internal,
        'Could not parse the request message',
      );
    }
    _received = true;
    if (method.streamingRequest) {
      _requests!.add(message);
    } else {
      _single = message;
    }
  }

  void _onBodyDone() {
    if (_ended) return;
    if (_readerMade && _reader.hasPartial) {
      _failRequest(
        GrpcException(GrpcStatus.internal, 'The last message is not whole'),
      );
    } else if (!_received && !_method!.streamingRequest) {
      _failRequest(
        GrpcException(GrpcStatus.unimplemented, 'No request received'),
      );
    } else if (!_method!.streamingRequest) {
      _startSingle();
    } else {
      _requests!.close();
    }
  }

  /// Runs the handler of a method with one request message. The generated
  /// handler takes a `Future<Q>` of the request type `Q`. A unary answer
  /// is a Future and is handled without a stream; a server stream is
  /// listened to like in the streaming path.
  void _startSingle() {
    ServiceMethod<dynamic, dynamic> method = _method!;
    _singleRunning = true;
    try {
      Future<dynamic> request = RequestFuture.of(method).value(_single);
      _single = null;
      // a dynamic call: Function.apply is a slow runtime call in AOT
      dynamic result = (method.handler as dynamic)(this, request);
      if (method.streamingResponse) {
        _singleRunning = false;
        // a stream that was listened to already throws here: the call
        // still ends, with INTERNAL
        _responses = (result as Stream<dynamic>).listen(
          _onMessage,
          onError: _onMethodError,
          onDone: _onMethodDone,
          cancelOnError: true,
        );
        return;
      }
      (result as Future<dynamic>).then(
        _onSingleAnswer,
        onError: _onSingleError,
      );
    } catch (error, stackTrace) {
      _singleRunning = false;
      _onMethodError(error, stackTrace);
    }
  }

  void _onSingleAnswer(dynamic message) {
    if (_lateAnswer != null) return _onLateDone();
    _onMessage(message);
    // a message that fails (eg. too big) ended the call, see [_stopAll]
    if (_lateAnswer != null) return _onLateDone();
    _singleRunning = false;
    _onMethodDone();
  }

  void _onSingleError(Object error, StackTrace stackTrace) {
    if (_lateAnswer != null) return _onLateError(error, stackTrace);
    _singleRunning = false;
    _onMethodError(error, stackTrace);
  }

  /// The request side failed (a bad message, an early end). The handler
  /// gets the error in its request stream, so it can not take a half
  /// request as a whole one. Then the call ends with the same error.
  void _failRequest(GrpcException error) {
    StreamController<dynamic>? requests = _requests;
    if (requests != null && !requests.isClosed) requests.addError(error);
    _endWith(error);
  }

  /// the client reset the stream
  void _onBodyError(Object error) => _cancel();

  /// the client reset the stream or the connection died. The server calls
  /// it in its own zone: the cancel runs in the zone of the call.
  void _onGoneNow() => _zone.runGuarded(_cancel);

  void _onTimeout() {
    if (_ended) return;
    _timedOut = true;
    _canceled = true;
    _failRequest(
      GrpcException(GrpcStatus.deadlineExceeded, 'Deadline exceeded'),
    );
  }

  /// Marks the call as active. Called on each message in or out. The
  /// first call adds it to the shared [IdleWatch] of its idle timeout.
  void _touch() {
    if (touched) return;
    Duration? idle = _options.idleTimeout;
    if (idle == null || _ended) return;
    IdleWatch.of(idle).add(this);
    touched = true;
  }

  /// the zone of the call: the idle end runs in it
  final Zone _zone = Zone.current;

  @override
  void idleFired() => _zone.runGuarded(_onIdle);

  void _onIdle() {
    if (_ended) return;
    _canceled = true;
    _failRequest(
      GrpcException(
        GrpcStatus.deadlineExceeded,
        'No message for ${_options.idleTimeout!.inSeconds} s (idle timeout)',
      ),
    );
  }

  // ---- the answer ----

  void _onMessage(dynamic message) {
    if (_ended) return;
    ServiceMethod<dynamic, dynamic> method = _method!;
    List<int> bytes;
    try {
      bytes = message is DoxMessage
          ? UnaryLane.bytesOf(message)
          : method.serialize(message);
    } catch (error, stackTrace) {
      _endWith(_toException(error, stackTrace));
      return;
    }
    if (bytes.length > _options.maxSendMessageSize) {
      _endWith(
        GrpcException(
          GrpcStatus.resourceExhausted,
          'Sent message larger than max '
          '(${bytes.length} vs. ${_options.maxSendMessageSize})',
        ),
      );
      return;
    }
    if (_gzipResponses) bytes = GrpcWire.gzipEncode(bytes);
    if (!_headWritten) {
      try {
        _writeHead();
      } catch (error, stackTrace) {
        _endWith(_toException(error, stackTrace));
        return;
      }
    }
    _stream.add(GrpcWire.frame(bytes, compressed: _gzipResponses));
    _touch();
    if (!method.streamingResponse) return;
    // Room in the native window: no pause. The part goes out with the
    // next write of the server, together with the parts made after it.
    if (_stream.hasRoom) return;
    // The first part (it starts the stream), or the window is full: send
    // it now, and wait while the client is slow
    StreamSubscription<dynamic> responses = _responses!;
    responses.pause();
    _stream.flush().then(_resume, onError: _resume);
  }

  void _resume(Object? _) {
    _touch();
    StreamSubscription<dynamic>? responses = _responses;
    if (responses != null && responses.isPaused) responses.resume();
  }

  void _onMethodDone() {
    _handlerDone = true;
    _endWith(GrpcException(GrpcStatus.ok));
  }

  void _onMethodError(Object error, StackTrace stackTrace) {
    _handlerDone = true;
    _endWith(_toException(error, stackTrace));
  }

  /// the status, headers and the default response headers
  void _writeHead() {
    _headWritten = true;
    _stream.start(HttpStatus.ok, gzip: _gzipResponses);
    _headers?.forEach(_setCustomHeader);
    _headers = null;
    _headersSent = true;
  }

  /// A header the native server refuses (eg. a value with a non-ASCII
  /// letter or a control char) is dropped and reported. The call goes on,
  /// and it still ends with its own status.
  void _setCustomHeader(String name, String value) {
    String lower = name.toLowerCase();
    // the head lines have these: the call sets them, not the handler
    if (lower.startsWith(':') ||
        lower == 'content-type' ||
        lower == 'grpc-accept-encoding' ||
        lower == 'grpc-encoding') {
      return;
    }
    try {
      _stream.setHeader(lower, value);
    } catch (error, stackTrace) {
      _reportBadMetadata('header', lower, error, stackTrace);
    }
  }

  /// like [_setCustomHeader], for a trailer
  void _setCustomTrailer(String name, String value) {
    String lower = name.toLowerCase();
    if (lower.startsWith(':') || lower == 'content-type') return;
    try {
      _stream.setTrailer(lower, value);
    } catch (error, stackTrace) {
      _reportBadMetadata('trailer', lower, error, stackTrace);
    }
  }

  void _reportBadMetadata(
    String kind,
    String name,
    Object error,
    StackTrace stackTrace,
  ) {
    _errors.reportFor(
      _request,
      StateError('dox_grpc: dropped the $kind "$name": $error'),
      stackTrace,
    );
  }

  /// Ends the call with [error] (or OK). Before any message this is a
  /// trailers-only answer: the status goes in the headers.
  void _endWith(GrpcException error, [Map<String, String>? extra]) {
    if (_ended) return;
    _ended = true;
    _timer?.cancel();
    IdleWatch.remove(this);

    String? message = error.message;
    Map<String, String>? custom = _trailers;
    _trailers = null;
    _trailersSent = true;
    if (error.status.code == 0 &&
        (custom == null || custom.isEmpty) &&
        extra == null &&
        (message == null || message.isEmpty) &&
        error.details.isEmpty) {
      // the usual end: no map to build
      _status = _okStatus;
    } else {
      _status = statusOf(error, custom, extra);
    }
    if (_canceled) {
      // past the deadline (or idle): the status waits for the handler, so
      // the native server counts the call until the handler really ended
      _endAfterHandler();
      return;
    }
    _finish(null);
    _stopAll();
  }

  static const Map<String, String> _okStatus = <String, String>{
    'grpc-status': '0',
  };

  /// the status trailers of [error], after [custom] and [extra]
  static Map<String, String> statusOf(
    GrpcException error,
    Map<String, String>? custom,
    Map<String, String>? extra,
  ) {
    Map<String, String> trailers = <String, String>{
      ...?custom,
      ...?extra,
      'grpc-status': '${error.status.code}',
    };
    String? message = error.message;
    if (message != null && message.isNotEmpty) {
      trailers['grpc-message'] = GrpcWire.percentEncode(message);
    }
    if (error.details.isNotEmpty) {
      trailers['grpc-status-details-bin'] = _details(error);
    }
    return trailers;
  }

  /// Sends [_status] (when set) and ends the answer.
  void _finish(Object? _) {
    if (_finishRan) return;
    _finishRan = true;
    _holdTimer?.cancel();
    Map<String, String>? trailers = _status;
    _status = null;
    try {
      if (trailers == null) {
        // the client is gone: no status
      } else if (_headWritten && identical(trailers, _okStatus)) {
        _stream.setOkTrailer();
      } else if (_headWritten) {
        trailers.forEach(_setCustomTrailer);
      } else {
        _writeHead();
        trailers.forEach(_setCustomHeader);
      }
    } catch (error, stackTrace) {
      try {
        _reportBadMetadata('status', 'grpc-status', error, stackTrace);
      } catch (_) {
        // the app's error reporter threw: the call must still end
      }
    } finally {
      // the call must always end, or the client waits for ever
      try {
        _stream.end();
      } catch (error, stackTrace) {
        try {
          _errors.reportFor(_request, error, stackTrace);
        } catch (_) {
          // the app's error reporter threw: the call must still end
        }
      }
      _finished.complete();
    }
  }

  /// Stops the handler, and ends the answer only once the handler really
  /// ended. A Dart handler can not be killed. The native server counts a
  /// call against `maxConcurrentStreams` until its answer ends, so a client
  /// that cancels calls fast can not pile up handler work. A handler that
  /// never ends: the native server stops counting it after 30 s.
  void _endAfterHandler() {
    Future<void>? running = _stopAll();
    if (running == null) {
      _finish(null);
      return;
    }
    // a status does not wait for ever for a handler that hangs
    if (_status != null) _holdTimer = Timer(_holdLimit, _finishNow);
    running.then(_finish, onError: _finish);
  }

  void _finishNow() => _finish(null);

  /// The client left or reset the stream: stop, send no status.
  void _cancel() {
    if (_ended) return;
    _ended = true;
    _canceled = true;
    DateTime? deadline = _deadline;
    // the client's timer starts when it sends the call, ours when the call
    // comes, so its cancel at its deadline can come a bit before ours
    if (deadline != null &&
        !DateTime.now().add(_deadlineSlack).isBefore(deadline)) {
      _timedOut = true;
    }
    _timer?.cancel();
    IdleWatch.remove(this);
    // the request stream is already closed when the client sent all its
    // messages before it left
    StreamController<dynamic>? requests = _requests;
    if (requests != null && !requests.isClosed) {
      requests.addError(GrpcError.cancelled('Cancelled'));
    }
    _status = null;
    _endAfterHandler();
  }

  /// Stops reading and stops the handler. Returns a Future that completes
  /// once the handler really ended, or null when it is not running.
  Future<void>? _stopAll() {
    StreamController<dynamic>? requests = _requests;
    if (requests != null && !requests.isClosed) requests.close();
    if (_readerMade) _queued.clear();
    _incoming?.cancel();
    if (_singleRunning && !_handlerDone) {
      // a unary answer is still on its way: wait for it, see
      // [_onSingleAnswer]
      return (_lateAnswer = Completer<void>()).future;
    }
    StreamSubscription<dynamic>? responses = _responses;
    if (responses == null || _handlerDone) return null;
    if (_method!.streamingResponse) {
      // a stream stops here. The cancel of an async* method completes when
      // its body exited (after its await and its finally blocks). An error
      // of its cleanup comes with the cancel.
      return responses.cancel().then(_ignore, onError: _reportLate);
    }
    // a single answer is still on its way, maybe with an error. Keep
    // listening, so a late error is reported and not lost, and so we know
    // when the handler ended. A cancel would not wait for it.
    Completer<void> late = _lateAnswer = Completer<void>();
    responses
      ..onData(_ignore)
      ..onError(_onLateError)
      ..onDone(_onLateDone);
    return late.future;
  }

  static void _ignore(Object? _) {}

  /// An error of the handler after the call ended. The client has its
  /// status already, so the error is only reported.
  void _reportLate(Object error, StackTrace stackTrace) {
    try {
      _toException(error, stackTrace);
    } catch (_) {
      // the error handler itself failed: nobody is left to tell, and the
      // call must still end
    }
  }

  /// the single answer failed after the call ended (it is cancelled on
  /// error, so no done comes)
  void _onLateError(Object error, StackTrace stackTrace) {
    _reportLate(error, stackTrace);
    _onLateDone();
  }

  void _onLateDone() {
    _handlerDone = true;
    Completer<void>? late = _lateAnswer;
    _lateAnswer = null;
    late?.complete();
  }

  /// `google.rpc.Status` with the details, base64 for the `-bin` header
  static String _details(GrpcException error) {
    rpc.Status status = rpc.Status(
      code: error.status.code,
      message: error.message ?? '',
      details: error.details.map(_pack),
    );
    return GrpcWire.encodeBinary(status.writeToBuffer());
  }

  static Any _pack(GeneratedMessage message) => Any.pack(message);

  static String _trim(String text) => text.trim();

  /// Any error as a gRPC status. An error that is not a gRPC or HTTP error
  /// is INTERNAL. It is reported, and its text is hidden outside debug mode.
  GrpcException _toException(Object error, StackTrace stackTrace) {
    if (error is! GrpcException &&
        error is! GrpcError &&
        !(error is IHttpException && error.code < 500)) {
      _errors.reportFor(_request, error, stackTrace);
    }
    return GrpcServiceRoute.toGrpcException(error, debug: _debug);
  }
}

/// The body subscription, as the request stream of the method sees it. A
/// resume tells the call, so it can hand over the frames that waited.
class _RequestGate implements StreamSubscription<Uint8List> {
  _RequestGate(this._inner, this._call);

  final StreamSubscription<Uint8List> _inner;
  final GrpcCall _call;

  @override
  void pause([Future<void>? resumeSignal]) => _inner.pause(resumeSignal);

  @override
  void resume() {
    _inner.resume();
    _call._onHandlerResume();
  }

  @override
  bool get isPaused => _inner.isPaused;

  @override
  Future<void> cancel() => _inner.cancel();

  @override
  void onData(void Function(Uint8List data)? handleData) =>
      _inner.onData(handleData);

  @override
  void onError(Function? handleError) => _inner.onError(handleError);

  @override
  void onDone(void Function()? handleDone) => _inner.onDone(handleDone);

  @override
  Future<E> asFuture<E>([E? futureValue]) => _inner.asFuture(futureValue);
}

/// Makes a `Future<Q>` for the request type `Q` of a method. `Q` is only
/// known at run time, and the generated handler of a unary method takes a
/// `Future<Q>`: a `Future<dynamic>` fails its type check.
///
/// How: a `Future<Q>` that failed is made once per method, from the
/// `StreamController<Q>` of the method. Its `catchError` gives a new
/// `Future<Q>` with the value that the error handler returns.
///
/// All of this runs in the root zone. An error does not go from one error
/// zone to another (Dox serves each port in its own zone), so a
/// `catchError` from another zone would never run, and the call would
/// hang. The value future that it gives goes to any zone.
class RequestFuture {
  RequestFuture._(this._failed);

  static final Map<ServiceMethod<dynamic, dynamic>, RequestFuture> _cache =
      Map<ServiceMethod<dynamic, dynamic>, RequestFuture>.identity();

  /// the maker for [method], made on first use
  static RequestFuture of(ServiceMethod<dynamic, dynamic> method) {
    return _cache[method] ??= RequestFuture._(
      Zone.root.runUnary(_failedFuture, method),
    );
  }

  final Future<dynamic> _failed;

  /// a `Future<Q>` that completes with [message]
  Future<dynamic> value(Object? message) {
    _Value value = _Value(message);
    if (identical(Zone.current, Zone.root)) return value.from(_failed);
    return Zone.root.runBinary(_from, value, _failed);
  }

  static Future<dynamic> _from(_Value value, Future<dynamic> failed) {
    return value.from(failed);
  }

  static Future<dynamic> _failedFuture(ServiceMethod<dynamic, dynamic> method) {
    StreamSubscription<void> none = const Stream<void>.empty().listen(null);
    StreamController<dynamic> typed = method.createRequestStream(none);
    Future<dynamic> first = typed.stream.first;
    typed.close();
    first.ignore();
    return first;
  }
}

class _Value {
  _Value(this.message);

  final Object? message;

  Object? give(Object _) => message;

  /// a `Future<Q>` with [message], from the failed `Future<Q>` [failed]
  Future<dynamic> from(Future<dynamic> failed) => failed.catchError(give);
}
