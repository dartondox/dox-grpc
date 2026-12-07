// Made by dox_grpc from legacy.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'legacy.pbenum.dart';

export 'legacy.pbenum.dart';

import 'dart:core' as $core;

/// message dox.codegen.legacy.Legacy
class Legacy implements $pb.DoxMessage {
  Legacy({
    $core.int? count,
    $core.String? name,
    Level? level,
    $core.double? ratio,
    $core.Iterable<$core.int>? values,
    $core.Iterable<$core.int>? packedValues,
    $core.String? quote,
    $core.bool? flag,
  }) {
    if (count != null) this.count = count;
    if (name != null) this.name = name;
    if (level != null) this.level = level;
    if (ratio != null) this.ratio = ratio;
    if (values != null) this.values.addAll(values);
    if (packedValues != null) this.packedValues.addAll(packedValues);
    if (quote != null) this.quote = quote;
    if (flag != null) this.flag = flag;
  }

  factory Legacy.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Legacy $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Legacy m) => $pb.Pb.toBytes(m);

  $core.int? _count;
  $core.int get count => _count ?? 7;
  set count($core.int value) => _count = value;
  $core.bool hasCount() => _count != null;
  void clearCount() => _count = null;

  $core.String? _name;
  $core.String get name => _name ?? '';
  set name($core.String value) => _name = value;
  $core.bool hasName() => _name != null;
  void clearName() => _name = null;

  Level? _level;
  Level get level => _level ?? Level(1);
  set level(Level value) => _level = value;
  $core.bool hasLevel() => _level != null;
  void clearLevel() => _level = null;

  $core.double? _ratio;
  $core.double get ratio => _ratio ?? 1.5;
  set ratio($core.double value) => _ratio = value;
  $core.bool hasRatio() => _ratio != null;
  void clearRatio() => _ratio = null;

  $core.List<$core.int>? _values;
  $core.List<$core.int> get values => _values ??= <$core.int>[];

  $core.List<$core.int>? _packedValues;
  $core.List<$core.int> get packedValues => _packedValues ??= <$core.int>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _packedValuesPacked = 0;

  $core.String? _quote;
  $core.String get quote => _quote ?? 'it\'s \$5';
  set quote($core.String value) => _quote = value;
  $core.bool hasQuote() => _quote != null;
  void clearQuote() => _quote = null;

  $core.bool? _flag;
  $core.bool get flag => _flag ?? true;
  set flag($core.bool value) => _flag = value;
  $core.bool hasFlag() => _flag != null;
  void clearFlag() => _flag = null;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_count != null) n += 1 + $pb.Pb.varintSize(_count!);
    if (_name != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_name!));
    if (_level != null) n += 1 + $pb.Pb.varintSize(_level!.value);
    if (_ratio != null) n += 1 + 8;
    $core.List<$core.int>? lvalues = _values;
    if (lvalues != null) {
      for ($core.int v in lvalues) {
        n += 1 + $pb.Pb.varintSize(v);
      }
    }
    $core.List<$core.int>? lpackedValues = _packedValues;
    if (lpackedValues != null && lpackedValues.isNotEmpty) {
      $core.int d = 0;
      for ($core.int v in lpackedValues) {
        d += $pb.Pb.varintSize(v);
      }
      _packedValuesPacked = d;
      n += 1 + $pb.Pb.lengthDelimitedSize(_packedValuesPacked);
    }
    if (_quote != null)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(_quote!));
    if (_flag != null) n += 1 + 1;
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_count != null) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, _count!);
    }
    if (_name != null) {
      out[at++] = 18;
      at = $pb.Pb.string(out, at, _name!, $pb.Pb.utf8Size(_name!));
    }
    if (_level != null) {
      out[at++] = 24;
      at = $pb.Pb.varint(out, at, _level!.value);
    }
    if (_ratio != null) {
      out[at++] = 33;
      at = $pb.Pb.double_(out, at, _ratio!);
    }
    $core.List<$core.int>? lvalues = _values;
    if (lvalues != null) {
      for ($core.int v in lvalues) {
        out[at++] = 40;
        at = $pb.Pb.varint(out, at, v);
      }
    }
    $core.List<$core.int>? lpackedValues = _packedValues;
    if (lpackedValues != null && lpackedValues.isNotEmpty) {
      out[at++] = 50;
      at = $pb.Pb.varint(out, at, _packedValuesPacked);
      for ($core.int v in lpackedValues) {
        at = $pb.Pb.varint(out, at, v);
      }
    }
    if (_quote != null) {
      out[at++] = 58;
      at = $pb.Pb.string(out, at, _quote!, $pb.Pb.utf8Size(_quote!));
    }
    if (_flag != null) {
      out[at++] = 64;
      out[at++] = _flag! ? 1 : 0;
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Legacy $read($pb.PbReader r, [Legacy? into]) {
    Legacy m = into ?? Legacy();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m._count = r.int32();
        case 18:
          m._name = r.string();
        case 24:
          m._level = Level(r.int32());
        case 33:
          m._ratio = r.double_();
        case 40:
          (m._values ??= <$core.int>[]).add(r.int32());
        case 42:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._values ??= <$core.int>[];
          while (r.more) {
            into.add(r.int32());
          }
          r.leave(outer);
        case 48:
          (m._packedValues ??= <$core.int>[]).add(r.int32());
        case 50:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._packedValues ??= <$core.int>[];
          while (r.more) {
            into.add(r.int32());
          }
          r.leave(outer);
        case 58:
          m._quote = r.string();
        case 64:
          m._flag = r.boolean();
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Legacy $readFrom($pb.PbReader r, [Legacy? into]) {
    $core.int outer = r.enter();
    Legacy m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Legacy &&
      _count == other._count &&
      _name == other._name &&
      _level == other._level &&
      _ratio == other._ratio &&
      $pb.Pb.listEquals(_values, other._values) &&
      $pb.Pb.listEquals(_packedValues, other._packedValues) &&
      _quote == other._quote &&
      _flag == other._flag;

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    _count,
    _name,
    _level,
    _ratio,
    $pb.Pb.listHash(_values),
    $pb.Pb.listHash(_packedValues),
    _quote,
    _flag,
  ]);

  @$core.override
  $core.String toString() =>
      'Legacy(count: ${_count}, name: ${_name}, level: ${_level}, ratio: ${_ratio}, values: ${_values}, packedValues: ${_packedValues}, quote: ${_quote}, flag: ${_flag})';
}
