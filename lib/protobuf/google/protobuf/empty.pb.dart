// Made by dox_grpc from google/protobuf/empty.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'empty.pbenum.dart';

export 'empty.pbenum.dart';

import 'dart:core' as $core;

/// message google.protobuf.Empty
class Empty implements $pb.DoxMessage {
  Empty();

  factory Empty.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Empty $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Empty m) => $pb.Pb.toBytes(m);

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Empty $read($pb.PbReader r, [Empty? into]) {
    Empty m = into ?? Empty();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Empty $readFrom($pb.PbReader r, [Empty? into]) {
    $core.int outer = r.enter();
    Empty m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) => other is Empty;

  @$core.override
  $core.int get hashCode => 0;

  @$core.override
  $core.String toString() => 'Empty()';
}
