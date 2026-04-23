/// BigUp V3 — Primary Button Widget
/// Gradient CTA button used for main actions throughout both apps.
/// Shows a loading spinner when [isLoading] is true.
/// Disabled (no-op) when [onTap] is null.
library;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onTap == null && !isLoading;

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: AppSpacing.minTapTarget,
        width: double.infinity,
        decoration: BoxDecoration(
          // Use solid color when disabled, gradient when active
          gradient: isDisabled ? null : AppGradients.buttonGradient,
          color: isDisabled ? AppColors.divider : null,
          borderRadius: AppSpacing.borderRadiusButton,
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.textOnDark,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, color: AppColors.textOnDark, size: 18),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    Text(
                      label,
                      style: AppTypography.labelLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
