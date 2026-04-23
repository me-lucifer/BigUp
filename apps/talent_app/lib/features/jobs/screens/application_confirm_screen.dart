/// BigUp V3 Talent App — Application Confirm Screen (T14)
/// Success confirmation shown after applying to a job.
/// CTAs: view my applications, back to jobs.
///
/// TODO(backend): This screen can receive the actual Application object
/// from navigation extras to show the applied job's details.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class ApplicationConfirmScreen extends StatelessWidget {
  const ApplicationConfirmScreen({super.key});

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
                // ── Success icon ─────────────────────────────────────
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.accentGreen.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 60),
                ),

                const SizedBox(height: AppSpacing.xl),

                Text(
                  'Application Sent!', // l10n: applied_title
                  style: AppTypography.displayLarge,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: AppSpacing.md),

                Text(
                  'Your application has been sent successfully. The recruiter will review it shortly.', // l10n: applied_subtitle
                  style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: AppSpacing.xxl),

                // ── Action buttons ───────────────────────────────────
                PrimaryButton(
                  label: 'View My Applications', // l10n: btn_my_applications
                  // Uses go() to replace stack — can't go back to confirm page
                  onTap: () => context.go(TalentRoutes.myApplications),
                ),
                const SizedBox(height: AppSpacing.md),
                SecondaryButton(
                  label: 'Back to Jobs', // l10n: btn_back_jobs
                  onTap: () => context.go(TalentRoutes.jobSearch),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
