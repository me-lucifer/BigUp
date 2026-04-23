/// BigUp V3 Design System — Spacing & Sizing Tokens
/// Consistent spacing scale used throughout both apps.
library;

import 'package:flutter/material.dart';

class AppSpacing {
  AppSpacing._();

  // ── Spacing Scale ─────────────────────────────────────────────────
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // ── Screen Padding ────────────────────────────────────────────────
  static const screenPadding = EdgeInsets.symmetric(horizontal: md);
  static const screenPaddingAll = EdgeInsets.all(md);

  // ── Card Padding ──────────────────────────────────────────────────
  static const cardPadding = EdgeInsets.all(md);
  static const cardPaddingCompact = EdgeInsets.symmetric(
    horizontal: 12.0,
    vertical: sm,
  );

  // ── Border Radii ──────────────────────────────────────────────────
  static const double radiusCard = 16.0;
  static const double radiusButton = 12.0;
  static const double radiusBadge = 20.0;
  static const double radiusInput = 12.0;
  static const double radiusSmall = 8.0;

  static final borderRadiusCard = BorderRadius.circular(radiusCard);
  static final borderRadiusButton = BorderRadius.circular(radiusButton);
  static final borderRadiusBadge = BorderRadius.circular(radiusBadge);
  static final borderRadiusInput = BorderRadius.circular(radiusInput);
  static final borderRadiusSmall = BorderRadius.circular(radiusSmall);

  // ── Component Sizes ───────────────────────────────────────────────
  static const double bottomNavHeight = 60.0;
  static const double headerHeight = 280.0;
  static const double avatarRadiusLarge = 40.0;
  static const double avatarRadiusMedium = 24.0;
  static const double avatarRadiusSmall = 16.0;
  static const double minTapTarget = 48.0; // Accessibility minimum
  static const double skillCardWidth = 150.0;
  static const double skillCardHeight = 100.0;
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;

  // ── Elevation ─────────────────────────────────────────────────────
  static const double elevationCard = 2.0;
  static const double elevationModal = 8.0;
}
