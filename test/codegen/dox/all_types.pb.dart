// Made by dox_grpc from all_types.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'all_types.pbenum.dart';
import 'other.pb.dart';

export 'all_types.pbenum.dart';

import 'dart:core' as $core;

/// message dox.codegen.Scalars
class Scalars implements $pb.DoxMessage {
  Scalars({
    $core.double? fDouble,
    $core.double? fFloat,
    $core.int? fInt32,
    $core.int? fInt64,
    $core.int? fUint32,
    $core.int? fUint64,
    $core.int? fSint32,
    $core.int? fSint64,
    $core.int? fFixed32,
    $core.int? fFixed64,
    $core.int? fSfixed32,
    $core.int? fSfixed64,
    $core.bool? fBool,
    $core.String? fString,
    $core.List<$core.int>? fBytes,
    Color? fEnum,
    $core.int? bigNumberField,
  }) {
    if (fDouble != null) this.fDouble = fDouble;
    if (fFloat != null) this.fFloat = fFloat;
    if (fInt32 != null) this.fInt32 = fInt32;
    if (fInt64 != null) this.fInt64 = fInt64;
    if (fUint32 != null) this.fUint32 = fUint32;
    if (fUint64 != null) this.fUint64 = fUint64;
    if (fSint32 != null) this.fSint32 = fSint32;
    if (fSint64 != null) this.fSint64 = fSint64;
    if (fFixed32 != null) this.fFixed32 = fFixed32;
    if (fFixed64 != null) this.fFixed64 = fFixed64;
    if (fSfixed32 != null) this.fSfixed32 = fSfixed32;
    if (fSfixed64 != null) this.fSfixed64 = fSfixed64;
    if (fBool != null) this.fBool = fBool;
    if (fString != null) this.fString = fString;
    if (fBytes != null) this.fBytes = fBytes;
    if (fEnum != null) this.fEnum = fEnum;
    if (bigNumberField != null) this.bigNumberField = bigNumberField;
  }

  factory Scalars.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Scalars $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Scalars m) => $pb.Pb.toBytes(m);

  $core.double fDouble = 0.0;

  $core.double fFloat = 0.0;

  $core.int fInt32 = 0;

  $core.int fInt64 = 0;

  $core.int fUint32 = 0;

  $core.int fUint64 = 0;

  $core.int fSint32 = 0;

  $core.int fSint64 = 0;

  $core.int fFixed32 = 0;

  $core.int fFixed64 = 0;

  $core.int fSfixed32 = 0;

  $core.int fSfixed64 = 0;

  $core.bool fBool = false;

  $core.String fString = '';

  $core.List<$core.int> fBytes = const <$core.int>[];

  Color fEnum = Color(0);

  $core.int bigNumberField = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if ((this.fDouble != 0 || this.fDouble.isNegative)) n += 1 + 8;
    if ((this.fFloat != 0 || this.fFloat.isNegative)) n += 1 + 4;
    if (this.fInt32 != 0) n += 1 + $pb.Pb.varintSize(this.fInt32);
    if (this.fInt64 != 0) n += 1 + $pb.Pb.varintSize(this.fInt64);
    if (this.fUint32 != 0) n += 1 + $pb.Pb.varintSize(this.fUint32);
    if (this.fUint64 != 0) n += 1 + $pb.Pb.varintSize(this.fUint64);
    if (this.fSint32 != 0)
      n += 1 + $pb.Pb.varintSize($pb.Pb.zigzag(this.fSint32));
    if (this.fSint64 != 0)
      n += 1 + $pb.Pb.varintSize($pb.Pb.zigzag(this.fSint64));
    if (this.fFixed32 != 0) n += 1 + 4;
    if (this.fFixed64 != 0) n += 1 + 8;
    if (this.fSfixed32 != 0) n += 1 + 4;
    if (this.fSfixed64 != 0) n += 1 + 8;
    if (this.fBool) n += 1 + 1;
    if (this.fString.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(this.fString));
    if (this.fBytes.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize(this.fBytes.length);
    if (this.fEnum.value != 0) n += 2 + $pb.Pb.varintSize(this.fEnum.value);
    if (this.bigNumberField != 0)
      n += 5 + $pb.Pb.varintSize(this.bigNumberField);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if ((this.fDouble != 0 || this.fDouble.isNegative)) {
      out[at++] = 9;
      at = $pb.Pb.double_(out, at, this.fDouble);
    }
    if ((this.fFloat != 0 || this.fFloat.isNegative)) {
      out[at++] = 21;
      at = $pb.Pb.float(out, at, this.fFloat);
    }
    if (this.fInt32 != 0) {
      out[at++] = 24;
      at = $pb.Pb.varint(out, at, this.fInt32);
    }
    if (this.fInt64 != 0) {
      out[at++] = 32;
      at = $pb.Pb.varint(out, at, this.fInt64);
    }
    if (this.fUint32 != 0) {
      out[at++] = 40;
      at = $pb.Pb.varint(out, at, this.fUint32);
    }
    if (this.fUint64 != 0) {
      out[at++] = 48;
      at = $pb.Pb.varint(out, at, this.fUint64);
    }
    if (this.fSint32 != 0) {
      out[at++] = 56;
      at = $pb.Pb.varint(out, at, $pb.Pb.zigzag(this.fSint32));
    }
    if (this.fSint64 != 0) {
      out[at++] = 64;
      at = $pb.Pb.varint(out, at, $pb.Pb.zigzag(this.fSint64));
    }
    if (this.fFixed32 != 0) {
      out[at++] = 77;
      at = $pb.Pb.fixed32(out, at, this.fFixed32);
    }
    if (this.fFixed64 != 0) {
      out[at++] = 81;
      at = $pb.Pb.fixed64(out, at, this.fFixed64);
    }
    if (this.fSfixed32 != 0) {
      out[at++] = 93;
      at = $pb.Pb.fixed32(out, at, this.fSfixed32);
    }
    if (this.fSfixed64 != 0) {
      out[at++] = 97;
      at = $pb.Pb.fixed64(out, at, this.fSfixed64);
    }
    if (this.fBool) {
      out[at++] = 104;
      out[at++] = this.fBool ? 1 : 0;
    }
    if (this.fString.isNotEmpty) {
      out[at++] = 114;
      at = $pb.Pb.string(out, at, this.fString, $pb.Pb.utf8Size(this.fString));
    }
    if (this.fBytes.isNotEmpty) {
      out[at++] = 122;
      at = $pb.Pb.bytes(out, at, this.fBytes);
    }
    if (this.fEnum.value != 0) {
      at = $pb.Pb.varint(out, at, 128);
      at = $pb.Pb.varint(out, at, this.fEnum.value);
    }
    if (this.bigNumberField != 0) {
      at = $pb.Pb.varint(out, at, 4294967288);
      at = $pb.Pb.varint(out, at, this.bigNumberField);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Scalars $read($pb.PbReader r, [Scalars? into]) {
    Scalars m = into ?? Scalars();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 9:
          m.fDouble = r.double_();
        case 21:
          m.fFloat = r.float();
        case 24:
          m.fInt32 = r.int32();
        case 32:
          m.fInt64 = r.varint();
        case 40:
          m.fUint32 = r.uint32();
        case 48:
          m.fUint64 = r.varint();
        case 56:
          m.fSint32 = r.sint32();
        case 64:
          m.fSint64 = r.sint64();
        case 77:
          m.fFixed32 = r.fixed32();
        case 81:
          m.fFixed64 = r.fixed64();
        case 93:
          m.fSfixed32 = r.sfixed32();
        case 97:
          m.fSfixed64 = r.fixed64();
        case 104:
          m.fBool = r.boolean();
        case 114:
          m.fString = r.string();
        case 122:
          m.fBytes = r.bytes();
        case 128:
          m.fEnum = Color(r.int32());
        case 4294967288:
          m.bigNumberField = r.int32();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Scalars $readFrom($pb.PbReader r, [Scalars? into]) {
    $core.int outer = r.enter();
    Scalars m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Scalars &&
      this.fDouble == other.fDouble &&
      this.fFloat == other.fFloat &&
      this.fInt32 == other.fInt32 &&
      this.fInt64 == other.fInt64 &&
      this.fUint32 == other.fUint32 &&
      this.fUint64 == other.fUint64 &&
      this.fSint32 == other.fSint32 &&
      this.fSint64 == other.fSint64 &&
      this.fFixed32 == other.fFixed32 &&
      this.fFixed64 == other.fFixed64 &&
      this.fSfixed32 == other.fSfixed32 &&
      this.fSfixed64 == other.fSfixed64 &&
      this.fBool == other.fBool &&
      this.fString == other.fString &&
      $pb.Pb.listEquals(this.fBytes, other.fBytes) &&
      this.fEnum == other.fEnum &&
      this.bigNumberField == other.bigNumberField;

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    this.fDouble,
    this.fFloat,
    this.fInt32,
    this.fInt64,
    this.fUint32,
    this.fUint64,
    this.fSint32,
    this.fSint64,
    this.fFixed32,
    this.fFixed64,
    this.fSfixed32,
    this.fSfixed64,
    this.fBool,
    this.fString,
    $pb.Pb.listHash(this.fBytes),
    this.fEnum,
    this.bigNumberField,
  ]);

  @$core.override
  $core.String toString() =>
      'Scalars(fDouble: ${this.fDouble}, fFloat: ${this.fFloat}, fInt32: ${this.fInt32}, fInt64: ${this.fInt64}, fUint32: ${this.fUint32}, fUint64: ${this.fUint64}, fSint32: ${this.fSint32}, fSint64: ${this.fSint64}, fFixed32: ${this.fFixed32}, fFixed64: ${this.fFixed64}, fSfixed32: ${this.fSfixed32}, fSfixed64: ${this.fSfixed64}, fBool: ${this.fBool}, fString: ${this.fString}, fBytes: ${this.fBytes}, fEnum: ${this.fEnum}, bigNumberField: ${this.bigNumberField})';
}

/// message dox.codegen.Optionals
class Optionals implements $pb.DoxMessage {
  Optionals({
    $core.int? oInt32,
    $core.String? oString,
    $core.bool? oBool,
    Color? oEnum,
    $core.List<$core.int>? oBytes,
  }) {
    if (oInt32 != null) this.oInt32 = oInt32;
    if (oString != null) this.oString = oString;
    if (oBool != null) this.oBool = oBool;
    if (oEnum != null) this.oEnum = oEnum;
    if (oBytes != null) this.oBytes = oBytes;
  }

  factory Optionals.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Optionals $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Optionals m) => $pb.Pb.toBytes(m);

  $core.int? _oInt32;
  $core.int get oInt32 => _oInt32 ?? 0;
  set oInt32($core.int value) => _oInt32 = value;
  $core.bool hasOInt32() => _oInt32 != null;
  void clearOInt32() => _oInt32 = null;

  $core.String? _oString;
  $core.String get oString => _oString ?? '';
  set oString($core.String value) => _oString = value;
  $core.bool hasOString() => _oString != null;
  void clearOString() => _oString = null;

  $core.bool? _oBool;
  $core.bool get oBool => _oBool ?? false;
  set oBool($core.bool value) => _oBool = value;
  $core.bool hasOBool() => _oBool != null;
  void clearOBool() => _oBool = null;

  Color? _oEnum;
  Color get oEnum => _oEnum ?? Color(0);
  set oEnum(Color value) => _oEnum = value;
  $core.bool hasOEnum() => _oEnum != null;
  void clearOEnum() => _oEnum = null;

  $core.List<$core.int>? _oBytes;
  $core.List<$core.int> get oBytes => _oBytes ?? const <$core.int>[];
  set oBytes($core.List<$core.int> value) => _oBytes = value;
  $core.bool hasOBytes() => _oBytes != null;
  void clearOBytes() => _oBytes = null;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_oInt32 != null) n += 1 + $pb.Pb.varintSize(_oInt32!);
    if (_oString != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_oString!));
    if (_oBool != null) n += 1 + 1;
    if (_oEnum != null) n += 1 + $pb.Pb.varintSize(_oEnum!.value);
    if (_oBytes != null) n += 1 + $pb.Pb.lengthDelimitedSize(_oBytes!.length);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_oInt32 != null) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, _oInt32!);
    }
    if (_oString != null) {
      out[at++] = 18;
      at = $pb.Pb.string(out, at, _oString!, $pb.Pb.utf8Size(_oString!));
    }
    if (_oBool != null) {
      out[at++] = 24;
      out[at++] = _oBool! ? 1 : 0;
    }
    if (_oEnum != null) {
      out[at++] = 32;
      at = $pb.Pb.varint(out, at, _oEnum!.value);
    }
    if (_oBytes != null) {
      out[at++] = 42;
      at = $pb.Pb.bytes(out, at, _oBytes!);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Optionals $read($pb.PbReader r, [Optionals? into]) {
    Optionals m = into ?? Optionals();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m._oInt32 = r.int32();
        case 18:
          m._oString = r.string();
        case 24:
          m._oBool = r.boolean();
        case 32:
          m._oEnum = Color(r.int32());
        case 42:
          m._oBytes = r.bytes();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Optionals $readFrom($pb.PbReader r, [Optionals? into]) {
    $core.int outer = r.enter();
    Optionals m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Optionals &&
      _oInt32 == other._oInt32 &&
      _oString == other._oString &&
      _oBool == other._oBool &&
      _oEnum == other._oEnum &&
      $pb.Pb.listEquals(_oBytes, other._oBytes);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _oInt32,
    _oString,
    _oBool,
    _oEnum,
    $pb.Pb.listHash(_oBytes),
  ]);

  @$core.override
  $core.String toString() =>
      'Optionals(oInt32: ${_oInt32}, oString: ${_oString}, oBool: ${_oBool}, oEnum: ${_oEnum}, oBytes: ${_oBytes})';
}

/// message dox.codegen.Repeats
class Repeats implements $pb.DoxMessage {
  Repeats({
    $core.Iterable<$core.int>? rInt32,
    $core.Iterable<$core.int>? rSint64,
    $core.Iterable<$core.double>? rDouble,
    $core.Iterable<$core.int>? rFixed32,
    $core.Iterable<$core.bool>? rBool,
    $core.Iterable<Color>? rEnum,
    $core.Iterable<$core.String>? rString,
    $core.Iterable<$core.List<$core.int>>? rBytes,
    $core.Iterable<Scalars>? rMessage,
    $core.Iterable<$core.int>? rUnpacked,
  }) {
    if (rInt32 != null) this.rInt32.addAll(rInt32);
    if (rSint64 != null) this.rSint64.addAll(rSint64);
    if (rDouble != null) this.rDouble.addAll(rDouble);
    if (rFixed32 != null) this.rFixed32.addAll(rFixed32);
    if (rBool != null) this.rBool.addAll(rBool);
    if (rEnum != null) this.rEnum.addAll(rEnum);
    if (rString != null) this.rString.addAll(rString);
    if (rBytes != null) this.rBytes.addAll(rBytes);
    if (rMessage != null) this.rMessage.addAll(rMessage);
    if (rUnpacked != null) this.rUnpacked.addAll(rUnpacked);
  }

  factory Repeats.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Repeats $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Repeats m) => $pb.Pb.toBytes(m);

  $core.List<$core.int>? _rInt32;
  $core.List<$core.int> get rInt32 => _rInt32 ??= <$core.int>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _rInt32Packed = 0;

  $core.List<$core.int>? _rSint64;
  $core.List<$core.int> get rSint64 => _rSint64 ??= <$core.int>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _rSint64Packed = 0;

  $core.List<$core.double>? _rDouble;
  $core.List<$core.double> get rDouble => _rDouble ??= <$core.double>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _rDoublePacked = 0;

  $core.List<$core.int>? _rFixed32;
  $core.List<$core.int> get rFixed32 => _rFixed32 ??= <$core.int>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _rFixed32Packed = 0;

  $core.List<$core.bool>? _rBool;
  $core.List<$core.bool> get rBool => _rBool ??= <$core.bool>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _rBoolPacked = 0;

  $core.List<Color>? _rEnum;
  $core.List<Color> get rEnum => _rEnum ??= <Color>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _rEnumPacked = 0;

  $core.List<$core.String>? _rString;
  $core.List<$core.String> get rString => _rString ??= <$core.String>[];

  $core.List<$core.List<$core.int>>? _rBytes;
  $core.List<$core.List<$core.int>> get rBytes =>
      _rBytes ??= <$core.List<$core.int>>[];

  $core.List<Scalars>? _rMessage;
  $core.List<Scalars> get rMessage => _rMessage ??= <Scalars>[];

  $core.List<$core.int>? _rUnpacked;
  $core.List<$core.int> get rUnpacked => _rUnpacked ??= <$core.int>[];

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    $core.List<$core.int>? lrInt32 = _rInt32;
    if (lrInt32 != null && lrInt32.isNotEmpty) {
      $core.int d = 0;
      for ($core.int v in lrInt32) {
        d += $pb.Pb.varintSize(v);
      }
      _rInt32Packed = d;
      n += 1 + $pb.Pb.lengthDelimitedSize(_rInt32Packed);
    }
    $core.List<$core.int>? lrSint64 = _rSint64;
    if (lrSint64 != null && lrSint64.isNotEmpty) {
      $core.int d = 0;
      for ($core.int v in lrSint64) {
        d += $pb.Pb.varintSize($pb.Pb.zigzag(v));
      }
      _rSint64Packed = d;
      n += 1 + $pb.Pb.lengthDelimitedSize(_rSint64Packed);
    }
    $core.List<$core.double>? lrDouble = _rDouble;
    if (lrDouble != null && lrDouble.isNotEmpty) {
      _rDoublePacked = lrDouble.length * 8;
      n += 1 + $pb.Pb.lengthDelimitedSize(_rDoublePacked);
    }
    $core.List<$core.int>? lrFixed32 = _rFixed32;
    if (lrFixed32 != null && lrFixed32.isNotEmpty) {
      _rFixed32Packed = lrFixed32.length * 4;
      n += 1 + $pb.Pb.lengthDelimitedSize(_rFixed32Packed);
    }
    $core.List<$core.bool>? lrBool = _rBool;
    if (lrBool != null && lrBool.isNotEmpty) {
      _rBoolPacked = lrBool.length;
      n += 1 + $pb.Pb.lengthDelimitedSize(_rBoolPacked);
    }
    $core.List<Color>? lrEnum = _rEnum;
    if (lrEnum != null && lrEnum.isNotEmpty) {
      $core.int d = 0;
      for (Color v in lrEnum) {
        d += $pb.Pb.varintSize(v.value);
      }
      _rEnumPacked = d;
      n += 1 + $pb.Pb.lengthDelimitedSize(_rEnumPacked);
    }
    $core.List<$core.String>? lrString = _rString;
    if (lrString != null) {
      for ($core.String v in lrString) {
        n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(v));
      }
    }
    $core.List<$core.List<$core.int>>? lrBytes = _rBytes;
    if (lrBytes != null) {
      for ($core.List<$core.int> v in lrBytes) {
        n += 1 + $pb.Pb.lengthDelimitedSize(v.length);
      }
    }
    $core.List<Scalars>? lrMessage = _rMessage;
    if (lrMessage != null) {
      for (Scalars v in lrMessage) {
        n += 1 + $pb.Pb.lengthDelimitedSize(v.wireSize);
      }
    }
    $core.List<$core.int>? lrUnpacked = _rUnpacked;
    if (lrUnpacked != null) {
      for ($core.int v in lrUnpacked) {
        n += 1 + $pb.Pb.varintSize(v);
      }
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    $core.List<$core.int>? lrInt32 = _rInt32;
    if (lrInt32 != null && lrInt32.isNotEmpty) {
      out[at++] = 10;
      at = $pb.Pb.varint(out, at, _rInt32Packed);
      for ($core.int v in lrInt32) {
        at = $pb.Pb.varint(out, at, v);
      }
    }
    $core.List<$core.int>? lrSint64 = _rSint64;
    if (lrSint64 != null && lrSint64.isNotEmpty) {
      out[at++] = 18;
      at = $pb.Pb.varint(out, at, _rSint64Packed);
      for ($core.int v in lrSint64) {
        at = $pb.Pb.varint(out, at, $pb.Pb.zigzag(v));
      }
    }
    $core.List<$core.double>? lrDouble = _rDouble;
    if (lrDouble != null && lrDouble.isNotEmpty) {
      out[at++] = 26;
      at = $pb.Pb.varint(out, at, _rDoublePacked);
      for ($core.double v in lrDouble) {
        at = $pb.Pb.double_(out, at, v);
      }
    }
    $core.List<$core.int>? lrFixed32 = _rFixed32;
    if (lrFixed32 != null && lrFixed32.isNotEmpty) {
      out[at++] = 34;
      at = $pb.Pb.varint(out, at, _rFixed32Packed);
      for ($core.int v in lrFixed32) {
        at = $pb.Pb.fixed32(out, at, v);
      }
    }
    $core.List<$core.bool>? lrBool = _rBool;
    if (lrBool != null && lrBool.isNotEmpty) {
      out[at++] = 42;
      at = $pb.Pb.varint(out, at, _rBoolPacked);
      for ($core.bool v in lrBool) {
        out[at++] = v ? 1 : 0;
      }
    }
    $core.List<Color>? lrEnum = _rEnum;
    if (lrEnum != null && lrEnum.isNotEmpty) {
      out[at++] = 50;
      at = $pb.Pb.varint(out, at, _rEnumPacked);
      for (Color v in lrEnum) {
        at = $pb.Pb.varint(out, at, v.value);
      }
    }
    $core.List<$core.String>? lrString = _rString;
    if (lrString != null) {
      for ($core.String v in lrString) {
        out[at++] = 58;
        at = $pb.Pb.string(out, at, v, $pb.Pb.utf8Size(v));
      }
    }
    $core.List<$core.List<$core.int>>? lrBytes = _rBytes;
    if (lrBytes != null) {
      for ($core.List<$core.int> v in lrBytes) {
        out[at++] = 66;
        at = $pb.Pb.bytes(out, at, v);
      }
    }
    $core.List<Scalars>? lrMessage = _rMessage;
    if (lrMessage != null) {
      for (Scalars v in lrMessage) {
        out[at++] = 74;
        at = $pb.Pb.message(out, at, v, v.$cachedSize);
      }
    }
    $core.List<$core.int>? lrUnpacked = _rUnpacked;
    if (lrUnpacked != null) {
      for ($core.int v in lrUnpacked) {
        out[at++] = 80;
        at = $pb.Pb.varint(out, at, v);
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Repeats $read($pb.PbReader r, [Repeats? into]) {
    Repeats m = into ?? Repeats();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          (m._rInt32 ??= <$core.int>[]).add(r.int32());
        case 10:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._rInt32 ??= <$core.int>[];
          while (r.more) {
            into.add(r.int32());
          }
          r.leave(outer);
        case 16:
          (m._rSint64 ??= <$core.int>[]).add(r.sint64());
        case 18:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._rSint64 ??= <$core.int>[];
          while (r.more) {
            into.add(r.sint64());
          }
          r.leave(outer);
        case 25:
          (m._rDouble ??= <$core.double>[]).add(r.double_());
        case 26:
          $core.int outer = r.enter();
          $core.List<$core.double> into = m._rDouble ??= <$core.double>[];
          while (r.more) {
            into.add(r.double_());
          }
          r.leave(outer);
        case 37:
          (m._rFixed32 ??= <$core.int>[]).add(r.fixed32());
        case 34:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._rFixed32 ??= <$core.int>[];
          while (r.more) {
            into.add(r.fixed32());
          }
          r.leave(outer);
        case 40:
          (m._rBool ??= <$core.bool>[]).add(r.boolean());
        case 42:
          $core.int outer = r.enter();
          $core.List<$core.bool> into = m._rBool ??= <$core.bool>[];
          while (r.more) {
            into.add(r.boolean());
          }
          r.leave(outer);
        case 48:
          (m._rEnum ??= <Color>[]).add(Color(r.int32()));
        case 50:
          $core.int outer = r.enter();
          $core.List<Color> into = m._rEnum ??= <Color>[];
          while (r.more) {
            into.add(Color(r.int32()));
          }
          r.leave(outer);
        case 58:
          (m._rString ??= <$core.String>[]).add(r.string());
        case 66:
          (m._rBytes ??= <$core.List<$core.int>>[]).add(r.bytes());
        case 74:
          (m._rMessage ??= <Scalars>[]).add(Scalars.$readFrom(r));
        case 80:
          (m._rUnpacked ??= <$core.int>[]).add(r.int32());
        case 82:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._rUnpacked ??= <$core.int>[];
          while (r.more) {
            into.add(r.int32());
          }
          r.leave(outer);
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Repeats $readFrom($pb.PbReader r, [Repeats? into]) {
    $core.int outer = r.enter();
    Repeats m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Repeats &&
      $pb.Pb.listEquals(_rInt32, other._rInt32) &&
      $pb.Pb.listEquals(_rSint64, other._rSint64) &&
      $pb.Pb.listEquals(_rDouble, other._rDouble) &&
      $pb.Pb.listEquals(_rFixed32, other._rFixed32) &&
      $pb.Pb.listEquals(_rBool, other._rBool) &&
      $pb.Pb.listEquals(_rEnum, other._rEnum) &&
      $pb.Pb.listEquals(_rString, other._rString) &&
      $pb.Pb.listEquals(_rBytes, other._rBytes) &&
      $pb.Pb.listEquals(_rMessage, other._rMessage) &&
      $pb.Pb.listEquals(_rUnpacked, other._rUnpacked);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    $pb.Pb.listHash(_rInt32),
    $pb.Pb.listHash(_rSint64),
    $pb.Pb.listHash(_rDouble),
    $pb.Pb.listHash(_rFixed32),
    $pb.Pb.listHash(_rBool),
    $pb.Pb.listHash(_rEnum),
    $pb.Pb.listHash(_rString),
    $pb.Pb.listHash(_rBytes),
    $pb.Pb.listHash(_rMessage),
    $pb.Pb.listHash(_rUnpacked),
  ]);

  @$core.override
  $core.String toString() =>
      'Repeats(rInt32: ${_rInt32}, rSint64: ${_rSint64}, rDouble: ${_rDouble}, rFixed32: ${_rFixed32}, rBool: ${_rBool}, rEnum: ${_rEnum}, rString: ${_rString}, rBytes: ${_rBytes}, rMessage: ${_rMessage}, rUnpacked: ${_rUnpacked})';
}

/// message dox.codegen.Maps
class Maps implements $pb.DoxMessage {
  Maps({
    $core.Iterable<$core.MapEntry<$core.String, $core.int>>? mStringInt,
    $core.Iterable<$core.MapEntry<$core.int, $core.String>>? mIntString,
    $core.Iterable<$core.MapEntry<$core.bool, Scalars>>? mBoolMessage,
    $core.Iterable<$core.MapEntry<$core.int, Color>>? mSintEnum,
    $core.Iterable<$core.MapEntry<$core.String, $core.List<$core.int>>>?
    mStringBytes,
  }) {
    if (mStringInt != null) this.mStringInt.addEntries(mStringInt);
    if (mIntString != null) this.mIntString.addEntries(mIntString);
    if (mBoolMessage != null) this.mBoolMessage.addEntries(mBoolMessage);
    if (mSintEnum != null) this.mSintEnum.addEntries(mSintEnum);
    if (mStringBytes != null) this.mStringBytes.addEntries(mStringBytes);
  }

  factory Maps.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Maps $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Maps m) => $pb.Pb.toBytes(m);

  $core.Map<$core.String, $core.int>? _mStringInt;
  $core.Map<$core.String, $core.int> get mStringInt =>
      _mStringInt ??= <$core.String, $core.int>{};

  $core.Map<$core.int, $core.String>? _mIntString;
  $core.Map<$core.int, $core.String> get mIntString =>
      _mIntString ??= <$core.int, $core.String>{};

  $core.Map<$core.bool, Scalars>? _mBoolMessage;
  $core.Map<$core.bool, Scalars> get mBoolMessage =>
      _mBoolMessage ??= <$core.bool, Scalars>{};

  $core.Map<$core.int, Color>? _mSintEnum;
  $core.Map<$core.int, Color> get mSintEnum =>
      _mSintEnum ??= <$core.int, Color>{};

  $core.Map<$core.String, $core.List<$core.int>>? _mStringBytes;
  $core.Map<$core.String, $core.List<$core.int>> get mStringBytes =>
      _mStringBytes ??= <$core.String, $core.List<$core.int>>{};

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    $core.Map<$core.String, $core.int>? mmStringInt = _mStringInt;
    if (mmStringInt != null) {
      for ($core.String k in mmStringInt.keys) {
        $core.int v = mmStringInt[k]!;
        n +=
            1 +
            $pb.Pb.lengthDelimitedSize(
              1 +
                  $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(k)) +
                  1 +
                  $pb.Pb.varintSize(v),
            );
      }
    }
    $core.Map<$core.int, $core.String>? mmIntString = _mIntString;
    if (mmIntString != null) {
      for ($core.int k in mmIntString.keys) {
        $core.String v = mmIntString[k]!;
        n +=
            1 +
            $pb.Pb.lengthDelimitedSize(
              1 +
                  $pb.Pb.varintSize(k) +
                  1 +
                  $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(v)),
            );
      }
    }
    $core.Map<$core.bool, Scalars>? mmBoolMessage = _mBoolMessage;
    if (mmBoolMessage != null) {
      for ($core.bool k in mmBoolMessage.keys) {
        Scalars v = mmBoolMessage[k]!;
        n +=
            1 +
            $pb.Pb.lengthDelimitedSize(
              1 + 1 + 1 + $pb.Pb.lengthDelimitedSize(v.wireSize),
            );
      }
    }
    $core.Map<$core.int, Color>? mmSintEnum = _mSintEnum;
    if (mmSintEnum != null) {
      for ($core.int k in mmSintEnum.keys) {
        Color v = mmSintEnum[k]!;
        n +=
            1 +
            $pb.Pb.lengthDelimitedSize(
              1 +
                  $pb.Pb.varintSize($pb.Pb.zigzag(k)) +
                  1 +
                  $pb.Pb.varintSize(v.value),
            );
      }
    }
    $core.Map<$core.String, $core.List<$core.int>>? mmStringBytes =
        _mStringBytes;
    if (mmStringBytes != null) {
      for ($core.String k in mmStringBytes.keys) {
        $core.List<$core.int> v = mmStringBytes[k]!;
        n +=
            1 +
            $pb.Pb.lengthDelimitedSize(
              1 +
                  $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(k)) +
                  1 +
                  $pb.Pb.lengthDelimitedSize(v.length),
            );
      }
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    $core.Map<$core.String, $core.int>? mmStringInt = _mStringInt;
    if (mmStringInt != null) {
      for ($core.String k in mmStringInt.keys) {
        $core.int v = mmStringInt[k]!;
        out[at++] = 10;
        at = $pb.Pb.varint(
          out,
          at,
          1 +
              $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(k)) +
              1 +
              $pb.Pb.varintSize(v),
        );
        out[at++] = 10;
        at = $pb.Pb.string(out, at, k, $pb.Pb.utf8Size(k));
        out[at++] = 16;
        at = $pb.Pb.varint(out, at, v);
      }
    }
    $core.Map<$core.int, $core.String>? mmIntString = _mIntString;
    if (mmIntString != null) {
      for ($core.int k in mmIntString.keys) {
        $core.String v = mmIntString[k]!;
        out[at++] = 18;
        at = $pb.Pb.varint(
          out,
          at,
          1 +
              $pb.Pb.varintSize(k) +
              1 +
              $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(v)),
        );
        out[at++] = 8;
        at = $pb.Pb.varint(out, at, k);
        out[at++] = 18;
        at = $pb.Pb.string(out, at, v, $pb.Pb.utf8Size(v));
      }
    }
    $core.Map<$core.bool, Scalars>? mmBoolMessage = _mBoolMessage;
    if (mmBoolMessage != null) {
      for ($core.bool k in mmBoolMessage.keys) {
        Scalars v = mmBoolMessage[k]!;
        out[at++] = 26;
        at = $pb.Pb.varint(
          out,
          at,
          1 + 1 + 1 + $pb.Pb.lengthDelimitedSize(v.$cachedSize),
        );
        out[at++] = 8;
        out[at++] = k ? 1 : 0;
        out[at++] = 18;
        at = $pb.Pb.message(out, at, v, v.$cachedSize);
      }
    }
    $core.Map<$core.int, Color>? mmSintEnum = _mSintEnum;
    if (mmSintEnum != null) {
      for ($core.int k in mmSintEnum.keys) {
        Color v = mmSintEnum[k]!;
        out[at++] = 34;
        at = $pb.Pb.varint(
          out,
          at,
          1 +
              $pb.Pb.varintSize($pb.Pb.zigzag(k)) +
              1 +
              $pb.Pb.varintSize(v.value),
        );
        out[at++] = 8;
        at = $pb.Pb.varint(out, at, $pb.Pb.zigzag(k));
        out[at++] = 16;
        at = $pb.Pb.varint(out, at, v.value);
      }
    }
    $core.Map<$core.String, $core.List<$core.int>>? mmStringBytes =
        _mStringBytes;
    if (mmStringBytes != null) {
      for ($core.String k in mmStringBytes.keys) {
        $core.List<$core.int> v = mmStringBytes[k]!;
        out[at++] = 42;
        at = $pb.Pb.varint(
          out,
          at,
          1 +
              $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(k)) +
              1 +
              $pb.Pb.lengthDelimitedSize(v.length),
        );
        out[at++] = 10;
        at = $pb.Pb.string(out, at, k, $pb.Pb.utf8Size(k));
        out[at++] = 18;
        at = $pb.Pb.bytes(out, at, v);
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Maps $read($pb.PbReader r, [Maps? into]) {
    Maps m = into ?? Maps();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          $core.int outer = r.enter();
          $core.String k = '';
          $core.int v = 0;
          while (r.more) {
            $core.int t = r.tag();
            switch (t) {
              case 10:
                k = r.string();
              case 16:
                v = r.int32();
              default:
                r.skip(t);
            }
          }
          r.leave(outer);
          (m._mStringInt ??= <$core.String, $core.int>{})[k] = v;
        case 18:
          $core.int outer = r.enter();
          $core.int k = 0;
          $core.String v = '';
          while (r.more) {
            $core.int t = r.tag();
            switch (t) {
              case 8:
                k = r.varint();
              case 18:
                v = r.string();
              default:
                r.skip(t);
            }
          }
          r.leave(outer);
          (m._mIntString ??= <$core.int, $core.String>{})[k] = v;
        case 26:
          $core.int outer = r.enter();
          $core.bool k = false;
          Scalars v = Scalars();
          while (r.more) {
            $core.int t = r.tag();
            switch (t) {
              case 8:
                k = r.boolean();
              case 18:
                v = Scalars.$readFrom(r);
              default:
                r.skip(t);
            }
          }
          r.leave(outer);
          (m._mBoolMessage ??= <$core.bool, Scalars>{})[k] = v;
        case 34:
          $core.int outer = r.enter();
          $core.int k = 0;
          Color v = Color(0);
          while (r.more) {
            $core.int t = r.tag();
            switch (t) {
              case 8:
                k = r.sint32();
              case 16:
                v = Color(r.int32());
              default:
                r.skip(t);
            }
          }
          r.leave(outer);
          (m._mSintEnum ??= <$core.int, Color>{})[k] = v;
        case 42:
          $core.int outer = r.enter();
          $core.String k = '';
          $core.List<$core.int> v = const <$core.int>[];
          while (r.more) {
            $core.int t = r.tag();
            switch (t) {
              case 10:
                k = r.string();
              case 18:
                v = r.bytes();
              default:
                r.skip(t);
            }
          }
          r.leave(outer);
          (m._mStringBytes ??= <$core.String, $core.List<$core.int>>{})[k] = v;
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Maps $readFrom($pb.PbReader r, [Maps? into]) {
    $core.int outer = r.enter();
    Maps m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Maps &&
      $pb.Pb.mapEquals(_mStringInt, other._mStringInt) &&
      $pb.Pb.mapEquals(_mIntString, other._mIntString) &&
      $pb.Pb.mapEquals(_mBoolMessage, other._mBoolMessage) &&
      $pb.Pb.mapEquals(_mSintEnum, other._mSintEnum) &&
      $pb.Pb.mapEquals(_mStringBytes, other._mStringBytes);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    $pb.Pb.mapHash(_mStringInt),
    $pb.Pb.mapHash(_mIntString),
    $pb.Pb.mapHash(_mBoolMessage),
    $pb.Pb.mapHash(_mSintEnum),
    $pb.Pb.mapHash(_mStringBytes),
  ]);

  @$core.override
  $core.String toString() =>
      'Maps(mStringInt: ${_mStringInt}, mIntString: ${_mIntString}, mBoolMessage: ${_mBoolMessage}, mSintEnum: ${_mSintEnum}, mStringBytes: ${_mStringBytes})';
}

enum Outer_Choice { cText, cNumber, cInner, cBytes, notSet }

/// message dox.codegen.Outer
class Outer implements $pb.DoxMessage {
  Outer({
    Outer_Inner? inner,
    $core.Iterable<Outer_Inner>? inners,
    $core.String? cText,
    $core.int? cNumber,
    Outer_Inner? cInner,
    $core.List<$core.int>? cBytes,
    Other? other,
    Other? otherFull,
  }) {
    if (inner != null) this.inner = inner;
    if (inners != null) this.inners.addAll(inners);
    if (cText != null) this.cText = cText;
    if (cNumber != null) this.cNumber = cNumber;
    if (cInner != null) this.cInner = cInner;
    if (cBytes != null) this.cBytes = cBytes;
    if (other != null) this.other = other;
    if (otherFull != null) this.otherFull = otherFull;
  }

  factory Outer.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Outer $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Outer m) => $pb.Pb.toBytes(m);

  $core.int _choiceCase = 0;
  $core.Object? _choice;

  Outer_Choice whichChoice() => switch (_choiceCase) {
    3 => Outer_Choice.cText,
    4 => Outer_Choice.cNumber,
    5 => Outer_Choice.cInner,
    6 => Outer_Choice.cBytes,
    _ => Outer_Choice.notSet,
  };

  void clearChoice() {
    _choiceCase = 0;
    _choice = null;
  }

  Outer_Inner? _inner;
  Outer_Inner get inner => _inner ?? Outer_Inner();
  set inner(Outer_Inner value) => _inner = value;
  $core.bool hasInner() => _inner != null;
  void clearInner() => _inner = null;

  /// sets an empty message when it is not set, and gives it
  Outer_Inner ensureInner() => _inner ??= Outer_Inner();

  $core.List<Outer_Inner>? _inners;
  $core.List<Outer_Inner> get inners => _inners ??= <Outer_Inner>[];

  $core.String get cText => _choiceCase == 3 ? _choice as $core.String : '';
  set cText($core.String value) {
    _choiceCase = 3;
    _choice = value;
  }

  $core.bool hasCText() => _choiceCase == 3;
  void clearCText() {
    if (_choiceCase != 3) return;
    _choiceCase = 0;
    _choice = null;
  }

  $core.int get cNumber => _choiceCase == 4 ? _choice as $core.int : 0;
  set cNumber($core.int value) {
    _choiceCase = 4;
    _choice = value;
  }

  $core.bool hasCNumber() => _choiceCase == 4;
  void clearCNumber() {
    if (_choiceCase != 4) return;
    _choiceCase = 0;
    _choice = null;
  }

  Outer_Inner get cInner =>
      _choiceCase == 5 ? _choice as Outer_Inner : Outer_Inner();
  set cInner(Outer_Inner value) {
    _choiceCase = 5;
    _choice = value;
  }

  $core.bool hasCInner() => _choiceCase == 5;
  void clearCInner() {
    if (_choiceCase != 5) return;
    _choiceCase = 0;
    _choice = null;
  }

  $core.List<$core.int> get cBytes =>
      _choiceCase == 6 ? _choice as $core.List<$core.int> : const <$core.int>[];
  set cBytes($core.List<$core.int> value) {
    _choiceCase = 6;
    _choice = value;
  }

  $core.bool hasCBytes() => _choiceCase == 6;
  void clearCBytes() {
    if (_choiceCase != 6) return;
    _choiceCase = 0;
    _choice = null;
  }

  Other? _other;
  Other get other => _other ?? Other();
  set other(Other value) => _other = value;
  $core.bool hasOther() => _other != null;
  void clearOther() => _other = null;

  /// sets an empty message when it is not set, and gives it
  Other ensureOther() => _other ??= Other();

  Other? _otherFull;
  Other get otherFull => _otherFull ?? Other();
  set otherFull(Other value) => _otherFull = value;
  $core.bool hasOtherFull() => _otherFull != null;
  void clearOtherFull() => _otherFull = null;

  /// sets an empty message when it is not set, and gives it
  Other ensureOtherFull() => _otherFull ??= Other();

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_inner != null) n += 1 + $pb.Pb.lengthDelimitedSize(_inner!.wireSize);
    $core.List<Outer_Inner>? linners = _inners;
    if (linners != null) {
      for (Outer_Inner v in linners) {
        n += 1 + $pb.Pb.lengthDelimitedSize(v.wireSize);
      }
    }
    if (_choiceCase == 3)
      n +=
          1 +
          $pb.Pb.lengthDelimitedSize(
            $pb.Pb.utf8Size((_choice as $core.String)),
          );
    if (_choiceCase == 4) n += 1 + $pb.Pb.varintSize((_choice as $core.int));
    if (_choiceCase == 5)
      n += 1 + $pb.Pb.lengthDelimitedSize((_choice as Outer_Inner).wireSize);
    if (_choiceCase == 6)
      n +=
          1 +
          $pb.Pb.lengthDelimitedSize((_choice as $core.List<$core.int>).length);
    if (_other != null) n += 1 + $pb.Pb.lengthDelimitedSize(_other!.wireSize);
    if (_otherFull != null)
      n += 1 + $pb.Pb.lengthDelimitedSize(_otherFull!.wireSize);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_inner != null) {
      out[at++] = 10;
      at = $pb.Pb.message(out, at, _inner!, _inner!.$cachedSize);
    }
    $core.List<Outer_Inner>? linners = _inners;
    if (linners != null) {
      for (Outer_Inner v in linners) {
        out[at++] = 18;
        at = $pb.Pb.message(out, at, v, v.$cachedSize);
      }
    }
    if (_choiceCase == 3) {
      out[at++] = 26;
      at = $pb.Pb.string(
        out,
        at,
        (_choice as $core.String),
        $pb.Pb.utf8Size((_choice as $core.String)),
      );
    }
    if (_choiceCase == 4) {
      out[at++] = 32;
      at = $pb.Pb.varint(out, at, (_choice as $core.int));
    }
    if (_choiceCase == 5) {
      out[at++] = 42;
      at = $pb.Pb.message(
        out,
        at,
        (_choice as Outer_Inner),
        (_choice as Outer_Inner).$cachedSize,
      );
    }
    if (_choiceCase == 6) {
      out[at++] = 50;
      at = $pb.Pb.bytes(out, at, (_choice as $core.List<$core.int>));
    }
    if (_other != null) {
      out[at++] = 58;
      at = $pb.Pb.message(out, at, _other!, _other!.$cachedSize);
    }
    if (_otherFull != null) {
      out[at++] = 66;
      at = $pb.Pb.message(out, at, _otherFull!, _otherFull!.$cachedSize);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Outer $read($pb.PbReader r, [Outer? into]) {
    Outer m = into ?? Outer();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m._inner = Outer_Inner.$readFrom(r, m._inner);
        case 18:
          (m._inners ??= <Outer_Inner>[]).add(Outer_Inner.$readFrom(r));
        case 26:
          m.cText = r.string();
        case 32:
          m.cNumber = r.int32();
        case 42:
          m.cInner = Outer_Inner.$readFrom(
            r,
            m._choiceCase == 5 ? m._choice as Outer_Inner : null,
          );
        case 50:
          m.cBytes = r.bytes();
        case 58:
          m._other = Other.$readFrom(r, m._other);
        case 66:
          m._otherFull = Other.$readFrom(r, m._otherFull);
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Outer $readFrom($pb.PbReader r, [Outer? into]) {
    $core.int outer = r.enter();
    Outer m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Outer &&
      _inner == other._inner &&
      $pb.Pb.listEquals(_inners, other._inners) &&
      _choiceCase == other._choiceCase &&
      (_choiceCase != 3 || this.cText == other.cText) &&
      _choiceCase == other._choiceCase &&
      (_choiceCase != 4 || this.cNumber == other.cNumber) &&
      _choiceCase == other._choiceCase &&
      (_choiceCase != 5 || this.cInner == other.cInner) &&
      _choiceCase == other._choiceCase &&
      (_choiceCase != 6 || $pb.Pb.listEquals(this.cBytes, other.cBytes)) &&
      _other == other._other &&
      _otherFull == other._otherFull;

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _inner,
    $pb.Pb.listHash(_inners),
    (_choiceCase == 3 ? _choice : null),
    (_choiceCase == 4 ? _choice : null),
    (_choiceCase == 5 ? _choice : null),
    (_choiceCase == 6
        ? $pb.Pb.listHash(_choice as $core.List<$core.int>)
        : null),
    _other,
    _otherFull,
  ]);

  @$core.override
  $core.String toString() =>
      'Outer(inner: ${_inner}, inners: ${_inners}, cText: ${(_choiceCase == 3 ? _choice : null)}, cNumber: ${(_choiceCase == 4 ? _choice : null)}, cInner: ${(_choiceCase == 5 ? _choice : null)}, cBytes: ${(_choiceCase == 6 ? _choice : null)}, other: ${_other}, otherFull: ${_otherFull})';
}

/// message dox.codegen.Outer.Inner
class Outer_Inner implements $pb.DoxMessage {
  Outer_Inner({
    $core.String? name,
    Outer_Inner_Kind? kind,
    Outer_Inner? child,
  }) {
    if (name != null) this.name = name;
    if (kind != null) this.kind = kind;
    if (child != null) this.child = child;
  }

  factory Outer_Inner.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Outer_Inner $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Outer_Inner m) => $pb.Pb.toBytes(m);

  $core.String name = '';

  Outer_Inner_Kind kind = Outer_Inner_Kind(0);

  Outer_Inner? _child;
  Outer_Inner get child => _child ?? Outer_Inner();
  set child(Outer_Inner value) => _child = value;
  $core.bool hasChild() => _child != null;
  void clearChild() => _child = null;

  /// sets an empty message when it is not set, and gives it
  Outer_Inner ensureChild() => _child ??= Outer_Inner();

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.name.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(this.name));
    if (this.kind.value != 0) n += 1 + $pb.Pb.varintSize(this.kind.value);
    if (_child != null) n += 1 + $pb.Pb.lengthDelimitedSize(_child!.wireSize);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.name.isNotEmpty) {
      out[at++] = 10;
      at = $pb.Pb.string(out, at, this.name, $pb.Pb.utf8Size(this.name));
    }
    if (this.kind.value != 0) {
      out[at++] = 16;
      at = $pb.Pb.varint(out, at, this.kind.value);
    }
    if (_child != null) {
      out[at++] = 26;
      at = $pb.Pb.message(out, at, _child!, _child!.$cachedSize);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Outer_Inner $read($pb.PbReader r, [Outer_Inner? into]) {
    Outer_Inner m = into ?? Outer_Inner();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m.name = r.string();
        case 16:
          m.kind = Outer_Inner_Kind(r.int32());
        case 26:
          m._child = Outer_Inner.$readFrom(r, m._child);
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Outer_Inner $readFrom($pb.PbReader r, [Outer_Inner? into]) {
    $core.int outer = r.enter();
    Outer_Inner m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Outer_Inner &&
      this.name == other.name &&
      this.kind == other.kind &&
      _child == other._child;

  @$core.override
  $core.int get hashCode =>
      $core.Object.hashAll(<$core.Object?>[this.name, this.kind, _child]);

  @$core.override
  $core.String toString() =>
      'Outer_Inner(name: ${this.name}, kind: ${this.kind}, child: ${_child})';
}

/// message dox.codegen.Empty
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
