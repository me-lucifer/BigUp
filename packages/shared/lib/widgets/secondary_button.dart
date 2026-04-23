/// BigUp V3 — Secondary Button Widget
/// Outlined button used for secondary actions (e.g. "Back", "Cancel", "View All").
/// Uses a purple border with transparent background.
library;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const SecondaryButton({
    super.key,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onTap == null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSpacing.minTapTarget,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          border: Border.all(
            color: isDisabled ? AppColors.divider : AppColors.primaryLight,
            width: 1.5,
          ),
          borderRadius: AppSpacing.borderRadiusButton,
        ),
        child: Center(
          child: Text(
            label,
            style: AppTypography.labelLarge.copyWith(
              color: isDisabled ? AppColors.textSecondary : AppColors.primaryLight,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
