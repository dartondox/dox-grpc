// Made by dox_grpc from clash3.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'clash3.pbenum.dart';

export 'clash3.pbenum.dart';

import 'dart:core' as $core;

/// message dox.codegen.clash3.Clash3
class Clash3 implements $pb.DoxMessage {
  Clash3({
    $core.int? n,
    $core.int? at,
    $core.String? out,
    $core.int? other,
    $core.int? encode,
    $core.List<$core.int>? bytes,
    $core.int? into,
  }) {
    if (n != null) this.n = n;
    if (at != null) this.at = at;
    if (out != null) this.out = out;
    if (other != null) this.other = other;
    if (encode != null) this.encode = encode;
    if (bytes != null) this.bytes = bytes;
    if (into != null) this.into = into;
  }

  factory Clash3.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Clash3 $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Clash3 m) => $pb.Pb.toBytes(m);

  $core.int n = 0;

  $core.int at = 0;

  $core.String out = '';

  $core.int other = 0;

  $core.int encode = 0;

  $core.List<$core.int> bytes = const <$core.int>[];

  $core.int into = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.n != 0) n += 1 + $pb.Pb.varintSize(this.n);
    if (this.at != 0) n += 1 + $pb.Pb.varintSize(this.at);
    if (this.out.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(this.out));
    if (this.other != 0) n += 1 + $pb.Pb.varintSize(this.other);
    if (this.encode != 0) n += 1 + $pb.Pb.varintSize(this.encode);
    if (this.bytes.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize(this.bytes.length);
    if (this.into != 0) n += 1 + $pb.Pb.varintSize(this.into);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.n != 0) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, this.n);
    }
    if (this.at != 0) {
      out[at++] = 16;
      at = $pb.Pb.varint(out, at, this.at);
    }
    if (this.out.isNotEmpty) {
      out[at++] = 26;
      at = $pb.Pb.string(out, at, this.out, $pb.Pb.utf8Size(this.out));
    }
    if (this.other != 0) {
      out[at++] = 32;
      at = $pb.Pb.varint(out, at, this.other);
    }
    if (this.encode != 0) {
      out[at++] = 40;
      at = $pb.Pb.varint(out, at, this.encode);
    }
    if (this.bytes.isNotEmpty) {
      out[at++] = 50;
      at = $pb.Pb.bytes(out, at, this.bytes);
    }
    if (this.into != 0) {
      out[at++] = 56;
      at = $pb.Pb.varint(out, at, this.into);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Clash3 $read($pb.PbReader r, [Clash3? into]) {
    Clash3 m = into ?? Clash3();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.n = r.int32();
        case 16:
          m.at = r.int32();
        case 26:
          m.out = r.string();
        case 32:
          m.other = r.int32();
        case 40:
          m.encode = r.int32();
        case 50:
          m.bytes = r.bytes();
        case 56:
          m.into = r.int32();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Clash3 $readFrom($pb.PbReader r, [Clash3? into]) {
    $core.int outer = r.enter();
    Clash3 m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Clash3 &&
      this.n == other.n &&
      this.at == other.at &&
      this.out == other.out &&
      this.other == other.other &&
      this.encode == other.encode &&
      $pb.Pb.listEquals(this.bytes, other.bytes) &&
      this.into == other.into;

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    this.n,
    this.at,
    this.out,
    this.other,
    this.encode,
    $pb.Pb.listHash(this.bytes),
    this.into,
  ]);

  @$core.override
  $core.String toString() =>
      'Clash3(n: ${this.n}, at: ${this.at}, out: ${this.out}, other: ${this.other}, encode: ${this.encode}, bytes: ${this.bytes}, into: ${this.into})';
}
