/// BigUp V3 Recruiter App — Email Verification Screen (S08)
/// Mock "check your inbox" screen shown after sign up.
/// Continue button skips verification and goes straight to the recruiter dashboard.
/// TODO(backend): Replace with real OTP / email link verification flow.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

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
                // Email icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.accentGreen.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.mark_email_read,
                    color: AppColors.accentGreen,
                    size: 50,
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                Text(
                  'Check Your Email', // l10n: verify_title
                  style: AppTypography.displayLarge,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: AppSpacing.md),

                Text(
                  "We've sent a verification link to your email address. Please check your inbox and click the link to continue.", // l10n: verify_subtitle
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: AppSpacing.xxl),

                // Continue — mock, skips actual verification
                PrimaryButton(
                  label: 'Continue', // l10n: btn_continue
                  // TODO(backend): Poll verification status before allowing continue
                  onTap: () => context.go(RecruiterRoutes.home),
                ),

                const SizedBox(height: AppSpacing.md),

                GestureDetector(
                  onTap: () {
                    // TODO(backend): Trigger resend verification email API
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Verification email resent'), // l10n: verify_resent
                      ),
                    );
                  },
                  child: Text(
                    'Resend Code', // l10n: resend_code
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.primaryLight,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
