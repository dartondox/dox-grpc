import 'dart:typed_data';

import 'package:dox_grpc/dox_grpc.dart';
import 'package:test/test.dart';

import 'dox/clash3.pb.dart';
import 'dox/edge.pb.dart';

void main() {
  test('fields with the names of generated locals: proto3', () {
    Clash3 a = Clash3(
      n: 5,
      at: 1,
      out: 'o',
      other: 2,
      encode: 3,
      bytes: <int>[9],
      into: 4,
    );
    Clash3 b = Clash3.fromBuffer(a.writeToBuffer());
    expect(b.n, 5);
    expect(b.at, 1);
    expect(b.out, 'o');
    expect(b.other, 2);
    expect(b.encode, 3);
    expect(b.bytes, <int>[9]);
    expect(b.into, 4);
    expect(b, a);
    expect(b.hashCode, a.hashCode);
    expect(Clash3(other: 1) == Clash3(other: 2), isFalse);
    // field 1 = 5, field 2 = 1: tag, value, tag, value
    expect(Clash3(n: 5, at: 1).writeToBuffer(), <int>[8, 5, 16, 1]);
  });

  test('fields with the names of generated locals: proto2', () {
    Clash a = Clash(
      n: 5,
      at: 1,
      out: 'o',
      other: 2,
      encode: 3,
      decode: 4,
      tag: 6,
      m: Clash(n: 1),
      r: <int>[7],
    );
    Clash b = Clash.fromBuffer(a.writeToBuffer());
    expect(b, a);
    expect(b.m.n, 1);
    expect(b.decode, 4);
    expect(b.tag, 6);
  });

  test('a message field that comes twice is merged', () {
    List<int> first = Wrap(
      a: Plain3(text: 'x'),
      list: <int>[1],
      b: Plain3(text: 'y'),
    ).writeToBuffer();
    List<int> second = Wrap(
      a: Plain3(),
      list: <int>[2],
      b: Plain3(),
    ).writeToBuffer();
    Wrap w = Wrap.fromBuffer(<int>[...first, ...second]);
    expect(w.a.text, 'x');
    expect(w.b.text, 'y');
    expect(w.list, <int>[1, 2]);
    // another member of the oneof in between: no merge
    List<int> c = Wrap(c: 3).writeToBuffer();
    expect(
      Wrap.fromBuffer(<int>[...first, ...c, ...second]).b.hasText(),
      isFalse,
    );
  });

  test('proto2 defaults: escapes, octal, hex and exponents', () {
    Defaults d = Defaults();
    expect(d.text, "a\nb\t'c' AA\u0000 \$x");
    expect(d.octal, 8);
    expect(d.hex, -16);
    expect(d.big, 100000.0);
    expect(d.small, -2.5e-3);
    expect(d.min, -9223372036854775808);
    expect(d.max, -1); // all 64 bits
    expect(d.dot, 5.0);
    expect(d.raw, <int>[0x61, 1, 0xff]);
    expect(d.uni, 'ü😀');
  });

  test('names of generated methods and enum members get a _', () {
    Methods m = Methods(x: 1, hasX_: 2, clearX_: 3, ensureY_: 4, values: 5);
    Methods b = Methods.fromBuffer(m.writeToBuffer());
    expect(b.hasX(), isTrue);
    expect(b.hasX_, 2);
    expect(b.clearX_, 3);
    expect(b.ensureY_, 4);
    expect(b.whichPick(), Methods_Pick.values_);
    expect(b.member, Member.value_);
    expect(Member.valueOf(0), Member.values_);
    expect(Member.values, hasLength(4));
  });

  test('deep input is a PbFormatException, not a stack overflow', () {
    // field 8 (m) inside field 8, 200 deep
    List<int> bytes = <int>[];
    for (int i = 0; i < 200; i++) {
      bytes = <int>[0x42, ...Pb.toBytes(_Raw(bytes)).sublist(0)];
    }
    expect(() => Clash.fromBuffer(bytes), throwsA(isA<PbFormatException>()));
    // start-group tags, 200 deep
    List<int> groups = <int>[for (int i = 0; i < 200; i++) 0x53];
    expect(() => Clash.fromBuffer(groups), throwsA(isA<PbFormatException>()));
  });

  test('a string that is not UTF-8 is a PbFormatException', () {
    expect(
      () => Plain3.fromBuffer(<int>[10, 1, 0xff]),
      throwsA(isA<PbFormatException>()),
    );
  });
}

/// [bytes] with their length in front
class _Raw implements DoxMessage {
  _Raw(this.bytes);

  final List<int> bytes;

  @override
  int get wireSize => Pb.lengthDelimitedSize(bytes.length);

  @override
  int writeTo(Uint8List out, int at) => Pb.bytes(out, at, bytes);
}
