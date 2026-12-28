## 0.1.0

- Faster: a `string` field of 64 characters or more uses the UTF-8 code of `dox_convert`. On a local test of the message code (Linux, AOT), a message with ASCII fields of 1,000 characters is 4 to 8 times faster to write. It is approximately 5 times faster to read. Shorter text uses the same code as before. It is not necessary to generate the code of an app again.
- This package now depends on `dox_convert`.
- To get this version, change the constraint in your `pubspec.yaml` to `dox_grpc: ^0.1.0`. The constraint `^0.0.5` does not accept it.

## 0.0.5

- New: a build_runner builder makes the Dart code of `protos/**.proto` in `lib/generated/`. The file names, the class names and the method names are the same as the names that `protoc` gives. An app opts in with `protos/**` in the sources of its `build.yaml`. You do not need `protoc` or `package:protobuf`. See "Write a service" in the README for the limits.
- New: the generated messages implement `DoxMessage`. They know their size and write their bytes into one buffer, with no copy.
- New: the generated unary methods use `DoxUnaryMethod`. A handler can give the answer directly (`FutureOr`). A unary call that comes whole on `dox_http_server` runs the handler immediately, with no stream and no `Future`. On a local test with 2 server cores, a unary call went from approximately 523,000 to 1,200,000 calls a second.
- New: the well-known types (`empty`, `timestamp`, `duration`, `wrappers`, `field_mask`, `struct`, `any`) are in `package:dox_grpc/protobuf/google/protobuf/`.
- Changed: `dox grpc:install` adds `protos/**` to the `build.yaml` sources, and makes a `build.yaml` if there is none. It does not add `grpc` and `protobuf` any more. The next steps use build_runner, not `protoc`.

- Faster: a unary call that came whole reads its one message in place. It makes no message reader and no frame queue.
- Faster: the call gets the end of the client from `GrpcStream.onGone()`, with no `Future`.
- Faster: the route of a service keeps its paths (`Route.rememberPaths()`), so the router finds the method with no scan.
- Fixed: a unary call whose body comes after its head refuses a message over `maxReceiveMessageSize` with `RESOURCE_EXHAUSTED` as soon as the frame head says so. Before this fix, the call read the whole body, and on a server with a smaller `maxBodySize` the client got HTTP `413` (gRPC `UNKNOWN`).
- This needs dox_core 3.2.13 and dox_annotation 3.2.3.

## 0.0.4

- New: gRPC also works on `dox_http_server`. The call gets its HTTP/2 stream from the server adapter of Dox (`ServerAdapter.grpcStream()`), not from `dox_http_native`. Thus this package does not depend on `dox_http_native` any more. This needs dox_core 3.2.12 and dox_annotation 3.2.2.
- Changed: on a server with no HTTP/2 (for example the `dart:io` server), a gRPC request gets `505` with a short text. Before, it got a gRPC `INTERNAL` error.

## 0.0.3

- Faster: one timer per idle timeout checks all calls of the isolate. Before, each call had its own timer. The create and the cancel of a timer cost more than a small call. The idle rule does not change: a quiet call ends after one to two times `GrpcOptions.idleTimeout`.
- Faster: the head of a call (`content-type`, `grpc-accept-encoding`) and the `grpc-status: 0` trailer are encoded one time, with `HeaderLines` of `dox_http_native`. A call does not copy the default response headers any more. This needs `dox_http_native` 3.2.9 or later.
- Faster: when the native server gives a unary request with its whole body, the call reads the message immediately. It makes no body subscription.
- On a local test with 2 server cores (h2load, 1,024 connections), these changes take a unary call from approximately 148,000 to 228,000 calls a second. tonic did approximately 226,000 and grpc-go approximately 201,000 on the same test.
- Changed: a handler can not set the `grpc-accept-encoding` and `grpc-encoding` headers. The call sets them.
- Faster unary calls. A method with one request message now calls its handler directly. It makes no request stream, no answer stream and no subscription. On a local test with 2 server cores (h2load, 1,024 connections), a unary call goes from approximately 75,000 to 170,000 calls a second. The answers, the status codes and the order of the events do not change.
- Faster: a call makes `clientMetadata`, `headers` and `trailers` only when you read them. A call that ends with `OK` and has no trailers of its own makes no status map. Each call has a maximum of one idle timer, and a message does not start a new timer.
- Changed: a call with no message in or out now ends after one to two times `GrpcOptions.idleTimeout`. Before, it ended after exactly this time. The default stays 5 minutes.

## 0.0.2

- The router file that `dox grpc:install` writes no longer says to keep `Route.middleware` out. A service can go inside `Route.middleware`, after the health service.

## 0.0.1

- `GrpcOptions.idleTimeout` is now 5 minutes by default (it was off). A call with no message in or out for 5 minutes ends with `DEADLINE_EXCEEDED`, so a quiet client can not hold a call forever. A quiet `Watch` or other long stream is closed and the client must reconnect. Pass `idleTimeout: null` for no limit.
- Adds `dox grpc:install` (and `dox add grpc`). It adds the packages, a sample `protos/greeter.proto`, `lib/routes/grpc.dart` with the health service, and `APP_HTTP2` in `.env`, then prints the next steps. It never overwrites a file.
- Faster server streaming: a handler is paused only before its first message and when the native window is full. Before, it was paused after every message, so each message cost its own socket write. Now messages made together go out in one write. This needs the matching `dox_http_native` change (`NativeResponse.hasRoom`).
- A cancelled call ends its answer only after its handler really ended. The native server counts a call until its answer ends, so a client that cancels calls fast can not pile up handler work and memory (Rapid Reset). A unary or client streaming handler is waited for. A streaming handler is cancelled, and its end is waited for (an `async*` method ends when its body exits). A call past its deadline (or its idle timeout) sends `DEADLINE_EXCEEDED` once its handler ended, or after 30 seconds if the handler still runs. A cancelled call whose handler never ends stops counting after 30 seconds (in `dox_http_native`).
- Tested with real gRPC tools in CI: the grpc-go interop suite (straight, behind nginx and behind Caddy) and `grpcurl`. Adds the `dox-grpc-guide` skill.
- First version. Serve `protoc`-generated gRPC services on the Dox HTTP/2 server with `Grpc.register(service)`. Unary, server streaming, client streaming and bidi calls, Dox middleware before each call, deadlines (`grpc-timeout`), cancel, metadata, `GrpcStatus` and `GrpcException` (a `GrpcError` from `package:grpc` works too), status details, gzip, message size limits (4 MiB by default), and the `grpc.health.v1` health service. A health change in one isolate goes to all isolates. A call to an unknown service gets `UNIMPLEMENTED`. A middleware error (eg. 401) goes to the client as a gRPC status. The gRPC routes skip `RequestTimeout`. `Grpc.register` throws a clear error when a prefix or group changes the route path. `GrpcOptions.idleTimeout` ends a call with no message in or out. A request error reaches the method as an error in its request stream, and a unary method runs only with one whole message. A bad `grpc-timeout` or compressed flag is `INTERNAL`.
