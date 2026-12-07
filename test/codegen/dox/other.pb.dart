// Made by dox_grpc from other.proto. Do not edit: run build_runner.
// ignore_for_file: type=lint, unused_import, unused_element

import 'dart:typed_data' as $typed;

import 'package:dox_grpc/dox_grpc.dart' as $pb;

import 'other.pbenum.dart';

export 'other.pbenum.dart';

import 'dart:core' as $core;

/// message dox.codegen.other.Other
class Other implements $pb.DoxMessage {
  Other({$core.String? note, $core.Iterable<$core.int>? ids}) {
    if (note != null) this.note = note;
    if (ids != null) this.ids.addAll(ids);
  }

  factory Other.fromBuffer($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  static Other $decode($core.List<$core.int> bytes) =>
      $read($pb.PbReader(bytes));

  /// for a service method: [m] as bytes
  static $core.List<$core.int> $encode(Other m) => $pb.Pb.toBytes(m);

  $core.String note = '';

  $core.List<$core.int>? _ids;
  $core.List<$core.int> get ids => _ids ??= <$core.int>[];

  /// the bytes of the packed values, from [wireSize]
  $core.int _idsPacked = 0;

  /// the size of the last [wireSize], for an outer message
  $core.int $cachedSize = 0;

  @$core.override
  $core.int get wireSize {
    $core.int n = 0;
    if (this.note.isNotEmpty)
      n += 1 + $pb.Pb.lengthDelimitedSize($pb.Pb.utf8Size(this.note));
    $core.List<$core.int>? lids = _ids;
    if (lids != null && lids.isNotEmpty) {
      $core.int d = 0;
      for ($core.int v in lids) {
        d += $pb.Pb.varintSize(v);
      }
      _idsPacked = d;
      n += 1 + $pb.Pb.lengthDelimitedSize(_idsPacked);
    }
    return $cachedSize = n;
  }

  @$core.override
  $core.int writeTo($typed.Uint8List out, $core.int at) {
    if (this.note.isNotEmpty) {
      out[at++] = 10;
      at = $pb.Pb.string(out, at, this.note, $pb.Pb.utf8Size(this.note));
    }
    $core.List<$core.int>? lids = _ids;
    if (lids != null && lids.isNotEmpty) {
      out[at++] = 18;
      at = $pb.Pb.varint(out, at, _idsPacked);
      for ($core.int v in lids) {
        at = $pb.Pb.varint(out, at, v);
      }
    }
    return at;
  }

  /// the message as bytes, like protoc
  $typed.Uint8List writeToBuffer() => $pb.Pb.toBytes(this);

  /// reads into [into] (a new one by default): a message field that
  /// comes again merges into the one before, like protoc
  static Other $read($pb.PbReader r, [Other? into]) {
    Other m = into ?? Other();
    while (r.more) {
      $core.int tag = r.tag();
      switch (tag) {
        case 10:
          m.note = r.string();
        case 16:
          (m._ids ??= <$core.int>[]).add(r.varint());
        case 18:
          $core.int outer = r.enter();
          $core.List<$core.int> into = m._ids ??= <$core.int>[];
          while (r.more) {
            into.add(r.varint());
          }
          r.leave(outer);
        default:
          r.skip(tag);
      }
    }
    return m;
  }

  /// reads a message inside another one: its length, then it
  static Other $readFrom($pb.PbReader r, [Other? into]) {
    $core.int outer = r.enter();
    Other m = $read(r, into);
    r.leave(outer);
    return m;
  }

  @$core.override
  $core.bool operator ==($core.Object other) =>
      other is Other &&
      this.note == other.note &&
      $pb.Pb.listEquals(_ids, other._ids);

  @$core.override
  $core.int get hashCode =>
      $core.Object.hashAll(<$core.Object?>[this.note, $pb.Pb.listHash(_ids)]);

  @$core.override
  $core.String toString() => 'Other(note: ${this.note}, ids: ${_ids})';
}
