import 'package:flutter/material.dart';

/// The suggested palette from the brief, plus the few shades derived from it.
///
/// Widgets never use these directly: they read colours from
/// `Theme.of(context).colorScheme`, so light and dark mode stay in one place.
abstract final class AppColors {
  static const primary = Color(0xFF0891B2); // calm cyan, used for "unread"
  static const primarySoft = Color(0xFFE6F6FA); // tinted background
  static const ink = Color(0xFF0F2530); // text in light mode, surface in dark
  static const alert = Color(0xFFE5484D); // count badge and errors

  // Dark mode shades derived from the same palette.
  static const primaryOnDark = Color(0xFF5CCBE3);
  static const inkDeep = Color(0xFF0A1A22);
  static const inkRaised = Color(0xFF16323F);
}
