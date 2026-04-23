/// BigUp V3 Talent App — Terms of Service Screen
/// Dummy legal content for client demo.
///
/// TODO(backend): Fetch from CMS or legal document API
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Terms of Service', style: AppTypography.titleMedium), // l10n: terms_title
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Effective Date: March 15, 2026', // l10n: terms_effective_date
              style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.lg),

            _buildSection(
              '1. Acceptance of Terms', // l10n: terms_s1_title
              'By accessing or using BigUp, you agree to be bound by these Terms of Service. '
              'If you do not agree, you may not use the platform. BigUp reserves the right to '
              'update these terms at any time, and continued use constitutes acceptance of changes.', // l10n: terms_s1_body
            ),

            _buildSection(
              '2. Platform Overview', // l10n: terms_s2_title
              'BigUp is a skills verification and talent matching platform that connects '
              'professionals with recruiters through objective psychometry testing. '
              'The platform offers:\n\n'
              '• Skills assessment through standardized psychometry tests\n'
              '• Digital certification of verified skill levels\n'
              '• Job opportunity matching based on verified competencies\n'
              '• Direct messaging between talent and recruiters\n'
              '• Community features for professional networking', // l10n: terms_s2_body
            ),

            _buildSection(
              '3. User Accounts', // l10n: terms_s3_title
              '• You must be at least 18 years old to create an account\n'
              '• You are responsible for maintaining the security of your credentials\n'
              '• You agree to provide accurate and truthful information\n'
              '• One person may not maintain multiple accounts\n'
              '• BigUp may suspend accounts that violate these terms', // l10n: terms_s3_body
            ),

            _buildSection(
              '4. Psychometry Tests', // l10n: terms_s4_title
              '• Tests must be completed individually without external assistance\n'
              '• Using automated tools, sharing answers, or any form of cheating '
              'will result in immediate account suspension\n'
              '• Test scores reflect the performance at the time of testing\n'
              '• BigUp reserves the right to invalidate scores obtained through fraud\n'
              '• Free users may retake tests after a 7-day cooldown period\n'
              '• Premium users enjoy unlimited retakes with no waiting period', // l10n: terms_s4_body
            ),

            _buildSection(
              '5. Payments & Subscriptions', // l10n: terms_s5_title
              '• Payments are processed through mobile money partners (Orange Money, '
              'MTN MoMo, Moov Money)\n'
              '• All transactions are in West African CFA Franc (XOF)\n'
              '• Premium subscriptions auto-renew unless cancelled before the renewal date\n'
              '• Refunds are available within 48 hours of purchase if no premium '
              'features have been used\n'
              '• BigUp is not responsible for fees charged by mobile money providers', // l10n: terms_s5_body
            ),

            _buildSection(
              '6. Content & Conduct', // l10n: terms_s6_title
              'Users agree not to:\n\n'
              '• Post false, misleading, or fraudulent information\n'
              '• Harass, abuse, or threaten other users\n'
              '• Use the platform for illegal activities\n'
              '• Attempt to access other users\' accounts or data\n'
              '• Scrape, copy, or redistribute platform content\n'
              '• Interfere with the platform\'s operation or security', // l10n: terms_s6_body
            ),

            _buildSection(
              '7. Intellectual Property', // l10n: terms_s7_title
              'All content on BigUp — including test questions, scoring algorithms, '
              'certificates, logos, and design elements — is the intellectual property '
              'of BigUp and its licensors. Users retain ownership of their personal data '
              'and profile content but grant BigUp a license to display it on the platform.', // l10n: terms_s7_body
            ),

            _buildSection(
              '8. Limitation of Liability', // l10n: terms_s8_title
              'BigUp provides the platform "as is" and does not guarantee:\n\n'
              '• Employment outcomes from using the platform\n'
              '• Accuracy of recruiter job postings\n'
              '• Uninterrupted or error-free service\n\n'
              'BigUp\'s total liability shall not exceed the amount paid by the user '
              'in the 12 months preceding the claim.', // l10n: terms_s8_body
            ),

            _buildSection(
              '9. Governing Law', // l10n: terms_s9_title
              'These terms are governed by the laws of the Republic of Côte d\'Ivoire. '
              'Any disputes shall be resolved through the courts of Abidjan.', // l10n: terms_s9_body
            ),

            _buildSection(
              '10. Contact', // l10n: terms_s10_title
              'For questions about these Terms of Service:\n\n'
              'Email: legal@bigup.africa\n'
              'Address: Abidjan, Côte d\'Ivoire\n'
              'Phone: +225 07 00 00 00 00', // l10n: terms_s10_body
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.titleSmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          body,
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            height: 1.5,
          ),
          maxLines: 50,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}
