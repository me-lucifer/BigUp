/// BigUp V3 Design System — Theme Configuration
/// Composes colors, typography, and spacing into a Material ThemeData.
/// Both Talent and Recruiter apps use this same theme for brand consistency.
library;

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

class AppTheme {
  AppTheme._();

  /// Light theme — the only theme for the prototype.
  /// TODO(backend): Add dark theme support if needed in production.
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,

        // ── Color Scheme ──────────────────────────────────────────
        colorScheme: const ColorScheme.light(
          primary: AppColors.primaryLight,
          onPrimary: AppColors.textOnDark,
          secondary: AppColors.accentGold,
          onSecondary: AppColors.textOnDark,
          surface: AppColors.surfaceWhite,
          onSurface: AppColors.textPrimary,
          error: AppColors.accentRed,
          onError: AppColors.textOnDark,
        ),

        scaffoldBackgroundColor: AppColors.surfacePage,

        // ── AppBar ────────────────────────────────────────────────
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          titleTextStyle: AppTypography.titleLarge,
          iconTheme: IconThemeData(color: AppColors.textPrimary),
        ),

        // ── Card ──────────────────────────────────────────────────
        cardTheme: CardThemeData(
          color: AppColors.surfaceCard,
          elevation: AppSpacing.elevationCard,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusCard,
          ),
          margin: EdgeInsets.zero,
        ),

        // ── Elevated Button ───────────────────────────────────────
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryLight,
            foregroundColor: AppColors.textOnDark,
            textStyle: AppTypography.labelLarge,
            minimumSize: const Size(double.infinity, AppSpacing.minTapTarget),
            shape: RoundedRectangleBorder(
              borderRadius: AppSpacing.borderRadiusButton,
            ),
            elevation: 0,
          ),
        ),

        // ── Outlined Button ───────────────────────────────────────
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primaryLight,
            textStyle: AppTypography.labelLarge.copyWith(
              color: AppColors.primaryLight,
            ),
            minimumSize: const Size(double.infinity, AppSpacing.minTapTarget),
            shape: RoundedRectangleBorder(
              borderRadius: AppSpacing.borderRadiusButton,
            ),
            side: const BorderSide(color: AppColors.primaryLight),
          ),
        ),

        // ── Input Decoration ──────────────────────────────────────
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surfaceWhite,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 14,
          ),
          hintStyle: AppTypography.bodyMedium.copyWith(
            color: AppColors.textHint,
          ),
          border: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusInput,
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusInput,
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusInput,
            borderSide: const BorderSide(
              color: AppColors.primaryLight,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: AppSpacing.borderRadiusInput,
            borderSide: const BorderSide(color: AppColors.accentRed),
          ),
        ),

        // ── Bottom Navigation Bar ─────────────────────────────────
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.surfaceWhite,
          selectedItemColor: AppColors.navActive,
          unselectedItemColor: AppColors.navInactive,
          selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          unselectedLabelStyle: TextStyle(fontSize: 11),
          elevation: 8,
        ),

        // ── Divider ───────────────────────────────────────────────
        dividerTheme: const DividerThemeData(
          color: AppColors.divider,
          thickness: 1,
          space: 0,
        ),

        // ── Text Theme ────────────────────────────────────────────
        textTheme: const TextTheme(
          displayLarge: AppTypography.displayLarge,
          titleLarge: AppTypography.titleLarge,
          titleMedium: AppTypography.titleMedium,
          titleSmall: AppTypography.titleSmall,
          bodyLarge: AppTypography.bodyLarge,
          bodyMedium: AppTypography.bodyMedium,
          bodySmall: AppTypography.bodySmall,
          labelLarge: AppTypography.labelLarge,
          labelSmall: AppTypography.labelSmall,
        ),
      );
}
