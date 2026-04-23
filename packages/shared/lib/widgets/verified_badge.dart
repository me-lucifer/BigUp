/// BigUp V3 — Verified / Premium Badge Widget
/// Pill-shaped badge shown on profiles to indicate verification status.
/// Matches the "Vérifié par Big-Up" green badge and "Premium Account"
/// gold badge from the client design references.
library;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../theme/app_spacing.dart';
import '../constants/enums.dart';

class VerifiedBadge extends StatelessWidget {
  /// The type of badge to display.
  final BadgeType type;

  const VerifiedBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    if (type == BadgeType.none) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: AppSpacing.borderRadiusBadge,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            _label,
            style: AppTypography.labelSmall.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Color get _backgroundColor {
    switch (type) {
      case BadgeType.verified:
        return AppColors.accentGreen;
      case BadgeType.premium:
        return AppColors.accentGold;
      case BadgeType.expert:
        return AppColors.accentBlue;
      case BadgeType.none:
        return Colors.transparent;
    }
  }

  IconData get _icon {
    switch (type) {
      case BadgeType.verified:
        return Icons.verified;
      case BadgeType.premium:
        return Icons.shield;
      case BadgeType.expert:
        return Icons.star;
      case BadgeType.none:
        return Icons.circle;
    }
  }

  // l10n: badge_verified, badge_premium, badge_expert
  String get _label {
    switch (type) {
      case BadgeType.verified:
        return 'Verified by Big-Up';
      case BadgeType.premium:
        return 'Premium Account';
      case BadgeType.expert:
        return 'Certified Expert';
      case BadgeType.none:
        return '';
    }
  }
}
