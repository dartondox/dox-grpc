// Made by dox_grpc from edge.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'edge.pbenum.dart';

export 'edge.pbenum.dart';

import 'dart:core' as $core;

/// message dox.codegen.edge.Clash
class Clash implements $pb.DoxMessage {
  Clash({
    $core.int? n,
    $core.int? at,
    $core.String? out,
    $core.int? other,
    $core.int? encode,
    $core.int? decode,
    $core.int? tag,
    Clash? m,
    $core.Iterable<$core.int>? r,
  }) {
    if (n != null) this.n = n;
    if (at != null) this.at = at;
    if (out != null) this.out = out;
    if (other != null) this.other = other;
    if (encode != null) this.encode = encode;
    if (decode != null) this.decode = decode;
    if (tag != null) this.tag = tag;
    if (m != null) this.m = m;
    if (r != null) this.r.addAll(r);
  }

  factory Clash.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Clash $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Clash m) => $pb.Pb.toBytes(m);

  $core.int? _n;
  $core.int get n => _n ?? 0;
  set n($core.int value) => _n = value;
  $core.bool hasN() => _n != null;
  void clearN() => _n = null;

  $core.int? _at;
  $core.int get at => _at ?? 0;
  set at($core.int value) => _at = value;
  $core.bool hasAt() => _at != null;
  void clearAt() => _at = null;

  $core.String? _out;
  $core.String get out => _out ?? '';
  set out($core.String value) => _out = value;
  $core.bool hasOut() => _out != null;
  void clearOut() => _out = null;

  $core.int? _other;
  $core.int get other => _other ?? 0;
  set other($core.int value) => _other = value;
  $core.bool hasOther() => _other != null;
  void clearOther() => _other = null;

  $core.int? _encode;
  $core.int get encode => _encode ?? 0;
  set encode($core.int value) => _encode = value;
  $core.bool hasEncode() => _encode != null;
  void clearEncode() => _encode = null;

  $core.int? _decode;
  $core.int get decode => _decode ?? 0;
  set decode($core.int value) => _decode = value;
  $core.bool hasDecode() => _decode != null;
  void clearDecode() => _decode = null;

  $core.int? _tag;
  $core.int get tag => _tag ?? 0;
  set tag($core.int value) => _tag = value;
  $core.bool hasTag() => _tag != null;
  void clearTag() => _tag = null;

  Clash? _m;
  Clash get m => _m ?? Clash();
  set m(Clash value) => _m = value;
  $core.bool hasM() => _m != null;
  void clearM() => _m = null;

  /// sets an empty message when it is not set, and gives it
  Clash ensureM() => _m ??= Clash();

  $core.List<$core.int>? _r;
  $core.List<$core.int> get r => _r ??= <$core.int>[];

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_n != null) n += 1 + $pb.Pb.varintSize(_n!);
    if (_at != null) n += 1 + $pb.Pb.varintSize(_at!);
    if (_out != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_out!));
    if (_other != null) n += 1 + $pb.Pb.varintSize(_other!);
    if (_encode != null) n += 1 + $pb.Pb.varintSize(_encode!);
    if (_decode != null) n += 1 + $pb.Pb.varintSize(_decode!);
    if (_tag != null) n += 1 + $pb.Pb.varintSize(_tag!);
    if (_m != null) n += 1 + $pb.Pb.lengthDelimitedSize(_m!.wireSize);
    $core.List<$core.int>? lr = _r;
    if (lr != null) {
      for ($core.int v in lr) {
        n += 1 + $pb.Pb.varintSize(v);
      }
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_n != null) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, _n!);
    }
    if (_at != null) {
      out[at++] = 16;
      at = $pb.Pb.varint(out, at, _at!);
    }
    if (_out != null) {
      out[at++] = 26;
      at = $pb.Pb.string(out, at, _out!, $pb.Pb.utf8Size(_out!));
    }
    if (_other != null) {
      out[at++] = 32;
      at = $pb.Pb.varint(out, at, _other!);
    }
    if (_encode != null) {
      out[at++] = 40;
      at = $pb.Pb.varint(out, at, _encode!);
    }
    if (_decode != null) {
      out[at++] = 48;
      at = $pb.Pb.varint(out, at, _decode!);
    }
    if (_tag != null) {
      out[at++] = 56;
      at = $pb.Pb.varint(out, at, _tag!);
    }
    if (_m != null) {
      out[at++] = 66;
      at = $pb.Pb.message(out, at, _m!, _m!.$cachedSize);
    }
    $core.List<$core.int>? lr = _r;
    if (lr != null) {
      for ($core.int v in lr) {
        out[at++] = 72;
        at = $pb.Pb.varint(out, at, v);
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Clash $read($pb.PbReader r, [Clash? into]) {
    Clash m = into ?? Clash();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m._n = r.int32();
        case 16:
          m._at = r.int32();
        case 26:
          m._out = r.string();
        case 32:
          m._other = r.int32();
        case 40:
          m._encode = r.int32();
        case 48:
          m._decode = r.int32();
        case 56:
          m._tag = r.int32();
        case 66:
          m._m = Clash.$readFrom(r, m._m);
        case 72:
          (m._r ??= <$core.int>[]).add(r.int32());
        case 74:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._r ??= <$core.int>[];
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
  static Clash $readFrom($pb.PbReader r, [Clash? into]) {
    $core.int outer = r.enter();
    Clash m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Clash &&
      _n == other._n &&
      _at == other._at &&
      _out == other._out &&
      _other == other._other &&
      _encode == other._encode &&
      _decode == other._decode &&
      _tag == other._tag &&
      _m == other._m &&
      $pb.Pb.listEquals(_r, other._r);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _n,
    _at,
    _out,
    _other,
    _encode,
    _decode,
    _tag,
    _m,
    $pb.Pb.listHash(_r),
  ]);

  @$core.override
  $core.String toString() =>
      'Clash(n: ${_n}, at: ${_at}, out: ${_out}, other: ${_other}, encode: ${_encode}, decode: ${_decode}, tag: ${_tag}, m: ${_m}, r: ${_r})';
}

/// message dox.codegen.edge.Plain3
class Plain3 implements $pb.DoxMessage {
  Plain3({$core.String? text}) {
    if (text != null) this.text = text;
  }

  factory Plain3.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Plain3 $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Plain3 m) => $pb.Pb.toBytes(m);

  $core.String? _text;
  $core.String get text => _text ?? '';
  set text($core.String value) => _text = value;
  $core.bool hasText() => _text != null;
  void clearText() => _text = null;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_text != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_text!));
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_text != null) {
      out[at++] = 10;
      at = $pb.Pb.string(out, at, _text!, $pb.Pb.utf8Size(_text!));
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Plain3 $read($pb.PbReader r, [Plain3? into]) {
    Plain3 m = into ?? Plain3();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m._text = r.string();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Plain3 $readFrom($pb.PbReader r, [Plain3? into]) {
    $core.int outer = r.enter();
    Plain3 m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Plain3 && _text == other._text;

  @$core.override
  $core.int get hashCode => _text.hashCode;

  @$core.override
  $core.String toString() => 'Plain3(text: ${_text})';
}

/// message dox.codegen.edge.Defaults
class Defaults implements $pb.DoxMessage {
  Defaults({
    $core.String? text,
    $core.int? octal,
    $core.int? hex,
    $core.double? big,
    $core.double? small,
    $core.int? min,
    $core.int? max,
    $core.double? dot,
    $core.List<$core.int>? raw,
    $core.String? uni,
  }) {
    if (text != null) this.text = text;
    if (octal != null) this.octal = octal;
    if (hex != null) this.hex = hex;
    if (big != null) this.big = big;
    if (small != null) this.small = small;
    if (min != null) this.min = min;
    if (max != null) this.max = max;
    if (dot != null) this.dot = dot;
    if (raw != null) this.raw = raw;
    if (uni != null) this.uni = uni;
  }

  factory Defaults.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Defaults $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Defaults m) => $pb.Pb.toBytes(m);

  $core.String? _text;
  $core.String get text => _text ?? 'a\nb\t\'c\' AA\x00 \$x';
  set text($core.String value) => _text = value;
  $core.bool hasText() => _text != null;
  void clearText() => _text = null;

  $core.int? _octal;
  $core.int get octal => _octal ?? 8;
  set octal($core.int value) => _octal = value;
  $core.bool hasOctal() => _octal != null;
  void clearOctal() => _octal = null;

  $core.int? _hex;
  $core.int get hex => _hex ?? -16;
  set hex($core.int value) => _hex = value;
  $core.bool hasHex() => _hex != null;
  void clearHex() => _hex = null;

  $core.double? _big;
  $core.double get big => _big ?? 100000.0;
  set big($core.double value) => _big = value;
  $core.bool hasBig() => _big != null;
  void clearBig() => _big = null;

  $core.double? _small;
  $core.double get small => _small ?? -0.0025;
  set small($core.double value) => _small = value;
  $core.bool hasSmall() => _small != null;
  void clearSmall() => _small = null;

  $core.int? _min;
  $core.int get min => _min ?? -9223372036854775808;
  set min($core.int value) => _min = value;
  $core.bool hasMin() => _min != null;
  void clearMin() => _min = null;

  $core.int? _max;
  $core.int get max => _max ?? -1;
  set max($core.int value) => _max = value;
  $core.bool hasMax() => _max != null;
  void clearMax() => _max = null;

  $core.double? _dot;
  $core.double get dot => _dot ?? 5.0;
  set dot($core.double value) => _dot = value;
  $core.bool hasDot() => _dot != null;
  void clearDot() => _dot = null;

  $core.List<$core.int>? _raw;
  $core.List<$core.int> get raw => _raw ?? const <$core.int>[97, 1, 255];
  set raw($core.List<$core.int> value) => _raw = value;
  $core.bool hasRaw() => _raw != null;
  void clearRaw() => _raw = null;

  $core.String? _uni;
  $core.String get uni => _uni ?? 'ü😀';
  set uni($core.String value) => _uni = value;
  $core.bool hasUni() => _uni != null;
  void clearUni() => _uni = null;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_text != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_text!));
    if (_octal != null) n += 1 + $pb.Pb.varintSize(_octal!);
    if (_hex != null) n += 1 + $pb.Pb.varintSize(_hex!);
    if (_big != null) n += 1 + 8;
    if (_small != null) n += 1 + 4;
    if (_min != null) n += 1 + $pb.Pb.varintSize(_min!);
    if (_max != null) n += 1 + $pb.Pb.varintSize(_max!);
    if (_dot != null) n += 1 + 8;
    if (_raw != null) n += 1 + $pb.Pb.lengthDelimitedSize(_raw!.length);
    if (_uni != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_uni!));
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_text != null) {
      out[at++] = 10;
      at = $pb.Pb.string(out, at, _text!, $pb.Pb.utf8Size(_text!));
    }
    if (_octal != null) {
      out[at++] = 16;
      at = $pb.Pb.varint(out, at, _octal!);
    }
    if (_hex != null) {
      out[at++] = 24;
      at = $pb.Pb.varint(out, at, _hex!);
    }
    if (_big != null) {
      out[at++] = 33;
      at = $pb.Pb.double_(out, at, _big!);
    }
    if (_small != null) {
      out[at++] = 45;
      at = $pb.Pb.float(out, at, _small!);
    }
    if (_min != null) {
      out[at++] = 48;
      at = $pb.Pb.varint(out, at, _min!);
    }
    if (_max != null) {
      out[at++] = 56;
      at = $pb.Pb.varint(out, at, _max!);
    }
    if (_dot != null) {
      out[at++] = 65;
      at = $pb.Pb.double_(out, at, _dot!);
    }
    if (_raw != null) {
      out[at++] = 74;
      at = $pb.Pb.bytes(out, at, _raw!);
    }
    if (_uni != null) {
      out[at++] = 82;
      at = $pb.Pb.string(out, at, _uni!, $pb.Pb.utf8Size(_uni!));
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Defaults $read($pb.PbReader r, [Defaults? into]) {
    Defaults m = into ?? Defaults();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m._text = r.string();
        case 16:
          m._octal = r.int32();
        case 24:
          m._hex = r.int32();
        case 33:
          m._big = r.double_();
        case 45:
          m._small = r.float();
        case 48:
          m._min = r.varint();
        case 56:
          m._max = r.varint();
        case 65:
          m._dot = r.double_();
        case 74:
          m._raw = r.bytes();
        case 82:
          m._uni = r.string();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Defaults $readFrom($pb.PbReader r, [Defaults? into]) {
    $core.int outer = r.enter();
    Defaults m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Defaults &&
      _text == other._text &&
      _octal == other._octal &&
      _hex == other._hex &&
      _big == other._big &&
      _small == other._small &&
      _min == other._min &&
      _max == other._max &&
      _dot == other._dot &&
      $pb.Pb.listEquals(_raw, other._raw) &&
      _uni == other._uni;

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _text,
    _octal,
    _hex,
    _big,
    _small,
    _min,
    _max,
    _dot,
    $pb.Pb.listHash(_raw),
    _uni,
  ]);

  @$core.override
  $core.String toString() =>
      'Defaults(text: ${_text}, octal: ${_octal}, hex: ${_hex}, big: ${_big}, small: ${_small}, min: ${_min}, max: ${_max}, dot: ${_dot}, raw: ${_raw}, uni: ${_uni})';
}

enum Methods_Pick { values_, whichPick_, notSet }

/// message dox.codegen.edge.Methods
class Methods implements $pb.DoxMessage {
  Methods({
    $core.int? x,
    $core.int? hasX_,
    $core.int? clearX_,
    Methods? y,
    $core.int? ensureY_,
    $core.int? values,
    $core.int? whichPick_,
    Member? member,
  }) {
    if (x != null) this.x = x;
    if (hasX_ != null) this.hasX_ = hasX_;
    if (clearX_ != null) this.clearX_ = clearX_;
    if (y != null) this.y = y;
    if (ensureY_ != null) this.ensureY_ = ensureY_;
    if (values != null) this.values = values;
    if (whichPick_ != null) this.whichPick_ = whichPick_;
    if (member != null) this.member = member;
  }

  factory Methods.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Methods $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Methods m) => $pb.Pb.toBytes(m);

  $core.int _pickCase = 0;
  $core.Object? _pick;

  Methods_Pick whichPick() => switch (_pickCase) {
    6 => Methods_Pick.values_,
    7 => Methods_Pick.whichPick_,
    _ => Methods_Pick.notSet,
  };

  void clearPick() {
    _pickCase = 0;
    _pick = null;
  }

  $core.int? _x;
  $core.int get x => _x ?? 0;
  set x($core.int value) => _x = value;
  $core.bool hasX() => _x != null;
  void clearX() => _x = null;

  $core.int? _hasX_;
  $core.int get hasX_ => _hasX_ ?? 0;
  set hasX_($core.int value) => _hasX_ = value;
  $core.bool hasHasX() => _hasX_ != null;
  void clearHasX() => _hasX_ = null;

  $core.int? _clearX_;
  $core.int get clearX_ => _clearX_ ?? 0;
  set clearX_($core.int value) => _clearX_ = value;
  $core.bool hasClearX() => _clearX_ != null;
  void clearClearX() => _clearX_ = null;

  Methods? _y;
  Methods get y => _y ?? Methods();
  set y(Methods value) => _y = value;
  $core.bool hasY() => _y != null;
  void clearY() => _y = null;

  /// sets an empty message when it is not set, and gives it
  Methods ensureY() => _y ??= Methods();

  $core.int? _ensureY_;
  $core.int get ensureY_ => _ensureY_ ?? 0;
  set ensureY_($core.int value) => _ensureY_ = value;
  $core.bool hasEnsureY() => _ensureY_ != null;
  void clearEnsureY() => _ensureY_ = null;

  $core.int get values => _pickCase == 6 ? _pick as $core.int : 0;
  set values($core.int value) {
    _pickCase = 6;
    _pick = value;
  }

  $core.bool hasValues() => _pickCase == 6;
  void clearValues() {
    if (_pickCase != 6) return;
    _pickCase = 0;
    _pick = null;
  }

  $core.int get whichPick_ => _pickCase == 7 ? _pick as $core.int : 0;
  set whichPick_($core.int value) {
    _pickCase = 7;
    _pick = value;
  }

  $core.bool hasWhichPick() => _pickCase == 7;
  void clearWhichPick() {
    if (_pickCase != 7) return;
    _pickCase = 0;
    _pick = null;
  }

  Member? _member;
  Member get member => _member ?? Member.value_;
  set member(Member value) => _member = value;
  $core.bool hasMember() => _member != null;
  void clearMember() => _member = null;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_x != null) n += 1 + $pb.Pb.varintSize(_x!);
    if (_hasX_ != null) n += 1 + $pb.Pb.varintSize(_hasX_!);
    if (_clearX_ != null) n += 1 + $pb.Pb.varintSize(_clearX_!);
    if (_y != null) n += 1 + $pb.Pb.lengthDelimitedSize(_y!.wireSize);
    if (_ensureY_ != null) n += 1 + $pb.Pb.varintSize(_ensureY_!);
    if (_pickCase == 6) n += 1 + $pb.Pb.varintSize((_pick as $core.int));
    if (_pickCase == 7) n += 1 + $pb.Pb.varintSize((_pick as $core.int));
    if (_member != null) n += 1 + $pb.Pb.varintSize(_member!.value);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_x != null) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, _x!);
    }
    if (_hasX_ != null) {
      out[at++] = 16;
      at = $pb.Pb.varint(out, at, _hasX_!);
    }
    if (_clearX_ != null) {
      out[at++] = 24;
      at = $pb.Pb.varint(out, at, _clearX_!);
    }
    if (_y != null) {
      out[at++] = 34;
      at = $pb.Pb.message(out, at, _y!, _y!.$cachedSize);
    }
    if (_ensureY_ != null) {
      out[at++] = 40;
      at = $pb.Pb.varint(out, at, _ensureY_!);
    }
    if (_pickCase == 6) {
      out[at++] = 48;
      at = $pb.Pb.varint(out, at, (_pick as $core.int));
    }
    if (_pickCase == 7) {
      out[at++] = 56;
      at = $pb.Pb.varint(out, at, (_pick as $core.int));
    }
    if (_member != null) {
      out[at++] = 64;
      at = $pb.Pb.varint(out, at, _member!.value);
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Methods $read($pb.PbReader r, [Methods? into]) {
    Methods m = into ?? Methods();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m._x = r.int32();
        case 16:
          m._hasX_ = r.int32();
        case 24:
          m._clearX_ = r.int32();
        case 34:
          m._y = Methods.$readFrom(r, m._y);
        case 40:
          m._ensureY_ = r.int32();
        case 48:
          m.values = r.int32();
        case 56:
          m.whichPick_ = r.int32();
        case 64:
          m._member = Member(r.int32());
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Methods $readFrom($pb.PbReader r, [Methods? into]) {
    $core.int outer = r.enter();
    Methods m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Methods &&
      _x == other._x &&
      _hasX_ == other._hasX_ &&
      _clearX_ == other._clearX_ &&
      _y == other._y &&
      _ensureY_ == other._ensureY_ &&
      _pickCase == other._pickCase &&
      (_pickCase != 6 || this.values == other.values) &&
      _pickCase == other._pickCase &&
      (_pickCase != 7 || this.whichPick_ == other.whichPick_) &&
      _member == other._member;

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _x,
    _hasX_,
    _clearX_,
    _y,
    _ensureY_,
    (_pickCase == 6 ? _pick : null),
    (_pickCase == 7 ? _pick : null),
    _member,
  ]);

  @$core.override
  $core.String toString() =>
      'Methods(x: ${_x}, hasX_: ${_hasX_}, clearX_: ${_clearX_}, y: ${_y}, ensureY_: ${_ensureY_}, values: ${(_pickCase == 6 ? _pick : null)}, whichPick_: ${(_pickCase == 7 ? _pick : null)}, member: ${_member})';
}

enum Wrap_Pick { b, c, notSet }

/// message dox.codegen.edge.Wrap
class Wrap implements $pb.DoxMessage {
  Wrap({Plain3? a, $core.Iterable<$core.int>? list, Plain3? b, $core.int? c}) {
    if (a != null) this.a = a;
    if (list != null) this.list.addAll(list);
    if (b != null) this.b = b;
    if (c != null) this.c = c;
  }

  factory Wrap.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Wrap $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Wrap m) => $pb.Pb.toBytes(m);

  $core.int _pickCase = 0;
  $core.Object? _pick;

  Wrap_Pick whichPick() => switch (_pickCase) {
    3 => Wrap_Pick.b,
    4 => Wrap_Pick.c,
    _ => Wrap_Pick.notSet,
  };

  void clearPick() {
    _pickCase = 0;
    _pick = null;
  }

  Plain3? _a;
  Plain3 get a => _a ?? Plain3();
  set a(Plain3 value) => _a = value;
  $core.bool hasA() => _a != null;
  void clearA() => _a = null;

  /// sets an empty message when it is not set, and gives it
  Plain3 ensureA() => _a ??= Plain3();

  $core.List<$core.int>? _list;
  $core.List<$core.int> get list => _list ??= <$core.int>[];

  Plain3 get b => _pickCase == 3 ? _pick as Plain3 : Plain3();
  set b(Plain3 value) {
    _pickCase = 3;
    _pick = value;
  }

  $core.bool hasB() => _pickCase == 3;
  void clearB() {
    if (_pickCase != 3) return;
    _pickCase = 0;
    _pick = null;
  }

  $core.int get c => _pickCase == 4 ? _pick as $core.int : 0;
  set c($core.int value) {
    _pickCase = 4;
    _pick = value;
  }

  $core.bool hasC() => _pickCase == 4;
  void clearC() {
    if (_pickCase != 4) return;
    _pickCase = 0;
    _pick = null;
  }

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_a != null) n += 1 + $pb.Pb.lengthDelimitedSize(_a!.wireSize);
    $core.List<$core.int>? llist = _list;
    if (llist != null) {
      for ($core.int v in llist) {
        n += 1 + $pb.Pb.varintSize(v);
      }
    }
    if (_pickCase == 3)
      n += 1 + $pb.Pb.lengthDelimitedSize((_pick as Plain3).wireSize);
    if (_pickCase == 4) n += 1 + $pb.Pb.varintSize((_pick as $core.int));
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_a != null) {
      out[at++] = 10;
      at = $pb.Pb.message(out, at, _a!, _a!.$cachedSize);
    }
    $core.List<$core.int>? llist = _list;
    if (llist != null) {
      for ($core.int v in llist) {
        out[at++] = 16;
        at = $pb.Pb.varint(out, at, v);
      }
    }
    if (_pickCase == 3) {
      out[at++] = 26;
      at = $pb.Pb.message(
        out,
        at,
        (_pick as Plain3),
        (_pick as Plain3).$cachedSize,
      );
    }
    if (_pickCase == 4) {
      out[at++] = 32;
      at = $pb.Pb.varint(out, at, (_pick as $core.int));
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Wrap $read($pb.PbReader r, [Wrap? into]) {
    Wrap m = into ?? Wrap();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m._a = Plain3.$readFrom(r, m._a);
        case 16:
          (m._list ??= <$core.int>[]).add(r.int32());
        case 18:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._list ??= <$core.int>[];
          while (r.more) {
            into.add(r.int32());
          }
          r.leave(outer);
        case 26:
          m.b = Plain3.$readFrom(
            r,
            m._pickCase == 3 ? m._pick as Plain3 : null,
          );
        case 32:
          m.c = r.int32();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Wrap $readFrom($pb.PbReader r, [Wrap? into]) {
    $core.int outer = r.enter();
    Wrap m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Wrap &&
      _a == other._a &&
      $pb.Pb.listEquals(_list, other._list) &&
      _pickCase == other._pickCase &&
      (_pickCase != 3 || this.b == other.b) &&
      _pickCase == other._pickCase &&
      (_pickCase != 4 || this.c == other.c);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _a,
    $pb.Pb.listHash(_list),
    (_pickCase == 3 ? _pick : null),
    (_pickCase == 4 ? _pick : null),
  ]);

  @$core.override
  $core.String toString() =>
      'Wrap(a: ${_a}, list: ${_list}, b: ${(_pickCase == 3 ? _pick : null)}, c: ${(_pickCase == 4 ? _pick : null)})';
}
