import 'package:dox_grpc/src/idle_watch.dart';
import 'package:test/test.dart';

/// the period of the watches of these tests: short, but far over the
/// jitter of a busy machine
const Duration period = Duration(milliseconds: 100);

Future<void> after(double periods) => Future<void>.delayed(period * periods);

class Entry extends IdleEntry {
  int fired = 0;

  @override
  void idleFired() => fired++;
}

void main() {
  late IdleWatch watch;

  // a new duration for each test: the watches are kept by duration
  int n = 0;
  setUp(() => watch = IdleWatch.of(period + Duration(microseconds: ++n)));

  test('a quiet entry fires after one to two periods, once', () async {
    Entry e = Entry();
    watch.add(e);
    await after(0.5);
    expect(e.fired, 0);
    await after(2);
    expect(e.fired, 1);
    await after(2);
    expect(e.fired, 1, reason: 'it was removed when it fired');
  });

  test('a touched entry does not fire in that check', () async {
    Entry e = Entry();
    watch.add(e);
    // the first check clears the mark of the new entry
    await after(1.5);
    expect(e.fired, 0);
    e.touched = true;
    // the second check clears the touch
    await after(1);
    expect(e.fired, 0);
    // quiet since: the third check fires
    await after(1);
    expect(e.fired, 1);
  });

  test('a removed entry never fires', () async {
    Entry e = Entry();
    watch.add(e);
    IdleWatch.remove(e);
    await after(3);
    expect(e.fired, 0);
  });

  test('remove of an entry that is not watched does nothing', () async {
    Entry a = Entry();
    Entry b = Entry();
    IdleWatch.remove(a);
    watch.add(b);
    IdleWatch.remove(a);
    IdleWatch.remove(a);
    await after(2.5);
    expect(a.fired, 0);
    expect(b.fired, 1);
  });

  test('the timer stops with no entries and starts at the next add', () async {
    Entry a = Entry();
    watch.add(a);
    IdleWatch.remove(a);
    // the next check sees the empty list and stops the timer
    await after(2.5);
    Entry b = Entry();
    watch.add(b);
    await after(0.5);
    expect(b.fired, 0);
    await after(2);
    expect(b.fired, 1);
    expect(a.fired, 0);
  });

  test('an entry added twice is in the list once', () async {
    Entry e = Entry();
    watch
      ..add(e)
      ..add(e);
    await after(2.5);
    expect(e.fired, 1);
    // added again after it fired: watched again
    watch.add(e);
    IdleWatch.remove(e);
    await after(2.5);
    expect(e.fired, 1);
  });

  test('several quiet entries all fire in one check', () async {
    List<Entry> all = <Entry>[for (int i = 0; i < 5; i++) Entry()];
    all.forEach(watch.add);
    await after(2.5);
    expect(all.map((Entry e) => e.fired), everyElement(1));
  });

  test('an entry that ends another one in its callback is safe', () async {
    Entry b = Entry();
    Entry a = _Ender(b);
    watch
      ..add(a)
      ..add(b);
    await after(2.5);
    expect(a.fired, 1);
    // b was quiet in the same check: it fired too, once
    expect(b.fired, 1);
  });
}

/// ends [other] when it fires, like a call that ends a sibling
class _Ender extends Entry {
  _Ender(this.other);

  final Entry other;

  @override
  void idleFired() {
    super.idleFired();
    IdleWatch.remove(other);
  }
}
