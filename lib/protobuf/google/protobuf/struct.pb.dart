// Made by dox_grpc from google/protobuf/struct.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'struct.pbenum.dart';

export 'struct.pbenum.dart';

import 'dart:core' as $core;

/// message google.protobuf.Struct
class Struct implements $pb.DoxMessage {
  Struct({$core.Iterable<$core.MapEntry<$core.String, Value>>? fields}) {
    if (fields != null) this.fields.addEntries(fields);
  }

  factory Struct.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Struct $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Struct m) => $pb.Pb.toBytes(m);

  $core.Map<$core.String, Value>? _fields;
  $core.Map<$core.String, Value> get fields =>
      _fields ??= <$core.String, Value>{};

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    $core.Map<$core.String, Value>? mfields = _fields;
    if (mfields != null) {
      for ($core.String k in mfields.keys) {
        Value v = mfields[k]!;
        n +=
            1 +
            $pb.Pb.lengthDelimitedSize(
              1 +
                  $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(k)) +
                  1 +
                  $pb.Pb.lengthDelimitedSize(v.wireSize),
            );
      }
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    $core.Map<$core.String, Value>? mfields = _fields;
    if (mfields != null) {
      for ($core.String k in mfields.keys) {
        Value v = mfields[k]!;
        out[at++] = 10;
        at = $pb.Pb.varint(
          out,
          at,
          1 +
              $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(k)) +
              1 +
              $pb.Pb.lengthDelimitedSize(v.$cachedSize),
        );
        out[at++] = 10;
        at = $pb.Pb.string(out, at, k, $pb.Pb.utf8Size(k));
        out[at++] = 18;
        at = $pb.Pb.message(out, at, v, v.$cachedSize);
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Struct $read($pb.PbReader r, [Struct? into]) {
    Struct m = into ?? Struct();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          $core.int outer = r.enter();
          $core.String k = '';
          Value v = Value();
          while (r.more) {
            $core.int t = r.tag();
            switch (t) {
              case 10:
                k = r.string();
              case 18:
                v = Value.$readFrom(r);
              default:
                r.skip(t);
            }
          }
          r.leave(outer);
          (m._fields ??= <$core.String, Value>{})[k] = v;
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Struct $readFrom($pb.PbReader r, [Struct? into]) {
    $core.int outer = r.enter();
    Struct m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Struct && $pb.Pb.mapEquals(_fields, other._fields);

  @$core.override
  $core.int get hashCode => $pb.Pb.mapHash(_fields).hashCode;

  @$core.override
  $core.String toString() => 'Struct(fields: ${_fields})';
}

enum Value_Kind {
  nullValue,
  numberValue,
  stringValue,
  boolValue,
  structValue,
  listValue,
  notSet,
}

/// message google.protobuf.Value
class Value implements $pb.DoxMessage {
  Value({
    NullValue? nullValue,
    $core.double? numberValue,
    $core.String? stringValue,
    $core.bool? boolValue,
    Struct? structValue,
    ListValue? listValue,
  }) {
    if (nullValue != null) this.nullValue = nullValue;
    if (numberValue != null) this.numberValue = numberValue;
    if (stringValue != null) this.stringValue = stringValue;
    if (boolValue != null) this.boolValue = boolValue;
    if (structValue != null) this.structValue = structValue;
    if (listValue != null) this.listValue = listValue;
  }

  factory Value.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Value $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Value m) => $pb.Pb.toBytes(m);

  $core.int _kindCase = 0;
  $core.Object? _kind;

  Value_Kind whichKind() => switch (_kindCase) {
    1 => Value_Kind.nullValue,
    2 => Value_Kind.numberValue,
    3 => Value_Kind.stringValue,
    4 => Value_Kind.boolValue,
    5 => Value_Kind.structValue,
    6 => Value_Kind.listValue,
    _ => Value_Kind.notSet,
  };

  void clearKind() {
    _kindCase = 0;
    _kind = null;
  }

  NullValue get nullValue => _kindCase == 1 ? _kind as NullValue : NullValue(0);
  set nullValue(NullValue value) {
    _kindCase = 1;
    _kind = value;
  }

  $core.bool hasNullValue() => _kindCase == 1;
  void clearNullValue() {
    if (_kindCase != 1) return;
    _kindCase = 0;
    _kind = null;
  }

  $core.double get numberValue => _kindCase == 2 ? _kind as $core.double : 0.0;
  set numberValue($core.double value) {
    _kindCase = 2;
    _kind = value;
  }

  $core.bool hasNumberValue() => _kindCase == 2;
  void clearNumberValue() {
    if (_kindCase != 2) return;
    _kindCase = 0;
    _kind = null;
  }

  $core.String get stringValue => _kindCase == 3 ? _kind as $core.String : '';
  set stringValue($core.String value) {
    _kindCase = 3;
    _kind = value;
  }

  $core.bool hasStringValue() => _kindCase == 3;
  void clearStringValue() {
    if (_kindCase != 3) return;
    _kindCase = 0;
    _kind = null;
  }

  $core.bool get boolValue => _kindCase == 4 ? _kind as $core.bool : false;
  set boolValue($core.bool value) {
    _kindCase = 4;
    _kind = value;
  }

  $core.bool hasBoolValue() => _kindCase == 4;
  void clearBoolValue() {
    if (_kindCase != 4) return;
    _kindCase = 0;
    _kind = null;
  }

  Struct get structValue => _kindCase == 5 ? _kind as Struct : Struct();
  set structValue(Struct value) {
    _kindCase = 5;
    _kind = value;
  }

  $core.bool hasStructValue() => _kindCase == 5;
  void clearStructValue() {
    if (_kindCase != 5) return;
    _kindCase = 0;
    _kind = null;
  }

  ListValue get listValue => _kindCase == 6 ? _kind as ListValue : ListValue();
  set listValue(ListValue value) {
    _kindCase = 6;
    _kind = value;
  }

  $core.bool hasListValue() => _kindCase == 6;
  void clearListValue() {
    if (_kindCase != 6) return;
    _kindCase = 0;
    _kind = null;
  }

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (_kindCase == 1) n += 1 + $pb.Pb.varintSize((_kind as NullValue).value);
    if (_kindCase == 2) n += 1 + 8;
    if (_kindCase == 3)
      n +=
          1 +
          $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size((_kind as $core.String)));
    if (_kindCase == 4) n += 1 + 1;
    if (_kindCase == 5)
      n += 1 + $pb.Pb.lengthDelimitedSize((_kind as Struct).wireSize);
    if (_kindCase == 6)
      n += 1 + $pb.Pb.lengthDelimitedSize((_kind as ListValue).wireSize);
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (_kindCase == 1) {
      out[at++] = 8;
      at = $pb.Pb.varint(out, at, (_kind as NullValue).value);
    }
    if (_kindCase == 2) {
      out[at++] = 17;
      at = $pb.Pb.double_(out, at, (_kind as $core.double));
    }
    if (_kindCase == 3) {
      out[at++] = 26;
      at = $pb.Pb.string(
        out,
        at,
        (_kind as $core.String),
        $pb.Pb.utf8Size((_kind as $core.String)),
      );
    }
    if (_kindCase == 4) {
      out[at++] = 32;
      out[at++] = (_kind as $core.bool) ? 1 : 0;
    }
    if (_kindCase == 5) {
      out[at++] = 42;
      at = $pb.Pb.message(
        out,
        at,
        (_kind as Struct),
        (_kind as Struct).$cachedSize,
      );
    }
    if (_kindCase == 6) {
      out[at++] = 50;
      at = $pb.Pb.message(
        out,
        at,
        (_kind as ListValue),
        (_kind as ListValue).$cachedSize,
      );
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Value $read($pb.PbReader r, [Value? into]) {
    Value m = into ?? Value();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 8:
          m.nullValue = NullValue(r.int32());
        case 17:
          m.numberValue = r.double_();
        case 26:
          m.stringValue = r.string();
        case 32:
          m.boolValue = r.boolean();
        case 42:
          m.structValue = Struct.$readFrom(
            r,
            m._kindCase == 5 ? m._kind as Struct : null,
          );
        case 50:
          m.listValue = ListValue.$readFrom(
            r,
            m._kindCase == 6 ? m._kind as ListValue : null,
          );
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Value $readFrom($pb.PbReader r, [Value? into]) {
    $core.int outer = r.enter();
    Value m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Value &&
      _kindCase == other._kindCase &&
      (_kindCase != 1 || this.nullValue == other.nullValue) &&
      _kindCase == other._kindCase &&
      (_kindCase != 2 || this.numberValue == other.numberValue) &&
      _kindCase == other._kindCase &&
      (_kindCase != 3 || this.stringValue == other.stringValue) &&
      _kindCase == other._kindCase &&
      (_kindCase != 4 || this.boolValue == other.boolValue) &&
      _kindCase == other._kindCase &&
      (_kindCase != 5 || this.structValue == other.structValue) &&
      _kindCase == other._kindCase &&
      (_kindCase != 6 || this.listValue == other.listValue);

  @$core.override
  $core.int get hashCode => $core.Object.hashAll(<$core.Object?>[
    (_kindCase == 1 ? _kind : null),
    (_kindCase == 2 ? _kind : null),
    (_kindCase == 3 ? _kind : null),
    (_kindCase == 4 ? _kind : null),
    (_kindCase == 5 ? _kind : null),
    (_kindCase == 6 ? _kind : null),
  ]);

  @$core.override
  $core.String toString() =>
      'Value(nullValue: ${(_kindCase == 1 ? _kind : null)}, numberValue: ${(_kindCase == 2 ? _kind : null)}, stringValue: ${(_kindCase == 3 ? _kind : null)}, boolValue: ${(_kindCase == 4 ? _kind : null)}, structValue: ${(_kindCase == 5 ? _kind : null)}, listValue: ${(_kindCase == 6 ? _kind : null)})';
}

/// message google.protobuf.ListValue
class ListValue implements $pb.DoxMessage {
  ListValue({$core.Iterable<Value>? values}) {
    if (values != null) this.values.addAll(values);
  }

  factory ListValue.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static ListValue $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(ListValue m) => $pb.Pb.toBytes(m);

  $core.List<Value>? _values;
  $core.List<Value> get values => _values ??= <Value>[];

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    $core.List<Value>? lvalues = _values;
    if (lvalues != null) {
      for (Value v in lvalues) {
        n += 1 + $pb.Pb.lengthDelimitedSize(v.wireSize);
      }
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    $core.List<Value>? lvalues = _values;
    if (lvalues != null) {
      for (Value v in lvalues) {
        out[at++] = 10;
        at = $pb.Pb.message(out, at, v, v.$cachedSize);
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static ListValue $read($pb.PbReader r, [ListValue? into]) {
    ListValue m = into ?? ListValue();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          (m._values ??= <Value>[]).add(Value.$readFrom(r));
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static ListValue $readFrom($pb.PbReader r, [ListValue? into]) {
    $core.int outer = r.enter();
    ListValue m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is ListValue && $pb.Pb.listEquals(_values, other._values);

  @$core.override
  $core.int get hashCode => $pb.Pb.listHash(_values).hashCode;

  @$core.override
  $core.String toString() => 'ListValue(values: ${_values})';
}
