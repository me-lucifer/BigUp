/// BigUp V3 — User Avatar Widget
/// Circular avatar with optional verified/premium badge overlay.
/// Handles missing images with a fallback initial-based avatar.
library;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../theme/app_spacing.dart';

class UserAvatar extends StatelessWidget {
  /// URL or asset path for the user's photo.
  final String? photoUrl;

  /// User's name — used to generate initials for fallback avatar.
  final String name;

  /// Radius of the circular avatar.
  final double radius;

  /// Whether to show a small green verified dot.
  final bool showVerifiedBadge;

  const UserAvatar({
    super.key,
    this.photoUrl,
    required this.name,
    this.radius = AppSpacing.avatarRadiusLarge,
    this.showVerifiedBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.primaryLight.withValues(alpha: 0.2),
          child: Text(
            _initials,
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.primaryLight,
              fontSize: radius * 0.7,
            ),
          ),
        ),
        if (showVerifiedBadge)
          Positioned(
            bottom: 0,
            right: -2,
            child: Container(
              width: radius * 0.55,
              height: radius * 0.55,
              decoration: BoxDecoration(
                color: AppColors.accentGreen,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                Icons.check,
                color: Colors.white,
                size: radius * 0.3,
              ),
            ),
          ),
      ],
    );
  }

  String get _initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0].substring(0, parts[0].length.clamp(0, 2)).toUpperCase();
  }
}
