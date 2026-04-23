/// BigUp V3 Design System — Gradient Definitions
/// The signature gradient header is the primary brand element.
/// Reverse-engineered from client design reference screenshots.
library;

import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  AppGradients._();

  /// Primary header gradient — used on dashboard and main screens.
  /// Dark navy-purple flowing to vibrant purple.
  static const headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.primaryDark, // #1A0A3E
      AppColors.primaryMid, // #2D1B69
      AppColors.primaryLight, // #6C3CE0
    ],
    stops: [0.0, 0.5, 1.0],
  );

  /// Subtle gradient for cards or elevated sections.
  static const cardHighlight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF8F9FA),
      Color(0xFFFFFFFF),
    ],
  );

  /// Button gradient for primary CTAs.
  static const buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.primaryMid,
      AppColors.primaryLight,
    ],
  );

  /// Premium/gold accent gradient for badges and highlights.
  static const premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF5A623),
      Color(0xFFE8920E),
    ],
  );
}
