/// BigUp V3 — Custom Search Bar Widget
/// Search input with optional filter icon used on Job Search (T11),
/// Talent Search (R02), and any listing/browse screen.
///
/// [hintText] — Placeholder text shown when empty
/// [onChanged] — Called with current text on each keystroke
/// [hasFilter] — Whether to show the filter icon on the right
/// [onFilterTap] — Callback when filter icon is tapped
library;

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class SearchBarCustom extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final bool hasFilter;
  final VoidCallback? onFilterTap;

  const SearchBarCustom({
    super.key,
    required this.hintText,
    this.onChanged,
    this.hasFilter = false,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSpacing.minTapTarget,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusInput,
        border: Border.all(color: AppColors.divider),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            color: AppColors.textSecondary,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textHint,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          // Optional filter icon
          if (hasFilter) ...[
            const SizedBox(width: AppSpacing.sm),
            GestureDetector(
              onTap: onFilterTap,
              child: const Icon(
                Icons.tune,
                color: AppColors.primaryLight,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
