import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dox_http_native/dox_http_native.dart';
import 'package:dox_http_server/dox_http_server.dart';

/// What dox_grpc needs from the HTTP/2 server. The only place that uses a
/// server API: everything else in dox_grpc talks to this, so a change in
/// a server package is fixed here.
abstract interface class GrpcStream {
  /// the stream of [request]: dox_http_native or dox_http_server
  factory GrpcStream(HttpRequest request) => request is DoxHttpRequest
      ? DartGrpcStream(request)
      : NativeGrpcStream(request);

  /// true when the client used HTTP/2. gRPC needs it for the trailers.
  bool get isHttp2;

  /// the request headers. Names are lower case.
  HttpHeaders get requestHeaders;

  /// the address of the client, when known
  InternetAddress? get remoteAddress;

  /// The request body in parts. Pause the subscription to hold the client
  /// back. A client reset ends it with an [HttpException].
  Stream<Uint8List> get body;

  /// The whole body, when it came with the request. Else null: listen to
  /// [body].
  Uint8List? get wholeBody;

  /// Completes once, when the client is gone before the answer was sent.
  /// Never completes for an answer that ends normally.
  Future<void> get gone;

  /// true once the status and the headers went out
  bool get headSent;

  void setHeader(String name, String value);
  void setTrailer(String name, String value);

  /// Starts the answer with [status], the gRPC content type and
  /// `grpc-accept-encoding` (and `grpc-encoding: gzip` when [gzip]), and
  /// the headers set so far.
  void start(int status, {bool gzip = false});

  /// Ends with `grpc-status: 0`, after the trailers set so far.
  void setOkTrailer();

  /// Adds body bytes. They go out on [flush] or at the end.
  void add(List<int> bytes);

  /// true when the server has room for more answer bytes, so a [flush]
  /// would complete at once. Before the first part it is false.
  bool get hasRoom;

  /// Sends what was added. Completes when the server has room for more.
  Future<void> flush();

  /// Ends the answer. Trailers set with [setTrailer] go out after the body.
  void end();

  /// A plain HTTP answer, for requests that are not gRPC at all.
  void reject(int status, String text);
}

/// [GrpcStream] on dox_http_server (the pure Dart server). It streams
/// every gRPC body to the handler: [wholeBody] is null.
class DartGrpcStream implements GrpcStream {
  DartGrpcStream(this._request) : _response = _request.response;

  final DoxHttpRequest _request;
  final DoxHttpResponse _response;

  @override
  bool get isHttp2 => _request.protocolVersion == '2.0';

  @override
  HttpHeaders get requestHeaders => _request.headers;

  @override
  InternetAddress? get remoteAddress => _request.connectionInfo.remoteAddress;

  @override
  Stream<Uint8List> get body => _request;

  @override
  Uint8List? get wholeBody => _request.isStreamed ? null : _request.fullBody;

  @override
  Future<void> get gone => _response.gone;

  @override
  bool get headSent => _response.headSent;

  @override
  void setHeader(String name, String value) =>
      _response.headers.set(name, value);

  @override
  void setTrailer(String name, String value) =>
      _response.trailers.set(name, value);

  @override
  void start(int status, {bool gzip = false}) {
    _response.statusCode = status;
    HttpHeaders headers = _response.headers;
    headers.removeAll(HttpHeaders.contentLengthHeader);
    headers.set(HttpHeaders.contentTypeHeader, 'application/grpc');
    headers.set('grpc-accept-encoding', 'identity,gzip');
    if (gzip) headers.set('grpc-encoding', 'gzip');
  }

  @override
  void setOkTrailer() => _response.trailers.set('grpc-status', '0');

  @override
  void add(List<int> bytes) => _response.add(bytes);

  @override
  bool get hasRoom => _response.hasRoom;

  @override
  Future<void> flush() => _response.flush();

  @override
  void end() => _response.end();

  @override
  void reject(int status, String text) {
    _response
      ..statusCode = status
      ..headers.contentType = ContentType.text
      ..write(text)
      ..end();
  }
}

/// [GrpcStream] on dox_http_native.
///
/// The native server gives an HTTP/2 request with `content-type:
/// application/grpc*` as a stream of body parts ([NativeRequest.isStreamed]).
/// A request that ends on its HEADERS is a normal request with an empty
/// body. Both are read the same way: listen to the request.
class NativeGrpcStream implements GrpcStream {
  NativeGrpcStream(HttpRequest request)
    : _request = request as NativeRequest,
      _response = request.response;

  final NativeRequest _request;
  final NativeResponse _response;

  /// true when the client used HTTP/2. gRPC needs it for the trailers.
  @override
  bool get isHttp2 => _request.protocolVersion == '2.0';

  /// the request headers. Names are lower case.
  @override
  HttpHeaders get requestHeaders => _request.headers;

  /// the address of the client, when known
  @override
  InternetAddress? get remoteAddress => _request.connectionInfo.remoteAddress;

  /// The request body in parts. Pause the subscription to hold the client
  /// back (the native server acks a part only after the listener took it).
  /// A client reset ends it with an [HttpException].
  @override
  Stream<Uint8List> get body => _request;

  /// The whole body, when it came with the request (the native server
  /// does this for a body of one DATA frame, the usual unary call). Else
  /// null: listen to [body].
  @override
  Uint8List? get wholeBody => _request.isStreamed ? null : _request.body;

  /// Completes once, when the client is gone (it reset the stream or the
  /// connection died) before the answer was sent. Never completes for an
  /// answer that ends normally.
  @override
  Future<void> get gone => _response.gone;

  /// true once the status and the headers went out
  @override
  bool get headSent => _response.headSent;

  @override
  void setHeader(String name, String value) {
    _response.headers.set(name, value);
  }

  @override
  void setTrailer(String name, String value) {
    _response.trailers.set(name, value);
  }

  /// the gRPC head and the OK trailer, encoded once: each call sends them
  static final HeaderLines _head = HeaderLines(const <String, String>{
    HttpHeaders.contentTypeHeader: 'application/grpc',
    'grpc-accept-encoding': 'identity,gzip',
  });
  static final HeaderLines _gzipHead = HeaderLines(const <String, String>{
    HttpHeaders.contentTypeHeader: 'application/grpc',
    'grpc-accept-encoding': 'identity,gzip',
    'grpc-encoding': 'gzip',
  });
  static final HeaderLines _ok = HeaderLines(const <String, String>{
    'grpc-status': '0',
  });

  /// Starts the answer with [status], the gRPC content type and
  /// `grpc-accept-encoding` (and `grpc-encoding: gzip` when [gzip]), and
  /// the headers set so far.
  @override
  void start(int status, {bool gzip = false}) {
    _response.statusCode = status;
    // the server presets text/plain: the lines replace it
    _response.headers.removeAll(HttpHeaders.contentLengthHeader);
    _response.headerLines = gzip ? _gzipHead : _head;
  }

  /// Ends with `grpc-status: 0`, after the trailers set so far.
  @override
  void setOkTrailer() {
    _response.trailerLines = _ok;
  }

  /// Adds body bytes. They go out on [flush] or at the end.
  @override
  void add(List<int> bytes) => _response.add(bytes);

  /// true when the native server has room for more answer bytes, so a
  /// [flush] would complete at once. Before the first part it is false:
  /// the first flush starts the stream.
  @override
  bool get hasRoom => _response.hasRoom;

  /// Sends what was added. Completes when the native server has room for
  /// more, so a fast writer waits for a slow client.
  @override
  Future<void> flush() => _response.flush();

  /// Ends the answer. Trailers set with [setTrailer] go out after the body.
  @override
  void end() => _response.end();

  /// A plain HTTP answer, for requests that are not gRPC at all.
  @override
  void reject(int status, String text) {
    _response
      ..statusCode = status
      ..headers.contentType = ContentType.text
      ..write(text)
      ..end();
  }
}
