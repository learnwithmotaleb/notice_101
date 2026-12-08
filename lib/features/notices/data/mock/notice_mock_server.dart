import 'dart:convert';

import 'read_flags_store.dart';

/// Thrown when a POST names a notice id that does not exist.
class MockNotFoundException implements Exception {
  const MockNotFoundException(this.id);
  final String id;
}

/// A tiny in-memory "backend" that answers the four calls in the brief.
///
/// * It reads the 12 notices from `assets/mock/notices.json` once.
/// * Read flags live in memory, so after a successful POST the next GET
///   returns the new state.
/// * Every change is also written to [ReadFlagsStore] so it survives a
///   restart. On start, saved flags win over the seed file.
///
/// The seed gives `published_at` as a time of day plus `days_ago`. The
/// server turns that into a full timestamp relative to its clock, so the
/// list always looks fresh ("Today", "Yesterday", ...).
class NoticeMockServer {
  NoticeMockServer({
    required this._store,
    required this._loadSeed,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ReadFlagsStore _store;
  final Future<String> Function() _loadSeed;
  final DateTime Function() _clock;

  Map<String, Map<String, dynamic>>? _records;

  /// GET /notices and GET /notices?filter=unread
  Future<Map<String, dynamic>> getNotices({bool unreadOnly = false}) async {
    final records = await _ensureLoaded();
    final now = _clock();

    // ---------------------------------------------------------------------
    // EMPTY STATE: comment out the next line and uncomment the line after
    // it, then hot restart. The API then answers with no notices.
    final all = records.values.toList();
    // final all = <Map<String, dynamic>>[];
    // ---------------------------------------------------------------------

    final notices =
        all
            .where((n) => !unreadOnly || n['is_read'] != true)
            .map((n) => _toResponse(n, now))
            .toList()
          ..sort(
            (a, b) => (b['published_at'] as String).compareTo(
              a['published_at'] as String,
            ),
          );

    return {'server_time': now.toUtc().toIso8601String(), 'notices': notices};
  }

  /// POST /notices/{id}/read
  Future<Map<String, dynamic>> markRead(String id) async {
    final records = await _ensureLoaded();
    final record = records[id];
    if (record == null) throw MockNotFoundException(id);
    record['is_read'] = true;
    await _persist(records);
    return {'id': id, 'is_read': true};
  }

  /// POST /notices/read-all
  Future<Map<String, dynamic>> markAllRead() async {
    final records = await _ensureLoaded();
    var updated = 0;
    for (final record in records.values) {
      if (record['is_read'] != true) {
        record['is_read'] = true;
        updated++;
      }
    }
    await _persist(records);
    return {'updated': updated};
  }

  Future<Map<String, Map<String, dynamic>>> _ensureLoaded() async {
    final cached = _records;
    if (cached != null) return cached;

    final seed = jsonDecode(await _loadSeed()) as Map<String, dynamic>;
    final saved = _store.load();
    final list = (seed['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    final records = {
      for (final raw in list)
        raw['id'] as String: {
          ...raw,
          if (saved.containsKey(raw['id'])) 'is_read': saved[raw['id']],
        },
    };
    return _records = records;
  }

  Future<void> _persist(Map<String, Map<String, dynamic>> records) {
    return _store.save({
      for (final entry in records.entries)
        entry.key: entry.value['is_read'] == true,
    });
  }

  Map<String, dynamic> _toResponse(Map<String, dynamic> record, DateTime now) {
    final response = Map<String, dynamic>.of(record)..remove('days_ago');
    response['published_at'] = _publishedAt(
      record,
      now,
    ).toUtc().toIso8601String();
    return response;
  }

  DateTime _publishedAt(Map<String, dynamic> record, DateTime now) {
    final parts = (record['published_at'] as String).split(':');
    final daysAgo = (record['days_ago'] as int?) ?? 0;
    var at = DateTime(
      now.year,
      now.month,
      now.day - daysAgo,
      int.parse(parts[0]),
      int.parse(parts[1]),
      parts.length > 2 ? int.parse(parts[2]) : 0,
    );
    // A notice can't be published in the future: "09:45 today" seen at
    // 08:00 becomes "09:45 yesterday".
    if (at.isAfter(now)) at = at.subtract(const Duration(days: 1));
    return at;
  }
}
