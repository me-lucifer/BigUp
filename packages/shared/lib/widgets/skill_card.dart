/// BigUp V3 — Skill Card Widget
/// Colored card showing a skill with proficiency bar and level label.
/// Matches the talent dashboard design reference: horizontal scrolling
/// cards with colored backgrounds (yellow, green, blue, orange, purple).
///
/// [skill] — The Skill model containing name, percentage, level, and color.
/// [onTap] — Callback when the card is tapped (navigates to skill detail).
library;

import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../theme/app_spacing.dart';

class SkillCard extends StatelessWidget {
  final Skill skill;
  final VoidCallback? onTap;

  const SkillCard({
    super.key,
    required this.skill,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppSpacing.skillCardWidth,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: skill.color.withValues(alpha: 0.12),
          borderRadius: AppSpacing.borderRadiusCard,
          border: Border(
            left: BorderSide(color: skill.color, width: 4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Skill name
            Text(
              skill.name,
              style: AppTypography.titleSmall.copyWith(fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.sm),

            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: skill.percentage,
                backgroundColor: skill.color.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation<Color>(skill.color),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),

            // Percentage and level label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  skill.percentageDisplay,
                  style: AppTypography.bodySmall.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: skill.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    skill.levelLabel,
                    style: AppTypography.labelSmall.copyWith(
                      color: skill.color,
                      fontSize: 8,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
