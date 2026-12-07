// Made by dox_grpc from google/protobuf/wrappers.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'wrappers.pbenum.dart';

export 'wrappers.pbenum.dart';

import 'dart:core' as $core;

/// message google.protobuf.DoubleValue
class DoubleValue implements $pb.DoxMessage {
  DoubleValue({$core.double? value}) {
    if (value != null) this.value = value;
  }

  factory DoubleValue.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static DoubleValue $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(DoubleValue m) => $pb.Pb.toBytes(m);

  $core.double value = 0.0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if ((this.value != 0 || this.value.isNegative)) n += 1 + 8;
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if ((this.value != 0 || this.value.isNegative)) {
      out[at++] = 9;
      at = $pb.Pb.double_(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static DoubleValue $read($pb.PbReader r, [DoubleValue? into]) {
    DoubleValue m = into ?? DoubleValue();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 9:
          m.value = r.double_();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static DoubleValue $readFrom($pb.PbReader r, [DoubleValue? into]) {
    $core.int outer = r.enter();
    DoubleValue m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is DoubleValue && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'DoubleValue(value: ${this.value})';
}

/// message google.protobuf.FloatValue
class FloatValue implements $pb.DoxMessage {
  FloatValue({$core.double? value}) {
    if (value != null) this.value = value;
  }

  factory FloatValue.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static FloatValue $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(FloatValue m) => $pb.Pb.toBytes(m);

  $core.double value = 0.0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if ((this.value != 0 || this.value.isNegative)) n += 1 + 4;
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if ((this.value != 0 || this.value.isNegative)) {
      out[at++] = 13;
      at = $pb.Pb.float(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static FloatValue $read($pb.PbReader r, [FloatValue? into]) {
    FloatValue m = into ?? FloatValue();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 13:
          m.value = r.float();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static FloatValue $readFrom($pb.PbReader r, [FloatValue? into]) {
    $core.int outer = r.enter();
    FloatValue m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is FloatValue && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'FloatValue(value: ${this.value})';
}

/// message google.protobuf.Int64Value
class Int64Value implements $pb.DoxMessage {
  Int64Value({$core.int? value}) {
    if (value != null) this.value = value;
  }

  factory Int64Value.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Int64Value $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Int64Value m) => $pb.Pb.toBytes(m);

  $core.int value = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value != 0) n += 1 + $pb.Pb.varintSize(this.value);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value != 0) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Int64Value $read($pb.PbReader r, [Int64Value? into]) {
    Int64Value m = into ?? Int64Value();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.value = r.varint();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Int64Value $readFrom($pb.PbReader r, [Int64Value? into]) {
    $core.int outer = r.enter();
    Int64Value m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Int64Value && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'Int64Value(value: ${this.value})';
}

/// message google.protobuf.UInt64Value
class UInt64Value implements $pb.DoxMessage {
  UInt64Value({$core.int? value}) {
    if (value != null) this.value = value;
  }

  factory UInt64Value.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static UInt64Value $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(UInt64Value m) => $pb.Pb.toBytes(m);

  $core.int value = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value != 0) n += 1 + $pb.Pb.varintSize(this.value);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value != 0) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static UInt64Value $read($pb.PbReader r, [UInt64Value? into]) {
    UInt64Value m = into ?? UInt64Value();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.value = r.varint();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static UInt64Value $readFrom($pb.PbReader r, [UInt64Value? into]) {
    $core.int outer = r.enter();
    UInt64Value m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is UInt64Value && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'UInt64Value(value: ${this.value})';
}

/// message google.protobuf.Int32Value
class Int32Value implements $pb.DoxMessage {
  Int32Value({$core.int? value}) {
    if (value != null) this.value = value;
  }

  factory Int32Value.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Int32Value $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Int32Value m) => $pb.Pb.toBytes(m);

  $core.int value = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value != 0) n += 1 + $pb.Pb.varintSize(this.value);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value != 0) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Int32Value $read($pb.PbReader r, [Int32Value? into]) {
    Int32Value m = into ?? Int32Value();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.value = r.int32();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Int32Value $readFrom($pb.PbReader r, [Int32Value? into]) {
    $core.int outer = r.enter();
    Int32Value m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Int32Value && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'Int32Value(value: ${this.value})';
}

/// message google.protobuf.UInt32Value
class UInt32Value implements $pb.DoxMessage {
  UInt32Value({$core.int? value}) {
    if (value != null) this.value = value;
  }

  factory UInt32Value.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static UInt32Value $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(UInt32Value m) => $pb.Pb.toBytes(m);

  $core.int value = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value != 0) n += 1 + $pb.Pb.varintSize(this.value);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value != 0) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static UInt32Value $read($pb.PbReader r, [UInt32Value? into]) {
    UInt32Value m = into ?? UInt32Value();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.value = r.uint32();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static UInt32Value $readFrom($pb.PbReader r, [UInt32Value? into]) {
    $core.int outer = r.enter();
    UInt32Value m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is UInt32Value && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'UInt32Value(value: ${this.value})';
}

/// message google.protobuf.BoolValue
class BoolValue implements $pb.DoxMessage {
  BoolValue({$core.bool? value}) {
    if (value != null) this.value = value;
  }

  factory BoolValue.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static BoolValue $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(BoolValue m) => $pb.Pb.toBytes(m);

  $core.bool value = false;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value) n += 1 + 1;
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value) {
      out[at++] = 8;
      out[at++] = this.value ? 1 : 0;
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static BoolValue $read($pb.PbReader r, [BoolValue? into]) {
    BoolValue m = into ?? BoolValue();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.value = r.boolean();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static BoolValue $readFrom($pb.PbReader r, [BoolValue? into]) {
    $core.int outer = r.enter();
    BoolValue m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is BoolValue && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'BoolValue(value: ${this.value})';
}

/// message google.protobuf.StringValue
class StringValue implements $pb.DoxMessage {
  StringValue({$core.String? value}) {
    if (value != null) this.value = value;
  }

  factory StringValue.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static StringValue $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(StringValue m) => $pb.Pb.toBytes(m);

  $core.String value = '';

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(this.value));
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value.isNotEmpty) {
      out[at++] = 10;
      at = $pb.Pb.string(out, at, this.value, $pb.Pb.utf8Size(this.value));
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static StringValue $read($pb.PbReader r, [StringValue? into]) {
    StringValue m = into ?? StringValue();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m.value = r.string();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static StringValue $readFrom($pb.PbReader r, [StringValue? into]) {
    $core.int outer = r.enter();
    StringValue m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is StringValue && this.value == other.value;

  @$core.override
  $core.int get hashCode => this.value.hashCode;

  @$core.override
  $core.String toString() => 'StringValue(value: ${this.value})';
}

/// message google.protobuf.BytesValue
class BytesValue implements $pb.DoxMessage {
  BytesValue({$core.List<$core.int>? value}) {
    if (value != null) this.value = value;
  }

  factory BytesValue.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static BytesValue $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(BytesValue m) => $pb.Pb.toBytes(m);

  $core.List<$core.int> value = const <$core.int>[];

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.value.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize(this.value.length);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.value.isNotEmpty) {
      out[at++] = 10;
      at = $pb.Pb.bytes(out, at, this.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static BytesValue $read($pb.PbReader r, [BytesValue? into]) {
    BytesValue m = into ?? BytesValue();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m.value = r.bytes();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static BytesValue $readFrom($pb.PbReader r, [BytesValue? into]) {
    $core.int outer = r.enter();
    BytesValue m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is BytesValue && $pb.Pb.listEquals(this.value, other.value);

  @$core.override
  $core.int get hashCode => $pb.Pb.listHash(this.value).hashCode;

  @$core.override
  $core.String toString() => 'BytesValue(value: ${this.value})';
}
