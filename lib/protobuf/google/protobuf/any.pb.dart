// Made by dox_grpc from google/protobuf/any.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'any.pbenum.dart';

export 'any.pbenum.dart';

import 'dart:core' as $core;

/// message google.protobuf.Any
class Any implements $pb.DoxMessage {
  Any({$core.String? typeUrl, $core.List<$core.int>? value}) {
    if (typeUrl != null) this.typeUrl = typeUrl;
    if (value != null) this.value = value;
  }

  factory Any.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Any $decode($core.List<$core.int> bytes) => $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Any m) => $pb.Pb.toBytes(m);

  $core.String typeUrl = '';

  $core.List<$core.int> value = const <$core.int>[];

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.typeUrl.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(this.typeUrl));
    if (this.value.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize(this.value.length);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.typeUrl.isNotEmpty) {
      out[at++] = 10;
      at = $pb.Pb.string(out, at, this.typeUrl, $pb.Pb.utf8Size(this.typeUrl));
    }
    if (this.value.isNotEmpty) {
      out[at++] = 18;
      at = $pb.Pb.bytes(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Any $read($pb.PbReader r, [Any? into]) {
    Any m = into ?? Any();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m.typeUrl = r.string();
        case 18:
          m.value = r.bytes();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Any $readFrom($pb.PbReader r, [Any? into]) {
    $core.int outer = r.enter();
    Any m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Any &&
      this.typeUrl == other.typeUrl &&
      $pb.Pb.listEquals(this.value, other.value);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    this.typeUrl,
    $pb.Pb.listHash(this.value),
  ]);

  @$core.override
  $core.String toString() =>
      'Any(typeUrl: ${this.typeUrl}, value: ${this.value})';
}
