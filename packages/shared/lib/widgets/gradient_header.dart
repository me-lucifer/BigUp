/// BigUp V3 — Gradient Header Widget
/// The signature branded header with dark-to-purple gradient and
/// decorative colored blobs. Used on dashboard/home screens.
/// Matches the client design reference: gradient background, Big-Up logo,
/// user info, and colorful abstract shapes (orange, red, yellow).
///
/// [child] — Content to display inside the header (profile info, greeting, etc.)
/// [height] — Total height including safe area. Defaults to 280dp.
library;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class GradientHeader extends StatelessWidget {
  final Widget child;
  final double height;

  const GradientHeader({
    super.key,
    required this.child,
    this.height = AppSpacing.headerHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: height),
      decoration: const BoxDecoration(
        gradient: AppGradients.headerGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Stack(
        children: [
          // Decorative blob — orange (top right)
          Positioned(
            top: -20,
            right: -10,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.blobOrange.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Decorative blob — red (top right, overlapping)
          Positioned(
            top: 20,
            right: 30,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: AppColors.blobRed.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Decorative blob — yellow (top right, small)
          Positioned(
            top: -10,
            right: 60,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.blobYellow.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Actual content
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.lg,
              ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

/// The Big-Up logo row with notification bell.
/// Used at the top of the gradient header.
class HeaderLogoRow extends StatelessWidget {
  final VoidCallback? onNotificationTap;

  const HeaderLogoRow({super.key, this.onNotificationTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Big-Up logo text (placeholder — replace with actual logo asset)
        Row(
          children: [
            Image.asset('assets/icons/app_icon.png', package: 'shared', width: 20, height: 20),
            const SizedBox(width: 4),
            Text(
              'Big-Up',
              style: AppTypography.titleLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        // Notification bell
        GestureDetector(
          onTap: onNotificationTap,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}
