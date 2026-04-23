/// BigUp V3 Design System — Typography Tokens
/// Uses Poppins for headings and Inter for body text.
/// For the prototype we use Google Fonts defaults. Developers can
/// bundle font files later if needed.
library;

import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  // ── Font Families ─────────────────────────────────────────────────
  static const headingFamily = 'Poppins';
  static const bodyFamily = 'Inter';

  // ── Text Styles ───────────────────────────────────────────────────

  /// Dashboard greeting, large numbers
  static const displayLarge = TextStyle(
    fontFamily: headingFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  /// Screen titles
  static const titleLarge = TextStyle(
    fontFamily: headingFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  /// Section headers
  static const titleMedium = TextStyle(
    fontFamily: headingFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  /// Card titles
  static const titleSmall = TextStyle(
    fontFamily: headingFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  /// Primary body text
  static const bodyLarge = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  /// Secondary body text
  static const bodyMedium = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  /// Captions, metadata
  static const bodySmall = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  /// Button text
  static const labelLarge = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.surfaceWhite,
    height: 1.2,
  );

  /// Badge text, proficiency labels
  static const labelSmall = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: AppColors.surfaceWhite,
    letterSpacing: 0.5,
    height: 1.2,
  );

  // ── On-Dark Variants ──────────────────────────────────────────────
  /// For text displayed on gradient/dark backgrounds.

  static TextStyle get displayLargeOnDark =>
      displayLarge.copyWith(color: AppColors.textOnDark);

  static TextStyle get titleLargeOnDark =>
      titleLarge.copyWith(color: AppColors.textOnDark);

  static TextStyle get bodyMediumOnDark =>
      bodyMedium.copyWith(color: AppColors.textOnDark70);
}
