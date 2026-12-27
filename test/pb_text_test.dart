import 'dart:convert';
import 'dart:typed_data';

import 'package:dox_grpc/src/pb/pb.dart';
import 'package:test/test.dart';

Uint8List _write(List<String> texts) {
  int size = 0;
  for (String s in texts) {
    size += Pb.lengthDelimitedSize(Pb.utf8Size(s));
  }
  Uint8List out = Uint8List(size);
  int at = 0;
  for (String s in texts) {
    at = Pb.string(out, at, s, Pb.utf8Size(s));
  }
  expect(at, size);
  return out;
}

void main() {
  // each side of the length where the text goes to DoxUtf8
  const List<int> lengths = <int>[0, 1, 62, 63, 64, 65, 66, 300, 5000];
  const List<String> units = <String>['a', 'é', '高', '🎉', 'ab é高🎉', '\uD800'];

  test('text has the bytes of utf8.encode, and comes back', () {
    for (String unit in units) {
      for (int length in lengths) {
        // the cut can leave half of a surrogate pair at the end
        String text = (unit * length).substring(0, length);
        Uint8List bytes = _write(<String>[text]);
        PbReader r = PbReader(bytes);
        expect(r.varint(), utf8.encode(text).length);
        expect(bytes.sublist(r.at), utf8.encode(text));
        expect(
          PbReader(bytes).string(),
          utf8.decode(utf8.encode(text)),
          reason: '$unit $length',
        );
      }
    }
  });

  test('many texts in one message do not mix', () {
    List<String> texts = <String>[
      for (String unit in units.take(5))
        for (int n in <int>[3, 70, 70, 200]) unit * n,
    ];
    PbReader r = PbReader(_write(texts));
    for (String text in texts) {
      expect(r.string(), text);
    }
    expect(r.more, isFalse);
  });

  test('a size with no write after it does no harm', () {
    String a = 'é' * 100;
    Pb.utf8Size(a);
    expect(PbReader(_write(<String>['高' * 100])).string(), '高' * 100);
    expect(PbReader(_write(<String>[a])).string(), a);
  });

  test('bad UTF-8 is a PbFormatException at each size', () {
    for (int n in <int>[1, 63, 64, 65, 300]) {
      Uint8List bytes = _write(<String>['a' * n]);
      bytes[bytes.length - 1] = 0xFF;
      expect(
        () => PbReader(bytes).string(),
        throwsA(isA<PbFormatException>()),
        reason: '$n',
      );
    }
  });
}
