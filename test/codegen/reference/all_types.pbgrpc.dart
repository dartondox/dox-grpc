// This is a generated file - do not edit.
//
// Generated from all_types.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'all_types.pb.dart' as $0;

export 'all_types.pb.dart';

@$pb.GrpcServiceName('dox.codegen.Calls')
class CallsClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  CallsClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.Scalars> unary(
    $0.Scalars request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$unary, request, options: options);
  }

  $grpc.ResponseStream<$0.Outer> serverStream(
    $0.Scalars request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$serverStream, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.Empty> clientStream(
    $async.Stream<$0.Scalars> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$clientStream, request, options: options)
        .single;
  }

  $grpc.ResponseStream<$0.Outer> bidi(
    $async.Stream<$0.Outer> request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(_$bidi, request, options: options);
  }

  // method descriptors

  static final _$unary = $grpc.ClientMethod<$0.Scalars, $0.Scalars>(
      '/dox.codegen.Calls/Unary',
      ($0.Scalars value) => value.writeToBuffer(),
      $0.Scalars.fromBuffer);
  static final _$serverStream = $grpc.ClientMethod<$0.Scalars, $0.Outer>(
      '/dox.codegen.Calls/ServerStream',
      ($0.Scalars value) => value.writeToBuffer(),
      $0.Outer.fromBuffer);
  static final _$clientStream = $grpc.ClientMethod<$0.Scalars, $0.Empty>(
      '/dox.codegen.Calls/ClientStream',
      ($0.Scalars value) => value.writeToBuffer(),
      $0.Empty.fromBuffer);
  static final _$bidi = $grpc.ClientMethod<$0.Outer, $0.Outer>(
      '/dox.codegen.Calls/Bidi',
      ($0.Outer value) => value.writeToBuffer(),
      $0.Outer.fromBuffer);
}

@$pb.GrpcServiceName('dox.codegen.Calls')
abstract class CallsServiceBase extends $grpc.Service {
  $core.String get $name => 'dox.codegen.Calls';

  CallsServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.Scalars, $0.Scalars>(
        'Unary',
        unary_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.Scalars.fromBuffer(value),
        ($0.Scalars value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Scalars, $0.Outer>(
        'ServerStream',
        serverStream_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.Scalars.fromBuffer(value),
        ($0.Outer value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Scalars, $0.Empty>(
        'ClientStream',
        clientStream,
        true,
        false,
        ($core.List<$core.int> value) => $0.Scalars.fromBuffer(value),
        ($0.Empty value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Outer, $0.Outer>(
        'Bidi',
        bidi,
        true,
        true,
        ($core.List<$core.int> value) => $0.Outer.fromBuffer(value),
        ($0.Outer value) => value.writeToBuffer()));
  }

  $async.Future<$0.Scalars> unary_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.Scalars> $request) async {
    return unary($call, await $request);
  }

  $async.Future<$0.Scalars> unary($grpc.ServiceCall call, $0.Scalars request);

  $async.Stream<$0.Outer> serverStream_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.Scalars> $request) async* {
    yield* serverStream($call, await $request);
  }

  $async.Stream<$0.Outer> serverStream(
      $grpc.ServiceCall call, $0.Scalars request);

  $async.Future<$0.Empty> clientStream(
      $grpc.ServiceCall call, $async.Stream<$0.Scalars> request);

  $async.Stream<$0.Outer> bidi(
      $grpc.ServiceCall call, $async.Stream<$0.Outer> request);
}
