import 'dart:io';
import 'dart:typed_data';

import 'package:dox_core/dox_core.dart';
import 'package:dox_core/router/route_data.dart';
import 'package:dox_core/server/dox_server.dart';
import 'package:dox_grpc/src/grpc_call.dart';
import 'package:dox_grpc/src/grpc_options.dart';
import 'package:dox_grpc/src/grpc_status.dart';
import 'package:dox_grpc/src/unary_lane.dart';
import 'package:dox_grpc/src/wire.dart';
import 'package:grpc/grpc.dart' show GrpcError;
import 'package:grpc/service_api.dart';
import 'package:protobuf/protobuf.dart';

/// Serves gRPC services on the Dox server.
///
/// Needs `http2: true` in the `AppConfig`. Register the services in a
/// router with no prefix:
/// ```
/// class GrpcRouter extends Router {
///   @override
///   void register() {
///     Grpc.register(GreeterService());
///   }
/// }
/// ```
class Grpc {
  Grpc._();

  /// Adds the route `POST /<package.Service>/{method}` for [service]. A
  /// method the service does not have gets `UNIMPLEMENTED`. So does a
  /// gRPC call to a service that is not registered.
  ///
  /// The route skips `RequestTimeout`, so a long stream is not cut. Its
  /// errors (eg. a middleware that throws 401) go to the client as gRPC
  /// errors.
  ///
  /// Throws a [StateError] when a prefix or group changed the route path,
  /// because no gRPC client could reach it then.
  static void register(
    Service service, {
    GrpcOptions options = const GrpcOptions(),
  }) {
    GrpcServiceRoute route = GrpcServiceRoute(service, options);
    String path = '/${service.$name}/{method}';
    // few paths (one per method): the router keeps them
    Route.post(path, route.handle)
        .withoutMiddleware<RequestTimeout>()
        .renderErrorsWith(GrpcServiceRoute.renderError)
        .rememberPaths();
    _checkPath(Route().routes.last.path, path);
    if (Route().fallbacks.any(_isOurFallback)) return;
    Route.fallback(
      GrpcServiceRoute.unknownService,
      when: GrpcServiceRoute.isGrpcRequest,
    ).renderErrorsWith(GrpcServiceRoute.renderError);
    RouteData fallback = Route().fallbacks.last;
    _checkPath(fallback.path, '/');
    if (!_hasOnlyRouterMiddleware(fallback.preMiddleware)) {
      throw StateError(
        'dox_grpc: the first Grpc.register is inside Route.middleware. The '
        'fallback for unknown services would run that middleware too. '
        'Register the first service (eg. the HealthService) in a router '
        'with no prefix, outside Route.middleware.',
      );
    }
  }

  static bool _isOurFallback(RouteData data) {
    return data.fallbackWhen == GrpcServiceRoute.isGrpcRequest;
  }

  /// Throws when [actual] is not [expected], ignoring `//` and an end `/`.
  static void _checkPath(String actual, String expected) {
    if (_clean(actual) == _clean(expected)) return;
    throw StateError(
      'dox_grpc: the route is "$actual", but gRPC clients call '
      '"$expected". Register gRPC services in a router with no prefix, '
      'outside any Route.group or Route.prefix.',
    );
  }

  static String _clean(String path) {
    String clean = path.replaceAll(RegExp('/+'), '/');
    if (clean.length > 1 && clean.endsWith('/')) {
      clean = clean.substring(0, clean.length - 1);
    }
    return clean.isEmpty ? '/' : clean;
  }

  /// true when [middleware] is only what a router gets: the global
  /// middleware, then the middleware of one router. Any more came from a
  /// `Route.middleware` around the call.
  static bool _hasOnlyRouterMiddleware(List<dynamic> middleware) {
    if (middleware.isEmpty) return true;
    List<dynamic> global = Dox().allGlobalMiddleware;
    List<Router> routers = <Router>[
      ...Dox().config.routers,
      ...Dox().ioc.routers,
    ];
    if (_sameItems(middleware, global)) return true;
    for (Router router in routers) {
      if (_sameItems(middleware, <dynamic>[...global, ...router.middleware])) {
        return true;
      }
    }
    return false;
  }

  /// Same kinds, in order. A router makes its middleware list again on each
  /// call, so the objects themselves can not be compared.
  ///
  /// Known limit: the kinds are all we have. `RouteData` does not say which
  /// router a list came from. So a `Route.middleware([Auth], ...)` in a
  /// router A is not seen when another router B has `[Auth]` as its own
  /// middleware: both lists look the same.
  static bool _sameItems(List<dynamic> a, List<dynamic> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i].runtimeType != b[i].runtimeType) return false;
    }
    return true;
  }
}

/// The route of one service. Checks the request, then runs a [GrpcCall].
class GrpcServiceRoute {
  GrpcServiceRoute(this.service, this.options);

  final Service service;
  final GrpcOptions options;

  /// Completes when the call ended (null: it ended at once). The call
  /// sends the answer itself.
  Future<void>? handle(DoxRequest req) {
    HttpRequest raw = req.httpRequest;
    // Dox parsed the content type already: no second header lookup
    if (!isGrpcContentType(req.contentType)) {
      throw HttpStatusException(
        HttpStatus.unsupportedMediaType,
        message: 'content-type must be application/grpc',
      );
    }
    req.takeOverResponse();
    // null: the server has no HTTP/2 (eg. dart:io)
    GrpcStream? stream = DoxServer.adapter.grpcStream(raw);
    if (stream == null || !stream.isHttp2) {
      _reject(raw, stream);
      return Future<void>.value();
    }
    Object? name = req.param['method'];
    ServiceMethod<dynamic, dynamic>? method = name is String
        ? service.$lookupMethod(name)
        : null;
    if (method != null && UnaryLane.fits(stream, method, options)) {
      Uint8List? whole = stream.wholeBody;
      if (whole == null) return _readThenRun(raw, stream, method);
      return _unary(raw, stream, method, whole);
    }
    return _call(raw, stream, method).run();
  }

  /// a unary call whose body comes after its head: read it, then run
  Future<void> _readThenRun(
    HttpRequest raw,
    GrpcStream stream,
    ServiceMethod<dynamic, dynamic> method,
  ) async {
    Uint8List? body = await UnaryBody(stream, options).read();
    if (body == null) {
      // the client left (or was idle, and got its status): nothing more
      try {
        stream.end();
      } catch (_) {
        // the stream ended already
      }
      return;
    }
    await _unary(raw, stream, method, body);
  }

  /// the lane for one plain message, else the usual path with [whole]
  Future<void>? _unary(
    HttpRequest raw,
    GrpcStream stream,
    ServiceMethod<dynamic, dynamic> method,
    Uint8List whole,
  ) {
    Uint8List? message = UnaryLane.messageOf(whole, options);
    if (message == null) return _call(raw, stream, method).run(body: whole);
    return UnaryLane(
      stream,
      service,
      options,
      Dox().config.exceptionHandler,
      raw,
      showErrors(),
    ).run(method, message);
  }

  GrpcCall _call(
    HttpRequest raw,
    GrpcStream stream,
    ServiceMethod<dynamic, dynamic>? method,
  ) {
    return GrpcCall(
      stream,
      service,
      method,
      options,
      errors: Dox().config.exceptionHandler,
      request: raw,
      debug: showErrors(),
    );
  }

  static void _reject(HttpRequest raw, GrpcStream? stream) {
    const int status = HttpStatus.httpVersionNotSupported;
    const String why = 'gRPC needs HTTP/2 (set http2: true in the AppConfig)';
    if (stream != null) return stream.reject(status, why);
    raw.response
      ..statusCode = status
      ..headers.contentType = ContentType.text
      ..write(why)
      ..close();
  }

  /// like [isGrpcType], for a parsed content type
  static bool isGrpcContentType(ContentType? type) {
    if (type == null) return false;
    String sub = type.subType;
    return type.primaryType == 'application' &&
        (sub == 'grpc' || sub == 'grpc+proto');
  }

  /// `application/grpc` or `application/grpc+proto`, with any parameters
  static bool isGrpcType(String? value) {
    if (value == null) return false;
    if (value == 'application/grpc') return true;
    String type = value.split(';').first.trim().toLowerCase();
    return type == 'application/grpc' || type == 'application/grpc+proto';
  }

  /// A gRPC call: a `POST` with a gRPC content type. The fallback answers
  /// only these.
  static bool isGrpcRequest(HttpRequest req) {
    return req.method == 'POST' &&
        isGrpcType(req.headers.value(HttpHeaders.contentTypeHeader));
  }

  /// The fallback for a gRPC call to a service that is not registered.
  static DoxResponse unknownService(DoxRequest req) {
    return trailersOnly(
      GrpcException(
        GrpcStatus.unimplemented,
        'Service not found: ${req.httpRequest.uri.path}',
      ),
    );
  }

  /// An error before the call started (a middleware, or a body that
  /// fails) as a gRPC error. A request that is not gRPC at all keeps the
  /// normal Dox answer.
  static DoxResponse? renderError(Object error, DoxRequest req) {
    HttpRequest raw = req.httpRequest;
    if (!isGrpcType(raw.headers.value(HttpHeaders.contentTypeHeader))) {
      return null;
    }
    return trailersOnly(toGrpcException(error, debug: showErrors()));
  }

  /// [error] as a gRPC status. An HTTP error gets the gRPC status of its
  /// HTTP code, and keeps its message, but a 5xx keeps it only when [debug]
  /// is true. Any other error is `INTERNAL`, with its text only when
  /// [debug] is true.
  static GrpcException toGrpcException(Object error, {required bool debug}) {
    if (error is GrpcException) return error;
    if (error is GrpcError) {
      return GrpcException(
        GrpcStatus.fromCode(error.code),
        error.message,
        error.details ?? const <GeneratedMessage>[],
      );
    }
    if (error is IHttpException) {
      Object? message = error.message;
      // the text of a 5xx may show inner details: only in debug
      if (error.code >= 500 && !debug) {
        return GrpcException(GrpcStatus.fromHttp(error.code), 'Internal error');
      }
      return GrpcException(
        GrpcStatus.fromHttp(error.code),
        message is String ? message : null,
      );
    }
    return GrpcException(
      GrpcStatus.internal,
      debug ? '$error' : 'Internal error',
    );
  }

  /// A trailers-only answer: HTTP 200 with the gRPC status in the headers
  /// and no body.
  static DoxResponse trailersOnly(GrpcException error) {
    DoxResponse res = DoxResponse(null)
        .statusCode(HttpStatus.ok)
        .header(HttpHeaders.contentTypeHeader, 'application/grpc')
        .header('grpc-accept-encoding', 'identity,gzip')
        .header('grpc-status', '${error.status.code}');
    String? message = error.message;
    if (message != null && message.isNotEmpty) {
      res.header('grpc-message', GrpcWire.percentEncode(message));
    }
    return res;
  }
}
