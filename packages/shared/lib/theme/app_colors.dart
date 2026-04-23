/// BigUp V3 Design System — Color Tokens
/// Reverse-engineered from client design reference screenshots.
/// All colors are defined here as the single source of truth.
/// DO NOT hardcode Color values in widgets — always reference AppColors.
library;

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Brand / Gradient ──────────────────────────────────────────────
  static const primaryDark = Color(0xFF1A0A3E);
  static const primaryMid = Color(0xFF2D1B69);
  static const primaryLight = Color(0xFF6C3CE0);

  // ── Accent ────────────────────────────────────────────────────────
  static const accentGold = Color(0xFFF5A623);
  static const accentGreen = Color(0xFF2ECC71);
  static const accentRed = Color(0xFFE74C3C);
  static const accentBlue = Color(0xFF3498DB);

  // ── Surfaces ──────────────────────────────────────────────────────
  static const surfaceWhite = Color(0xFFFFFFFF);
  static const surfacePage = Color(0xFFF5F5F7);
  static const surfaceCard = Color(0xFFFFFFFF);

  // ── Text ──────────────────────────────────────────────────────────
  static const textPrimary = Color(0xFF1A1A2E);
  static const textSecondary = Color(0xFF6B7280);
  static const textOnDark = Color(0xFFFFFFFF);
  static const textOnDark70 = Color(0xB3FFFFFF); // 70% opacity white
  static const textHint = Color(0xFF9CA3AF);

  // ── Skill Card Colors ─────────────────────────────────────────────
  /// Each skill category gets a unique color for visual distinction.
  static const skillYellow = Color(0xFFF5A623);
  static const skillGreen = Color(0xFF2ECC71);
  static const skillBlue = Color(0xFF3498DB);
  static const skillOrange = Color(0xFFE67E22);
  static const skillPurple = Color(0xFF9B59B6);
  static const skillRed = Color(0xFFE74C3C);

  /// Skill card background is the skill color at 10% opacity.
  /// Use: skillColor.withValues(alpha: 0.1)

  // ── Navigation ────────────────────────────────────────────────────
  static const navActive = Color(0xFF3498DB);
  static const navInactive = Color(0xFF9CA3AF);

  // ── Dividers & Borders ────────────────────────────────────────────
  static const divider = Color(0xFFE5E7EB);
  static const border = Color(0xFFD1D5DB);
  static const shadow = Color(0x1A000000); // 10% black

  // ── Status ────────────────────────────────────────────────────────
  static const statusActive = Color(0xFF2ECC71);
  static const statusPending = Color(0xFFF5A623);
  static const statusClosed = Color(0xFF9CA3AF);
  static const statusRejected = Color(0xFFE74C3C);

  // ── Decorative Blobs (header background shapes) ───────────────────
  static const blobOrange = Color(0xFFF5A623);
  static const blobRed = Color(0xFFE74C3C);
  static const blobYellow = Color(0xFFF1C40F);
}
