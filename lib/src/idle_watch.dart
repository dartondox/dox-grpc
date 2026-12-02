import 'dart:async';

/// A call that the [IdleWatch] checks. Each one is a link of the watch
/// list, so adding and removing it makes no object.
abstract class IdleEntry {
  IdleEntry? _prev;
  IdleEntry? _next;
  IdleWatch? _watch;

  /// set on each message in or out, cleared by each check
  bool touched = false;

  /// No message for a whole check period. Runs in the root zone.
  void idleFired();
}

/// One periodic timer for all calls with the same idle timeout of an
/// isolate. A Timer for each call costs more than a small call: its
/// create reads the clock and its cancel sorts the timer heap.
///
/// Each check ends the calls with no message since the last check, and
/// clears the mark of the others. A call starts marked, so a quiet call
/// ends after one to two times the idle timeout.
class IdleWatch {
  IdleWatch._(this.idle);

  static final Map<Duration, IdleWatch> _all = <Duration, IdleWatch>{};

  /// the watch for [idle], made on first use
  static IdleWatch of(Duration idle) => _all[idle] ??= IdleWatch._(idle);

  final Duration idle;
  IdleEntry? _first;
  Timer? _timer;

  /// Starts to watch [entry].
  void add(IdleEntry entry) {
    if (entry._watch != null) return;
    entry
      .._watch = this
      ..touched = true
      .._prev = null
      .._next = _first;
    _first?._prev = entry;
    _first = entry;
    // the root zone: the timer outlives the zone of the first call
    _timer ??= Zone.root.createPeriodicTimer(idle, _check);
  }

  /// Stops to watch [entry]. Nothing happens when it is not watched.
  static void remove(IdleEntry entry) {
    IdleWatch? watch = entry._watch;
    if (watch == null) return;
    IdleEntry? prev = entry._prev;
    IdleEntry? next = entry._next;
    if (prev == null) {
      watch._first = next;
    } else {
      prev._next = next;
    }
    next?._prev = prev;
    entry
      .._watch = null
      .._prev = null
      .._next = null;
  }

  void _check(Timer timer) {
    if (_first == null) {
      // nothing to watch: no wake ups until the next call
      timer.cancel();
      _timer = null;
      return;
    }
    List<IdleEntry> quiet = <IdleEntry>[];
    for (IdleEntry? e = _first; e != null; e = e._next) {
      if (e.touched) {
        e.touched = false;
      } else {
        quiet.add(e);
      }
    }
    // after the walk: ending a call removes it from the list
    for (IdleEntry e in quiet) {
      remove(e);
      e.idleFired();
    }
  }
}
