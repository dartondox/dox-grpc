// Made by dox_grpc from google/protobuf/duration.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'duration.pbenum.dart';

export 'duration.pbenum.dart';

import 'dart:core' as $core;

/// message google.protobuf.Duration
class Duration implements $pb.DoxMessage {
  Duration({$core.int? seconds, $core.int? nanos}) {
    if (seconds != null) this.seconds = seconds;
    if (nanos != null) this.nanos = nanos;
  }

  factory Duration.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Duration $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Duration m) => $pb.Pb.toBytes(m);

  $core.int seconds = 0;

  $core.int nanos = 0;

  /// [duration] as a Duration message, like protoc
  factory Duration.fromDart($core.Duration duration) {
    $core.int micros = duration.inMicroseconds;
    $core.int seconds = micros ~/ 1000000;
    return Duration(
      seconds: seconds,
      nanos: (micros - seconds * 1000000) * 1000,
    );
  }

  /// the Dart Duration, like protoc
  $core.Duration toDart() =>
      $core.Duration(microseconds: seconds * 1000000 + nanos ~/ 1000);

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.seconds != 0) n += 1 + $pb.Pb.varintSize(this.seconds);
    if (this.nanos != 0) n += 1 + $pb.Pb.varintSize(this.nanos);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.seconds != 0) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, this.seconds);
    }
    if (this.nanos != 0) {
      out[at++] = 16;
      at = $pb.Pb.varint(out, at, this.nanos);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Duration $read($pb.PbReader r, [Duration? into]) {
    Duration m = into ?? Duration();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.seconds = r.varint();
        case 16:
          m.nanos = r.int32();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Duration $readFrom($pb.PbReader r, [Duration? into]) {
    $core.int outer = r.enter();
    Duration m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Duration &&
      this.seconds == other.seconds &&
      this.nanos == other.nanos;

  @$core.override
  $core.int get hashCode =>
      $core.Object.hashAll(<$core.Object?>[this.seconds, this.nanos]);

  @$core.override
  $core.String toString() =>
      'Duration(seconds: ${this.seconds}, nanos: ${this.nanos})';
}
