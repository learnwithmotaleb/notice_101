/// Notice categories used by the category filter chips.
enum NoticeCategory {
  exams,
  classes,
  general;

  /// Unknown values from the API fall back to [general] instead of crashing.
  static NoticeCategory fromName(String name) => NoticeCategory.values
      .firstWhere((c) => c.name == name, orElse: () => NoticeCategory.general);
}
