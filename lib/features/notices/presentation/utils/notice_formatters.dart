import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Number in the current language: 7 in English, ৭ in Bangla.
String formatCount(BuildContext context, int value) =>
    NumberFormat.decimalPattern(context.locale.languageCode).format(value);

/// "Today, 9:45 AM", "Yesterday, 4:00 PM" or "6 Dec, 8:10 PM", worked out
/// against the server's clock. Digits and month names follow the language.
String formatPublished(
  BuildContext context, {
  required DateTime publishedAt,
  required DateTime serverTime,
}) {
  final locale = context.locale.languageCode;
  final time = DateFormat.jm(locale).format(publishedAt);
  final days = DateUtils.dateOnly(serverTime)
      .difference(DateUtils.dateOnly(publishedAt))
      .inDays;
  return switch (days) {
    0 => 'notices.today'.tr(args: [time]),
    1 => 'notices.yesterday'.tr(args: [time]),
    _ => '${DateFormat.MMMd(locale).format(publishedAt)}, $time',
  };
}
