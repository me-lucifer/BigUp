/// BigUp V3 Talent App — Certificate View Screen (T10)
/// Mock shareable certificate with Big-Up branding.
/// Shows test name, score, level earned, date, and recipient name.
/// Share / Download are mock — show SnackBar.
///
/// Receives test ID from route param: /tests/:id/certificate
/// Mock data source: MockData.testResults, MockData.currentTalent
/// TODO(backend): Fetch certificate data from GET /api/v3/tests/:id/certificate
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final testId = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch certificate from server
    final result = MockData.testResults.firstWhere(
      (r) => r.testId == testId,
      orElse: () => MockData.testResults.first,
    );
    final talent = MockData.currentTalent;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Certificate', style: AppTypography.titleMedium), // l10n: certificate_title
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _showSnackBar(context, 'Sharing coming soon'), // l10n: share_coming_soon
            tooltip: 'Share', // l10n: btn_share
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            // ── Certificate Card ─────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: AppSpacing.borderRadiusCard,
                border: Border.all(color: AppColors.accentGold, width: 2),
                boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 12, offset: const Offset(0, 4))],
              ),
              child: Column(
                children: [
                  // Big-Up logo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/icons/app_icon.png', package: 'shared', width: 24, height: 24),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'Big-Up',
                        style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Certificate of Achievement', // l10n: cert_subtitle
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: AppSpacing.xl),
                  Divider(color: AppColors.accentGold.withValues(alpha: 0.3)),
                  const SizedBox(height: AppSpacing.xl),

                  // Recipient
                  Text('This certifies that', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)), // l10n: cert_certifies
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    talent.name,
                    style: AppTypography.displayLarge,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  Text('has successfully completed', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)), // l10n: cert_completed
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    result.testTitle,
                    style: AppTypography.titleMedium,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Score and level
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text('Score', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)), // l10n: cert_score
                          Text(result.scoreDisplay, style: AppTypography.titleLarge.copyWith(color: AppColors.accentGreen)),
                        ],
                      ),
                      const SizedBox(width: AppSpacing.xxl),
                      Column(
                        children: [
                          Text('Level', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)), // l10n: cert_level
                          Text(_levelLabel(result.levelEarned), style: AppTypography.titleLarge.copyWith(color: AppColors.primaryLight)),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xl),
                  Divider(color: AppColors.accentGold.withValues(alpha: 0.3)),
                  const SizedBox(height: AppSpacing.md),

                  // Date + verification
                  Text(
                    '${result.completedDate.day}/${result.completedDate.month}/${result.completedDate.year}',
                    style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Verified by Big-Up', // l10n: cert_verified
                    style: AppTypography.bodySmall.copyWith(color: AppColors.accentGold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Action buttons ───────────────────────────────────────
            PrimaryButton(
              label: 'Share Certificate', // l10n: btn_share_cert
              icon: Icons.share,
              onTap: () => _showSnackBar(context, 'Sharing coming soon'), // TODO(backend): Share via platform share sheet
            ),
            const SizedBox(height: AppSpacing.md),
            SecondaryButton(
              label: 'Download', // l10n: btn_download
              onTap: () => _showSnackBar(context, 'Download coming soon'), // TODO(backend): Generate and download PDF
            ),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  String _levelLabel(ProficiencyLevel level) {
    switch (level) {
      case ProficiencyLevel.debutant: return 'Beginner';
      case ProficiencyLevel.confirme: return 'Confirmed';
      case ProficiencyLevel.expert: return 'Expert';
      case ProficiencyLevel.maitrise: return 'Mastery';
    }
  }
}
