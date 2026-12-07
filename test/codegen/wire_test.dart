import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:protobuf/protobuf.dart' show GeneratedMessage;
import 'package:test/test.dart';

import 'dox/all_types.pb.dart' as dox;
import 'dox/legacy.pb.dart' as dox2;
import 'reference/all_types.pb.dart' as ref;
import 'reference/legacy.pb.dart' as ref2;
import 'reference/other.pb.dart' as refo;

/// [message] (protoc code) read by the Dox code and written again gives
/// the same bytes as protoc.
void same<T>(
  GeneratedMessage message,
  T Function(List<int>) decode,
  Uint8List Function(T) encode,
) {
  Uint8List bytes = message.writeToBuffer();
  T ours = decode(bytes);
  Uint8List again = encode(ours);
  expect(again, bytes, reason: '$ours');
}

void main() {
  ref.Scalars fullScalars() => ref.Scalars(
    fDouble: -1.25,
    fFloat: 3.5,
    fInt32: -42,
    fInt64: Int64.parseInt('-9000000000'),
    fUint32: 4294967295,
    fUint64: Int64.parseHex('ffffffffffffffff'),
    fSint32: -2147483648,
    fSint64: Int64.parseInt('-9223372036854775808'),
    fFixed32: 4294967295,
    fFixed64: Int64.parseHex('8000000000000001'),
    fSfixed32: -7,
    fSfixed64: Int64(-8),
    fBool: true,
    fString: 'héllo 😀 \u{7ff} \u{800}',
    fBytes: <int>[0, 255, 7],
    fEnum: ref.Color.GREEN,
    bigNumberField: 9,
  );

  test('scalars: all set, and all at their limits', () {
    same(fullScalars(), dox.Scalars.fromBuffer, _bytes);
    same(
      ref.Scalars(fInt32: 2147483647, fFloat: -0.0),
      dox.Scalars.fromBuffer,
      _bytes,
    );
  });

  test('scalars: an empty message is no bytes', () {
    same(ref.Scalars(), dox.Scalars.fromBuffer, _bytes);
    expect(dox.Scalars().writeToBuffer(), isEmpty);
  });

  test('the values are the right Dart values', () {
    dox.Scalars m = dox.Scalars.fromBuffer(fullScalars().writeToBuffer());
    expect(m.fInt32, -42);
    expect(m.fInt64, -9000000000);
    expect(m.fUint32, 4294967295);
    expect(m.fUint64, -1); // 2^64 - 1 as a signed 64-bit int
    expect(m.fSint32, -2147483648);
    expect(m.fSfixed32, -7);
    expect(m.fString, 'héllo 😀 \u{7ff} \u{800}');
    expect(m.fBytes, <int>[0, 255, 7]);
    expect(m.fEnum, dox.Color.GREEN);
    expect(m.fEnum.name, 'GREEN');
  });

  test('optional fields keep presence, also at the zero value', () {
    same(
      ref.Optionals(
        oInt32: 0,
        oString: '',
        oBool: false,
        oEnum: ref.Color.COLOR_UNSET,
        oBytes: <int>[],
      ),
      dox.Optionals.fromBuffer,
      _bytes,
    );
    dox.Optionals m = dox.Optionals(oInt32: 0);
    expect(m.hasOInt32(), isTrue);
    expect(m.hasOString(), isFalse);
    m.clearOInt32();
    expect(m.writeToBuffer(), isEmpty);
  });

  test('repeated: packed, unpacked, strings, bytes, messages', () {
    same(
      ref.Repeats(
        rInt32: <int>[1, -1, 300],
        rSint64: <Int64>[Int64(-1), Int64(1)],
        rDouble: <double>[0.5, -2],
        rFixed32: <int>[1, 2],
        rBool: <bool>[true, false],
        rEnum: <ref.Color>[ref.Color.RED, ref.Color.GREEN],
        rString: <String>['a', '', 'ü'],
        rBytes: <List<int>>[
          <int>[],
          <int>[1],
        ],
        rMessage: <ref.Scalars>[fullScalars(), ref.Scalars()],
        rUnpacked: <int>[5, 6],
      ),
      dox.Repeats.fromBuffer,
      _bytes,
    );
  });

  test('repeated: a reader takes packed and unpacked forms', () {
    // field 1 (packed in proto3) sent unpacked: tag 8, then the value
    dox.Repeats m = dox.Repeats.fromBuffer(<int>[8, 1, 8, 2]);
    expect(m.rInt32, <int>[1, 2]);
    // field 10 (unpacked) sent packed: tag 82, length 2
    m = dox.Repeats.fromBuffer(<int>[82, 2, 3, 4]);
    expect(m.rUnpacked, <int>[3, 4]);
  });

  test('maps', () {
    same(
      ref.Maps(
        mStringInt: <String, int>{'a': 1, '': 0, 'z': -5}.entries,
        mIntString: <Int64, String>{Int64(7): 'seven', Int64(-1): ''}.entries,
        mBoolMessage: <bool, ref.Scalars>{
          true: fullScalars(),
          false: ref.Scalars(),
        }.entries,
        mSintEnum: <int, ref.Color>{-3: ref.Color.GREEN}.entries,
        mStringBytes: <String, List<int>>{
          'k': <int>[1, 2],
        }.entries,
      ),
      dox.Maps.fromBuffer,
      _bytes,
    );
  });

  test('nested messages, oneof and a message from another file', () {
    ref.Outer_Inner inner = ref.Outer_Inner(
      name: 'in',
      kind: ref.Outer_Inner_Kind.ONE,
      child: ref.Outer_Inner(name: 'deep'),
    );
    for (ref.Outer m in <ref.Outer>[
      ref.Outer(
        inner: inner,
        inners: <ref.Outer_Inner>[inner, ref.Outer_Inner()],
        cText: 'pick',
      ),
      ref.Outer(cNumber: 0),
      ref.Outer(cInner: inner),
      ref.Outer(cBytes: <int>[9]),
      ref.Outer(
        other: refo.Other(note: 'n', ids: <Int64>[Int64(1)]),
        otherFull: refo.Other(),
      ),
    ]) {
      same(m, dox.Outer.fromBuffer, _bytes);
    }
    dox.Outer o = dox.Outer.fromBuffer(ref.Outer(cNumber: 3).writeToBuffer());
    expect(o.whichChoice(), dox.Outer_Choice.cNumber);
    o.cText = 'now text';
    expect(o.whichChoice(), dox.Outer_Choice.cText);
    expect(o.cNumber, 0);
  });

  test('a negative enum: 10 bytes (the spec), protoc Dart reads it', () {
    // the protobuf package writes 5 bytes; both sides read both
    ref.Scalars r = ref.Scalars(fEnum: ref.Color.NEGATIVE);
    dox.Scalars m = dox.Scalars.fromBuffer(r.writeToBuffer());
    expect(m.fEnum, dox.Color.NEGATIVE);
    Uint8List ours = m.writeToBuffer();
    expect(ours, hasLength(12));
    expect(ref.Scalars.fromBuffer(ours), r);
    dox.Repeats list = dox.Repeats(rEnum: <dox.Color>[dox.Color.NEGATIVE]);
    expect(ref.Repeats.fromBuffer(list.writeToBuffer()).rEnum, <ref.Color>[
      ref.Color.NEGATIVE,
    ]);
  });

  test('unknown fields are skipped', () {
    // field 99 (varint), field 98 (length 2), then field 3 (int32 = 5)
    dox.Scalars m = dox.Scalars.fromBuffer(<int>[
      0x98,
      0x06,
      1,
      0x92,
      0x06,
      2,
      0,
      0,
      24,
      5,
    ]);
    expect(m.fInt32, 5);
  });

  test('bad bytes throw a FormatException', () {
    expect(
      () => dox.Scalars.fromBuffer(<int>[0x72, 5, 1]),
      throwsFormatException,
    );
    expect(() => dox.Scalars.fromBuffer(<int>[0x08]), throwsFormatException);
    expect(() => dox.Scalars.fromBuffer(<int>[0]), throwsFormatException);
  });

  test('equality, hashCode and toString', () {
    dox.Scalars a = dox.Scalars.fromBuffer(fullScalars().writeToBuffer());
    dox.Scalars b = dox.Scalars.fromBuffer(fullScalars().writeToBuffer());
    expect(a, b);
    expect(a.hashCode, b.hashCode);
    b.fBytes = <int>[0, 255, 8];
    expect(a == b, isFalse);
    expect('${dox.Scalars(fInt32: 3)}', contains('fInt32: 3'));
  });

  test('proto2: presence, defaults, unpacked repeats', () {
    same(
      ref2.Legacy(
        count: 0,
        name: 'n',
        level: ref2.Level.HIGH,
        values: <int>[1, 2],
        packedValues: <int>[3, 4],
        flag: false,
      ),
      dox2.Legacy.fromBuffer,
      _bytes2,
    );
    dox2.Legacy empty = dox2.Legacy();
    expect(empty.count, 7);
    expect(empty.ratio, 1.5);
    expect(empty.quote, r"it's $5");
    expect(empty.flag, isTrue);
    expect(empty.level, dox2.Level.LOW);
    expect(empty.hasCount(), isFalse);
    expect(empty.writeToBuffer(), isEmpty);
  });
}

Uint8List _bytes(Object m) => switch (m) {
  dox.Scalars m => m.writeToBuffer(),
  dox.Optionals m => m.writeToBuffer(),
  dox.Repeats m => m.writeToBuffer(),
  dox.Maps m => m.writeToBuffer(),
  dox.Outer m => m.writeToBuffer(),
  _ => throw ArgumentError('$m'),
};

Uint8List _bytes2(dox2.Legacy m) => m.writeToBuffer();
