import 'dart:convert';
import 'dart:typed_data';

import 'package:dox_convert/dox_utf8.dart';

/// A protobuf message that the Dox generator made: it knows its size and
/// writes its bytes in place. An answer frame is one buffer, with no
/// writer and no copy.
abstract interface class DoxMessage {
  /// The size on the wire, in bytes. It also keeps the sizes of the
  /// messages inside, for [writeTo]: call [writeTo] right after it, with
  /// no change in between.
  int get wireSize;

  /// Writes [wireSize] bytes into [out] at [at]. Gives the end.
  int writeTo(Uint8List out, int at);
}

/// The bad bytes of a message
class PbFormatException extends FormatException {
  const PbFormatException(super.message);
}

/// Sizes and writes of protobuf wire values. The generated code calls
/// these: each write puts its value into `out` at `at` and gives the end.
abstract final class Pb {
  // ---- sizes ----

  /// the size of [v] as a varint. A negative value takes 10 bytes.
  static int varintSize(int v) {
    if (v < 0) return 10;
    if (v < 0x80) return 1;
    if (v < 0x4000) return 2;
    if (v < 0x200000) return 3;
    if (v < 0x10000000) return 4;
    int n = 5;
    v >>= 35;
    while (v != 0) {
      v >>= 7;
      n++;
    }
    return n;
  }

  /// zigzag: small negative numbers stay small (sint32, sint64)
  static int zigzag(int v) => (v << 1) ^ (v >> 63);

  static int unzigzag(int v) => (v >>> 1) ^ -(v & 1);

  /// From this length, [DoxUtf8] is faster than the loops here, also with
  /// the copy of its bytes into the message. Shorter text stays with the
  /// loops: a faster way for ASCII made other short text up to 15% slower.
  static const int _long = 64;

  /// The text of the last [utf8Size] and its bytes, for the [string] after
  /// it. [string] lets go of them.
  static String? _text;
  static Uint8List _textBytes = _none;
  static final Uint8List _none = Uint8List(0);

  @pragma('vm:never-inline')
  static Uint8List _encoded(String s) {
    if (identical(s, _text)) return _textBytes;
    // Encode first: when it throws (no memory), the slot must not have this
    // text with the bytes of another one.
    Uint8List bytes = DoxUtf8.encode(s);
    _text = s;
    return _textBytes = bytes;
  }

  /// the UTF-8 size of [s]. A lone surrogate counts as
  /// U+FFFD (3 bytes), like `utf8.encode`.
  static int utf8Size(String s) {
    int n = s.length;
    if (n >= _long) return _encoded(s).length;
    int size = n;
    for (int i = 0; i < n; i++) {
      int c = s.codeUnitAt(i);
      if (c < 0x80) continue;
      if (c < 0x800) {
        size += 1;
      } else if (c >= 0xD800 && c <= 0xDBFF && i + 1 < n) {
        int d = s.codeUnitAt(i + 1);
        if (d >= 0xDC00 && d <= 0xDFFF) {
          // a pair: 2 code units, 4 bytes
          size += 2;
          i++;
        } else {
          size += 2;
        }
      } else {
        size += 2;
      }
    }
    return size;
  }

  /// the size of a length and [length] bytes
  static int lengthDelimitedSize(int length) => varintSize(length) + length;

  // ---- writes ----

  static int varint(Uint8List out, int at, int v) {
    if (v >= 0 && v < 0x80) {
      out[at] = v;
      return at + 1;
    }
    // a negative value: all 64 bits, 10 bytes
    while (v < 0 || v >= 0x80) {
      out[at++] = (v & 0x7f) | 0x80;
      v >>>= 7;
    }
    out[at] = v;
    return at + 1;
  }

  /// int32 and enum: a negative value is sign-extended to 64 bits
  static int int32(Uint8List out, int at, int v) => varint(out, at, v);

  static int fixed32(Uint8List out, int at, int v) {
    out[at] = v;
    out[at + 1] = v >> 8;
    out[at + 2] = v >> 16;
    out[at + 3] = v >> 24;
    return at + 4;
  }

  static int fixed64(Uint8List out, int at, int v) {
    fixed32(out, at, v);
    return fixed32(out, at + 4, v >> 32);
  }

  static final ByteData _scratch = ByteData(8);

  static int float(Uint8List out, int at, double v) {
    _scratch.setFloat32(0, v, Endian.little);
    out[at] = _scratch.getUint8(0);
    out[at + 1] = _scratch.getUint8(1);
    out[at + 2] = _scratch.getUint8(2);
    out[at + 3] = _scratch.getUint8(3);
    return at + 4;
  }

  static int double_(Uint8List out, int at, double v) {
    _scratch.setFloat64(0, v, Endian.little);
    return fixed64(out, at, _scratch.getInt64(0, Endian.little));
  }

  @pragma('vm:never-inline')
  static int _putLong(Uint8List out, int at, String s, int size) {
    out.setRange(at, at + size, _encoded(s));
    _text = null;
    _textBytes = _none;
    return at + size;
  }

  /// the length (from [utf8Size]) and the UTF-8 bytes of [s]
  static int string(Uint8List out, int at, String s, int size) {
    at = varint(out, at, size);
    int n = s.length;
    if (n >= _long) return _putLong(out, at, s, size);
    for (int i = 0; i < n; i++) {
      int c = s.codeUnitAt(i);
      if (c < 0x80) {
        out[at++] = c;
      } else if (c < 0x800) {
        out[at++] = 0xC0 | (c >> 6);
        out[at++] = 0x80 | (c & 0x3f);
      } else {
        if (c >= 0xD800 && c <= 0xDFFF) {
          int d = i + 1 < n ? s.codeUnitAt(i + 1) : 0;
          if (c <= 0xDBFF && d >= 0xDC00 && d <= 0xDFFF) {
            int cp = 0x10000 + ((c - 0xD800) << 10) + (d - 0xDC00);
            out[at++] = 0xF0 | (cp >> 18);
            out[at++] = 0x80 | ((cp >> 12) & 0x3f);
            out[at++] = 0x80 | ((cp >> 6) & 0x3f);
            out[at++] = 0x80 | (cp & 0x3f);
            i++;
            continue;
          }
          c = 0xFFFD;
        }
        out[at++] = 0xE0 | (c >> 12);
        out[at++] = 0x80 | ((c >> 6) & 0x3f);
        out[at++] = 0x80 | (c & 0x3f);
      }
    }
    return at;
  }

  /// the length and [bytes]
  static int bytes(Uint8List out, int at, List<int> bytes) {
    at = varint(out, at, bytes.length);
    out.setRange(at, at + bytes.length, bytes);
    return at + bytes.length;
  }

  /// the length (from [DoxMessage.wireSize]) and [m]
  static int message(Uint8List out, int at, DoxMessage m, int size) {
    at = varint(out, at, size);
    return m.writeTo(out, at);
  }

  /// [m] as its own list of bytes
  static Uint8List toBytes(DoxMessage m) {
    Uint8List out = Uint8List(m.wireSize);
    m.writeTo(out, 0);
    return out;
  }

  // ---- for == of the generated messages ----

  /// the same items in the same order. null is an empty list.
  static bool listEquals(List<Object?>? a, List<Object?>? b) {
    int n = a?.length ?? 0;
    if (n != (b?.length ?? 0)) return false;
    for (int i = 0; i < n; i++) {
      Object? x = a![i];
      Object? y = b![i];
      if (x is List<int> && y is List<int>) {
        if (!listEquals(x, y)) return false;
      } else if (x != y) {
        return false;
      }
    }
    return true;
  }

  /// the same keys and values. null is an empty map.
  static bool mapEquals(Map<Object?, Object?>? a, Map<Object?, Object?>? b) {
    int n = a?.length ?? 0;
    if (n != (b?.length ?? 0)) return false;
    if (n == 0) return true;
    for (Object? key in a!.keys) {
      if (!b!.containsKey(key)) return false;
      Object? x = a[key];
      Object? y = b[key];
      if (x is List<int> && y is List<int>) {
        if (!listEquals(x, y)) return false;
      } else if (x != y) {
        return false;
      }
    }
    return true;
  }

  /// a hash of [list] that matches [listEquals]
  static int listHash(List<Object?>? list) {
    if (list == null || list.isEmpty) return 0;
    int h = 0;
    for (Object? item in list) {
      h = Object.hash(h, item is List<int> ? Object.hashAll(item) : item);
    }
    return h;
  }

  /// a hash of [map] that matches [mapEquals]
  static int mapHash(Map<Object?, Object?>? map) {
    if (map == null || map.isEmpty) return 0;
    int h = 0;
    for (Object? key in map.keys) {
      Object? value = map[key];
      h ^= Object.hash(key, value is List<int> ? Object.hashAll(value) : value);
    }
    return h;
  }
}

/// Reads protobuf wire values from a list of bytes. The generated code
/// calls these.
final class PbReader {
  PbReader(List<int> bytes)
    : _b = bytes is Uint8List ? bytes : Uint8List.fromList(bytes),
      end = bytes.length;

  final Uint8List _b;

  /// From this size, [DoxUtf8] reads a text faster than the SDK.
  static const int _long = 64;

  /// where the next read starts
  int at = 0;

  /// where the current message ends
  int end;

  /// how many messages (and groups) deep the read is
  int _depth = 0;

  /// the most messages inside messages, like protoc: deeper input is an
  /// attack on the stack
  static const int maxDepth = 100;

  bool get more => at < end;

  int _byte() {
    if (at >= end) throw const PbFormatException('The message is cut');
    return _b[at++];
  }

  /// the field number and the wire type, as one number
  int tag() {
    int t = varint();
    if (t >>> 3 == 0) throw const PbFormatException('Field number 0');
    return t;
  }

  int varint() {
    int b = _byte();
    if (b < 0x80) return b;
    int v = b & 0x7f;
    int shift = 7;
    while (true) {
      b = _byte();
      if (shift == 63) {
        // the 10th byte: only its low bit fits in 64 bits
        if (b > 1) throw const PbFormatException('Bad varint');
        return v | (b << 63);
      }
      v |= (b & 0x7f) << shift;
      if (b < 0x80) return v;
      shift += 7;
    }
  }

  int int32() => varint().toSigned(32);

  int uint32() => varint().toUnsigned(32);

  int sint32() => Pb.unzigzag(varint().toUnsigned(32)).toSigned(32);

  int sint64() => Pb.unzigzag(varint());

  bool boolean() => varint() != 0;

  int fixed32() {
    if (end - at < 4) throw const PbFormatException('The message is cut');
    int v = _b[at] | _b[at + 1] << 8 | _b[at + 2] << 16 | _b[at + 3] << 24;
    at += 4;
    return v;
  }

  int sfixed32() => fixed32().toSigned(32);

  int fixed64() {
    int lo = fixed32();
    return lo | fixed32() << 32;
  }

  static final ByteData _scratch = ByteData(8);

  double float() {
    _scratch.setUint32(0, fixed32(), Endian.little);
    return _scratch.getFloat32(0, Endian.little);
  }

  double double_() {
    _scratch.setInt64(0, fixed64(), Endian.little);
    return _scratch.getFloat64(0, Endian.little);
  }

  /// the length of a length-delimited value, checked
  int _length() {
    int n = varint();
    if (n < 0 || n > end - at) {
      throw const PbFormatException('The message is cut');
    }
    return n;
  }

  String string() {
    int n = _length();
    int from = at;
    at += n;
    try {
      return n < _long
          ? const Utf8Decoder().convert(_b, from, at)
          : DoxUtf8.decode(Uint8List.sublistView(_b, from, at));
    } on FormatException {
      throw const PbFormatException('A string is not UTF-8');
    }
  }

  /// a copy: the value does not hold the whole request
  Uint8List bytes() {
    int n = _length();
    Uint8List out = Uint8List.fromList(Uint8List.sublistView(_b, at, at + n));
    at += n;
    return out;
  }

  /// Starts a length-delimited value (a message, a packed list, a map
  /// entry): [end] is its end now. Give the result to [leave].
  int enter() {
    int n = _length();
    if (++_depth > maxDepth) {
      throw const PbFormatException('The message is too deep');
    }
    int outer = end;
    end = at + n;
    return outer;
  }

  /// Ends the value of [enter]: [outer] is the end it gave
  void leave(int outer) {
    if (at != end) throw const PbFormatException('Bad length');
    _depth--;
    end = outer;
  }

  /// skips the value of a field this code does not know
  void skip(int tag) {
    switch (tag & 7) {
      case 0:
        varint();
      case 1:
        _skipBytes(8);
      case 2:
        _skipBytes(_length());
      case 3:
        // a group (proto2): skip up to its end tag
        int field = tag >>> 3;
        if (++_depth > maxDepth) {
          throw const PbFormatException('The message is too deep');
        }
        while (true) {
          int t = this.tag();
          if (t & 7 == 4) {
            if (t >>> 3 != field) throw const PbFormatException('Bad group');
            _depth--;
            return;
          }
          skip(t);
        }
      case 5:
        _skipBytes(4);
      default:
        throw PbFormatException('Bad wire type ${tag & 7}');
    }
  }

  void _skipBytes(int n) {
    if (end - at < n) throw const PbFormatException('The message is cut');
    at += n;
  }
}
