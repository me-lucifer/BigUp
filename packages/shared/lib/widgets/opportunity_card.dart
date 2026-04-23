/// BigUp V3 — Opportunity / Job Listing Card Widget
/// Displays a job listing with title, company, location, and flag.
/// Used in the Talent Dashboard "Recommended Opportunities" section
/// and the Job Search results list.
///
/// [job] — The Job model.
/// [onTap] — Callback when the card is tapped (navigates to job detail).
library;

import 'package:flutter/material.dart';
import '../models/job.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../theme/app_spacing.dart';

class OpportunityCard extends StatelessWidget {
  final Job job;
  final VoidCallback? onTap;

  const OpportunityCard({
    super.key,
    required this.job,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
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
        child: Row(
          children: [
            // Company logo placeholder
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.1),
                borderRadius: AppSpacing.borderRadiusSmall,
              ),
              child: Center(
                child: Text(
                  job.company.substring(0, 1).toUpperCase(),
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.primaryLight,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),

            // Job info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job.title,
                    style: AppTypography.titleSmall.copyWith(fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    job.company,
                    style: AppTypography.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Location with flag
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (job.countryFlag != null)
                  Text(job.countryFlag!, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      job.location,
                      style: AppTypography.bodySmall.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
