/// BigUp V3 Recruiter App — Post Job Success Screen (R08)
/// Confirmation screen shown after job is published. Offers
/// navigation to listings, posting another, or back to dashboard.
///
/// Mock data source: None — static confirmation screen
/// TODO(backend): Receive jobId from publish response, link to new listing
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PostJobSuccessScreen extends StatelessWidget {
  const PostJobSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: AppSpacing.screenPadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Success icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.accentGreen.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 64),
                ),

                const SizedBox(height: AppSpacing.lg),

                Text(
                  'Job Published!', // l10n: job_published_title
                  style: AppTypography.titleLarge,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Your listing is now live and visible to thousands of talents on BigUp.', // l10n: job_published_body
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: AppSpacing.xl),

                // Quick stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _MiniStat(icon: Icons.people, label: '8,000+ Talents'), // l10n: stat_talents
                    _MiniStat(icon: Icons.visibility, label: 'Instant Visibility'), // l10n: stat_visibility
                    _MiniStat(icon: Icons.trending_up, label: 'Smart Matching'), // l10n: stat_matching
                  ],
                ),

                const SizedBox(height: AppSpacing.xl),

                PrimaryButton(
                  label: 'View My Listings', // l10n: btn_view_listings
                  onTap: () => context.go(RecruiterRoutes.myListings),
                ),
                const SizedBox(height: AppSpacing.sm),
                SecondaryButton(
                  label: 'Post Another Job', // l10n: btn_post_another
                  onTap: () => context.go(RecruiterRoutes.postJobStep1),
                ),
                const SizedBox(height: AppSpacing.md),
                TextButton(
                  onPressed: () => context.go(RecruiterRoutes.home),
                  child: Text(
                    'Back to Dashboard', // l10n: btn_back_dashboard
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MiniStat({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryLight, size: 28),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
