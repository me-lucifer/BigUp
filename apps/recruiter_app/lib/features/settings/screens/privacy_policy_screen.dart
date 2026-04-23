/// BigUp V3 Recruiter App — Privacy Policy Screen
/// Recruiter-focused legal content for client demo.
///
/// TODO(backend): Fetch from CMS or legal document API
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
        title: Text('Privacy Policy', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: privacy_title
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last Updated: April 1, 2026', // l10n: privacy_last_updated
              style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.lg),

            _buildSection(
              'Introduction', // l10n: privacy_intro_title
              'BigUp ("we", "our", or "us") is committed to protecting your privacy. '
              'This Privacy Policy explains how we collect, use, disclose, and safeguard '
              'your information when you use the BigUp Recruiter application. '
              'By using BigUp as a recruiter, you agree to the collection and use of '
              'information in accordance with this policy.', // l10n: privacy_intro_body
            ),

            _buildSection(
              'Information We Collect', // l10n: privacy_collect_title
              'We collect the following types of information:\n\n'
              '• Recruiter Profile: Company name, contact person name, email, phone number, '
              'company description, and location.\n\n'
              '• Job Listing Data: Job titles, descriptions, requirements, salary ranges, '
              'and skill requirements you post on the platform.\n\n'
              '• Candidate Interaction Data: Which profiles you view, candidates you shortlist, '
              'interviews you schedule, and messages you send.\n\n'
              '• Usage Data: How you interact with the app, including features used, '
              'search queries, and time spent on the platform.\n\n'
              '• Payment Information: Subscription and billing details processed through '
              'our secure payment partners. We do not store full payment credentials.', // l10n: privacy_collect_body
            ),

            _buildSection(
              'How We Use Your Information', // l10n: privacy_use_title
              '• To create and manage your recruiter account and company profile\n'
              '• To publish and manage your job listings\n'
              '• To match your listings with qualified, verified candidates\n'
              '• To facilitate communication between you and applicants\n'
              '• To process subscription payments and billing\n'
              '• To provide analytics on your listing performance and hiring pipeline\n'
              '• To improve our platform and develop new recruiter features', // l10n: privacy_use_body
            ),

            _buildSection(
              'Data Sharing', // l10n: privacy_sharing_title
              'We share your information only in the following cases:\n\n'
              '• Candidates: Your company name, location, and job listing details are visible '
              'to all talent on the BigUp platform. Direct messages are only visible to the recipient.\n\n'
              '• Payment Partners: Billing data is shared with our payment processors '
              'to manage subscriptions securely.\n\n'
              '• Legal Requirements: We may disclose information when required by law '
              'or to protect the rights, safety, or property of BigUp or its users.', // l10n: privacy_sharing_body
            ),

            _buildSection(
              'Candidate Data Access', // l10n: privacy_candidate_data_title
              'As a recruiter on BigUp, you have access to candidate profiles including '
              'names, skills, test scores, and professional information. You agree to:\n\n'
              '• Use candidate data only for legitimate recruitment purposes\n'
              '• Not share candidate data with unauthorized third parties\n'
              '• Not contact candidates outside BigUp for purposes unrelated to job opportunities\n'
              '• Respect candidate privacy and handle their information responsibly\n\n'
              'Violation of these terms may result in account suspension.', // l10n: privacy_candidate_data_body
            ),

            _buildSection(
              'Data Security', // l10n: privacy_security_title
              'We implement industry-standard security measures to protect your data, '
              'including encrypted data transmission (TLS/SSL), secure server infrastructure, '
              'and access controls. However, no method of electronic storage is 100% secure, '
              'and we cannot guarantee absolute security.', // l10n: privacy_security_body
            ),

            _buildSection(
              'Your Rights', // l10n: privacy_rights_title
              'You have the right to:\n\n'
              '• Access and download your company and account data\n'
              '• Update or correct your profile information\n'
              '• Delete your account and associated data (active job listings will be closed)\n'
              '• Opt out of non-essential communications\n'
              '• Request information about how your data is used\n\n'
              'To exercise these rights, contact us at privacy@bigup.africa.', // l10n: privacy_rights_body
            ),

            _buildSection(
              'Contact Us', // l10n: privacy_contact_title
              'If you have questions about this Privacy Policy, please contact us:\n\n'
              'Email: privacy@bigup.africa\n'
              'Address: Abidjan, Côte d\'Ivoire\n'
              'Phone: +225 07 00 00 00 00', // l10n: privacy_contact_body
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
