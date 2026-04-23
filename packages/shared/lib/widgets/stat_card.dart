/// BigUp V3 — Stat Card Widget
/// Compact metric card used on the Recruiter Dashboard (R01).
/// Displays a numeric value with a label and a color-accented icon.
///
/// [label] — Metric name (e.g. "Active Listings")
/// [value] — The number to display prominently (e.g. "228")
/// [accentColor] — Color for the value text and icon
/// [trailingIcon] — Icon displayed on the right
library;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color accentColor;
  final IconData trailingIcon;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.accentColor,
    required this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPaddingCompact,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(trailingIcon, color: accentColor, size: 18),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: AppTypography.displayLarge.copyWith(color: accentColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
