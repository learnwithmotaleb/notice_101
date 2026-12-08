/// Errors the repository may throw. The UI turns these into friendly text,
/// so a raw Dio or HTTP error never reaches the user.
sealed class NoticeException implements Exception {
  const NoticeException();
}

/// Loading the list failed. [offline] picks the "You're offline" message.
class NoticeLoadException extends NoticeException {
  const NoticeLoadException({required this.offline});
  final bool offline;
}

/// Saving a read flag failed.
class NoticeSaveException extends NoticeException {
  const NoticeSaveException();
}
