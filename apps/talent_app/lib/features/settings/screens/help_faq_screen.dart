/// BigUp V3 Talent App — Help & FAQ Screen
/// Dummy content for client demo — expandable FAQ sections.
///
/// TODO(backend): Fetch FAQ content from CMS API
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class HelpFaqScreen extends StatelessWidget {
  const HelpFaqScreen({super.key});

  static const _faqs = [
    _FaqSection(
      category: 'Getting Started', // l10n: faq_getting_started
      items: [
        _FaqItem(
          question: 'How do I create my profile?', // l10n: faq_q_create_profile
          answer: 'After signing up, tap "Edit Profile" from your Account tab. '
              'Fill in your name, professional title, location, and a short bio. '
              'Add your skills to make your profile visible to recruiters.', // l10n: faq_a_create_profile
        ),
        _FaqItem(
          question: 'What are psychometry tests?', // l10n: faq_q_psychometry
          answer: 'Psychometry tests measure your professional skills objectively. '
              'Each test evaluates a specific skill (e.g. Graphic Design, Web Development) '
              'and assigns you a proficiency level: Beginner, Intermediate, Confirmed, '
              'Mastery, or Expert. Recruiters use these verified scores to find talent.', // l10n: faq_a_psychometry
        ),
        _FaqItem(
          question: 'How do skill levels work?', // l10n: faq_q_levels
          answer: 'After completing a test, you receive a score from 0 to 100%. '
              'Your level is determined by your score:\n'
              '• 0-39%: Beginner\n'
              '• 40-59%: Intermediate\n'
              '• 60-79%: Confirmed\n'
              '• 80-94%: Mastery\n'
              '• 95-100%: Expert\n\n'
              'Higher levels increase your visibility to recruiters.', // l10n: faq_a_levels
        ),
      ],
    ),
    _FaqSection(
      category: 'Tests & Certification', // l10n: faq_tests
      items: [
        _FaqItem(
          question: 'Can I retake a test?', // l10n: faq_q_retake
          answer: 'Yes! Free users can retake tests after a 7-day cooldown period. '
              'Premium users can retake tests anytime with no waiting period.', // l10n: faq_a_retake
        ),
        _FaqItem(
          question: 'How do I get a certificate?', // l10n: faq_q_certificate
          answer: 'After scoring 60% or above on any test, you automatically earn a '
              'BigUp-verified digital certificate. You can share it with recruiters '
              'or download it from your Test History.', // l10n: faq_a_certificate
        ),
        _FaqItem(
          question: 'Are tests timed?', // l10n: faq_q_timed
          answer: 'Yes, each test has a time limit shown before you start. '
              'Typically tests are 10-30 minutes. You cannot pause once started, '
              'so make sure you have a stable connection and quiet environment.', // l10n: faq_a_timed
        ),
      ],
    ),
    _FaqSection(
      category: 'Jobs & Applications', // l10n: faq_jobs
      items: [
        _FaqItem(
          question: 'How do I apply for a job?', // l10n: faq_q_apply
          answer: 'Browse opportunities in the Search tab or from your Dashboard. '
              'Tap a job to see the full description and requirements. '
              'If your skills match, tap "Apply Now" to send your application. '
              'Recruiters will see your verified skills and test scores.', // l10n: faq_a_apply
        ),
        _FaqItem(
          question: 'What do application statuses mean?', // l10n: faq_q_status
          answer: '• Sent: Your application was submitted successfully\n'
              '• Viewed: The recruiter has seen your application\n'
              '• Interview: You\'ve been selected for an interview\n'
              '• Accepted: Congratulations! You got the role\n'
              '• Rejected: The position was filled by another candidate', // l10n: faq_a_status
        ),
      ],
    ),
    _FaqSection(
      category: 'Payments & Wallet', // l10n: faq_payments
      items: [
        _FaqItem(
          question: 'What payment methods are supported?', // l10n: faq_q_payment_methods
          answer: 'BigUp supports mobile money payments including Orange Money, '
              'MTN Mobile Money, and Moov Money. More payment options will be '
              'added in future updates.', // l10n: faq_a_payment_methods
        ),
        _FaqItem(
          question: 'How do I add funds to my wallet?', // l10n: faq_q_add_funds
          answer: 'Go to Account > Wallet & Payments > Top Up. Select your preferred '
              'amount and payment method, then confirm. Funds are added instantly '
              'after successful payment.', // l10n: faq_a_add_funds
        ),
      ],
    ),
  ];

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
        title: Text('Help & FAQ', style: AppTypography.titleMedium), // l10n: help_title
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          // ── Contact support card ───────────────────────────────────
          Container(
            padding: AppSpacing.cardPadding,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primaryLight, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: AppSpacing.borderRadiusCard,
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.headset_mic, color: Colors.white, size: 24),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need more help?', // l10n: help_need_more
                        style: AppTypography.titleSmall.copyWith(color: Colors.white),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Contact our support team', // l10n: help_contact_support
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppSpacing.borderRadiusButton,
                  ),
                  child: Text(
                    'Chat', // l10n: btn_chat
                    style: AppTypography.labelLarge.copyWith(color: AppColors.primaryLight),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ── FAQ sections ───────────────────────────────────────────
          ..._faqs.map((section) => _FaqSectionWidget(section: section)),
        ],
      ),
    );
  }
}

// ── Data classes ──────────────────────────────────────────────────────────────

class _FaqItem {
  final String question;
  final String answer;
  const _FaqItem({required this.question, required this.answer});
}

class _FaqSection {
  final String category;
  final List<_FaqItem> items;
  const _FaqSection({required this.category, required this.items});
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _FaqSectionWidget extends StatelessWidget {
  final _FaqSection section;
  const _FaqSectionWidget({required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.category,
          style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppSpacing.sm),
        ...section.items.map((item) => _FaqTile(item: item)),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}

class _FaqTile extends StatefulWidget {
  final _FaqItem item;
  const _FaqTile({required this.item});

  @override
  State<_FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<_FaqTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: AppSpacing.borderRadiusCard,
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.item.question,
                      style: AppTypography.bodyLarge.copyWith(fontWeight: FontWeight.w500),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Padding(
              padding: AppSpacing.cardPadding.copyWith(top: 0),
              child: Text(
                widget.item.answer,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                maxLines: 20,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}
