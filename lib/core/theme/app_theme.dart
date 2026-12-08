import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Light and dark themes built from the brief's palette.
abstract final class AppTheme {
  static const _spacing = AppSpacing();

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primarySoft,
      onPrimaryContainer: AppColors.ink,
      secondaryContainer: AppColors.primarySoft,
      onSecondaryContainer: AppColors.ink,
      error: AppColors.alert,
      onError: Colors.white,
      surface: Colors.white,
      onSurface: AppColors.ink,
      surfaceContainerLowest: const Color(0xFFF4F9FB),
      surfaceContainerLow: const Color(0xFFF7FAFB),
    );
    return _build(scheme, scaffold: const Color(0xFFF4F9FB));
  }

  static ThemeData get dark {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.primaryOnDark,
          onPrimary: AppColors.ink,
          primaryContainer: AppColors.inkRaised,
          onPrimaryContainer: AppColors.primarySoft,
          secondaryContainer: AppColors.inkRaised,
          onSecondaryContainer: AppColors.primarySoft,
          error: AppColors.alert,
          onError: Colors.white,
          surface: AppColors.ink,
          onSurface: AppColors.primarySoft,
          surfaceContainerLowest: AppColors.inkDeep,
          surfaceContainerLow: const Color(0xFF122B37),
        );
    return _build(scheme, scaffold: AppColors.inkDeep);
  }

  static ThemeData _build(ColorScheme scheme, {required Color scaffold}) {
    final radius = BorderRadius.circular(_spacing.radius);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      extensions: const [_spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffold,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surface,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
      chipTheme: ChipThemeData(
        shape: StadiumBorder(side: BorderSide(color: scheme.outlineVariant)),
        selectedColor: scheme.primaryContainer,
        checkmarkColor: scheme.primary,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
    );
  }
}
