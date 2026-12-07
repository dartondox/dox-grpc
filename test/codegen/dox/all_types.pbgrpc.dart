// Made by dox_grpc from all_types.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:async' as $async;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'all_types.pb.dart';

export 'all_types.pb.dart';

import 'dart:core' as $core;

/// service dox.codegen.Calls
abstract class CallsServiceBase extends $pb.Service {
  CallsServiceBase() {
    $addMethod(
      $pb.DoxUnaryMethod<Scalars, Scalars>(
        'Unary',
        unary,
        Scalars.$decode,
        Scalars.$encode,
      ),
    );
    $addMethod(
      $pb.ServiceMethod<Scalars, Outer>(
        'ServerStream',
        serverStream_Pre,
        false,
        true,
        Scalars.$decode,
        Outer.$encode,
      ),
    );
    $addMethod(
      $pb.ServiceMethod<Scalars, Empty>(
        'ClientStream',
        clientStream,
        true,
        false,
        Scalars.$decode,
        Empty.$encode,
      ),
    );
    $addMethod(
      $pb.ServiceMethod<Outer, Outer>(
        'Bidi',
        bidi,
        true,
        true,
        Outer.$decode,
        Outer.$encode,
      ),
    );
  }

  @$core.override
  $core.String get $name => 'dox.codegen.Calls';

  /// rpc Unary. Give the answer, or a Future of it.
  $async.FutureOr<Scalars> unary($pb.ServiceCall call, Scalars request);

  $async.Stream<Outer> serverStream_Pre(
    $pb.ServiceCall call,
    $async.Future<Scalars> request,
  ) async* {
    yield* serverStream(call, await request);
  }

  /// rpc ServerStream
  $async.Stream<Outer> serverStream($pb.ServiceCall call, Scalars request);

  /// rpc ClientStream
  $async.Future<Empty> clientStream(
    $pb.ServiceCall call,
    $async.Stream<Scalars> request,
  );

  /// rpc Bidi
  $async.Stream<Outer> bidi($pb.ServiceCall call, $async.Stream<Outer> request);
}
