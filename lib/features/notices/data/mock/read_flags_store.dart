import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Saves read flags on the device so they survive an app restart.
///
/// Stored as one JSON map under a single key: `{"n_001": true, ...}`.
class ReadFlagsStore {
  ReadFlagsStore(this._prefs);

  static const storageKey = 'notice_read_flags';

  final SharedPreferences _prefs;

  Map<String, bool> load() {
    final raw = _prefs.getString(storageKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((id, value) => MapEntry(id, value == true));
    } on FormatException {
      return {}; // Corrupt data: start again from the seed file.
    }
  }

  Future<void> save(Map<String, bool> flags) =>
      _prefs.setString(storageKey, jsonEncode(flags));
}
