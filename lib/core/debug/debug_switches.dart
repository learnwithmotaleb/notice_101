import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switches.g.dart';

/// The brief's "small debug switch": arm one of these and the next load or
/// save fails exactly once. There are no random errors anywhere else.
///
/// It is a [ChangeNotifier] so the debug sheet can show the current state,
/// and plain Dart so the mock API can consume it without knowing about UI.
class DebugSwitches extends ChangeNotifier {
  bool _failNextLoad = false;
  bool _failNextSave = false;

  bool get failNextLoad => _failNextLoad;
  bool get failNextSave => _failNextSave;

  set failNextLoad(bool value) {
    _failNextLoad = value;
    notifyListeners();
  }

  set failNextSave(bool value) {
    _failNextSave = value;
    notifyListeners();
  }

  /// Returns true once if a load failure was armed, then disarms it.
  bool consumeLoadFailure() {
    if (!_failNextLoad) return false;
    failNextLoad = false;
    return true;
  }

  /// Returns true once if a save failure was armed, then disarms it.
  bool consumeSaveFailure() {
    if (!_failNextSave) return false;
    failNextSave = false;
    return true;
  }
}

@Riverpod(keepAlive: true)
DebugSwitches debugSwitches(Ref ref) {
  final switches = DebugSwitches();
  ref.onDispose(switches.dispose);
  return switches;
}
