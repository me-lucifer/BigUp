/// BigUp V3 Recruiter App — Terms of Service Screen
/// Recruiter-focused legal content for client demo.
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
        title: Text('Terms of Service', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: terms_title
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
              'By accessing or using BigUp as a recruiter, you agree to be bound by these '
              'Terms of Service. If you do not agree, you may not use the platform. '
              'BigUp reserves the right to update these terms at any time, and continued '
              'use constitutes acceptance of changes.', // l10n: terms_s1_body
            ),

            _buildSection(
              '2. Platform Overview', // l10n: terms_s2_title
              'BigUp is a skills verification and talent matching platform that helps recruiters '
              'find pre-screened candidates through objective psychometry testing. '
              'The Recruiter platform offers:\n\n'
              '• Access to verified candidate profiles with certified skill levels\n'
              '• Job listing creation and management tools\n'
              '• Candidate pipeline tracking and interview scheduling\n'
              '• Direct messaging with talent\n'
              '• Analytics dashboard for hiring insights', // l10n: terms_s2_body
            ),

            _buildSection(
              '3. Recruiter Accounts', // l10n: terms_s3_title
              '• You must represent a legitimate business or organization\n'
              '• You are responsible for maintaining the security of your credentials\n'
              '• You agree to provide accurate company and contact information\n'
              '• One company may maintain multiple recruiter accounts for different team members\n'
              '• BigUp may suspend accounts that violate these terms or post fraudulent listings', // l10n: terms_s3_body
            ),

            _buildSection(
              '4. Job Listings', // l10n: terms_s4_title
              '• All job listings must represent genuine employment opportunities\n'
              '• Listings must not discriminate based on gender, ethnicity, religion, '
              'or other protected characteristics\n'
              '• Salary information, when provided, must be accurate and in good faith\n'
              '• BigUp reserves the right to remove listings that violate our policies\n'
              '• Closed or filled positions should be promptly marked as such\n'
              '• Listings that misrepresent the role or company will be removed', // l10n: terms_s4_body
            ),

            _buildSection(
              '5. Candidate Data & Privacy', // l10n: terms_s5_title
              'As a recruiter on BigUp, you have access to candidate information including '
              'verified skills and test scores. You agree to:\n\n'
              '• Use candidate data solely for legitimate recruitment purposes\n'
              '• Not share, sell, or distribute candidate data to third parties\n'
              '• Not use the platform for mass data collection or scraping\n'
              '• Comply with applicable data protection laws (including ECOWAS data protection framework)\n'
              '• Delete candidate data when it is no longer needed for recruitment', // l10n: terms_s5_body
            ),

            _buildSection(
              '6. Subscriptions & Payments', // l10n: terms_s6_title
              '• Payments are processed through mobile money partners (Orange Money, '
              'MTN MoMo, Moov Money)\n'
              '• All transactions are in West African CFA Franc (XOF)\n'
              '• Business subscriptions auto-renew unless cancelled before the renewal date\n'
              '• Refunds are available within 48 hours of purchase if no premium '
              'features have been used\n'
              '• Free tier includes limited listing and search capabilities\n'
              '• BigUp is not responsible for fees charged by payment providers', // l10n: terms_s6_body
            ),

            _buildSection(
              '7. Prohibited Conduct', // l10n: terms_s7_title
              'Recruiters agree not to:\n\n'
              '• Post fake, misleading, or fraudulent job listings\n'
              '• Harass, spam, or send unsolicited messages to candidates\n'
              '• Request payments or fees from candidates for job applications\n'
              '• Use the platform for illegal recruitment practices\n'
              '• Attempt to access other accounts or platform systems\n'
              '• Scrape, copy, or redistribute candidate profiles or platform content\n'
              '• Interfere with the platform\'s operation or security', // l10n: terms_s7_body
            ),

            _buildSection(
              '8. Intellectual Property', // l10n: terms_s8_title
              'All content on BigUp — including the matching algorithm, analytics tools, '
              'verification system, logos, and design elements — is the intellectual property '
              'of BigUp and its licensors. Recruiters retain ownership of their job listing '
              'content but grant BigUp a license to display it on the platform.', // l10n: terms_s8_body
            ),

            _buildSection(
              '9. Limitation of Liability', // l10n: terms_s9_title
              'BigUp provides the platform "as is" and does not guarantee:\n\n'
              '• That candidates will accept your offers or attend interviews\n'
              '• The accuracy of candidate-provided information beyond verified test scores\n'
              '• A specific number of applicants for any listing\n'
              '• Uninterrupted or error-free service\n\n'
              'BigUp\'s total liability shall not exceed the subscription fees paid by the '
              'recruiter in the 12 months preceding the claim.', // l10n: terms_s9_body
            ),

            _buildSection(
              '10. Governing Law', // l10n: terms_s10_title
              'These terms are governed by the laws of the Republic of Côte d\'Ivoire. '
              'Any disputes shall be resolved through the courts of Abidjan.', // l10n: terms_s10_body
            ),

            _buildSection(
              '11. Contact', // l10n: terms_s11_title
              'For questions about these Terms of Service:\n\n'
              'Email: legal@bigup.africa\n'
              'Address: Abidjan, Côte d\'Ivoire\n'
              'Phone: +225 07 00 00 00 00', // l10n: terms_s11_body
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
