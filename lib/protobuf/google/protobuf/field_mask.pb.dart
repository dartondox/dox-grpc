// Made by dox_grpc from google/protobuf/field_mask.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'field_mask.pbenum.dart';

export 'field_mask.pbenum.dart';

import 'dart:core' as $core;

/// message google.protobuf.FieldMask
class FieldMask implements $pb.DoxMessage {
  FieldMask({$core.Iterable<$core.String>? paths}) {
    if (paths != null) this.paths.addAll(paths);
  }

  factory FieldMask.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static FieldMask $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(FieldMask m) => $pb.Pb.toBytes(m);

  $core.List<$core.String>? _paths;
  $core.List<$core.String> get paths => _paths ??= <$core.String>[];

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    $core.List<$core.String>? lpaths = _paths;
    if (lpaths != null) {
      for ($core.String v in lpaths) {
        n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(v));
      }
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    $core.List<$core.String>? lpaths = _paths;
    if (lpaths != null) {
      for ($core.String v in lpaths) {
        out[at++] = 10;
        at = $pb.Pb.string(out, at, v, $pb.Pb.utf8Size(v));
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static FieldMask $read($pb.PbReader r, [FieldMask? into]) {
    FieldMask m = into ?? FieldMask();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          (m._paths ??= <$core.String>[]).add(r.string());
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static FieldMask $readFrom($pb.PbReader r, [FieldMask? into]) {
    $core.int outer = r.enter();
    FieldMask m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is FieldMask && $pb.Pb.listEquals(_paths, other._paths);

  @$core.override
  $core.int get hashCode => $pb.Pb.listHash(_paths).hashCode;

  @$core.override
  $core.String toString() => 'FieldMask(paths: ${_paths})';
}
