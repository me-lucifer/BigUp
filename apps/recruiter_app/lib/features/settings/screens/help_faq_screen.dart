/// BigUp V3 Recruiter App — Help & FAQ Screen
/// Recruiter-focused FAQ content for client demo — expandable sections.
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
          question: 'How do I set up my recruiter profile?', // l10n: faq_q_setup_profile
          answer: 'After signing up, go to Settings > Company Profile. '
              'Fill in your company name, description, location, and contact details. '
              'A complete profile builds trust with candidates and increases response rates.', // l10n: faq_a_setup_profile
        ),
        _FaqItem(
          question: 'What are verified skills on BigUp?', // l10n: faq_q_verified_skills
          answer: 'BigUp uses psychometry tests to objectively measure candidate skills. '
              'Each talent takes timed assessments and earns a proficiency level: '
              'Beginner, Intermediate, Confirmed, Mastery, or Expert. '
              'These scores are verified by BigUp — you can trust them before interviewing.', // l10n: faq_a_verified_skills
        ),
        _FaqItem(
          question: 'How do I search for talent?', // l10n: faq_q_search_talent
          answer: 'Use the Search tab (magnifying glass icon) to browse all registered talents. '
              'Filter by skill category (Design, Tech, Construction, etc.) or search by name. '
              'Each profile shows verified skills, test scores, and a completion percentage.', // l10n: faq_a_search_talent
        ),
      ],
    ),
    _FaqSection(
      category: 'Posting & Managing Jobs', // l10n: faq_jobs
      items: [
        _FaqItem(
          question: 'How do I post a job?', // l10n: faq_q_post_job
          answer: 'Tap the + icon on My Listings or use the "Post a Job" quick action on your Dashboard. '
              'Follow the 3-step wizard:\n\n'
              '1. Basic Info: Title, category, contract type, location, salary\n'
              '2. Details: Description, requirements, required skills\n'
              '3. Review: Preview and publish\n\n'
              'Your listing goes live instantly and is visible to all talents on the platform.', // l10n: faq_a_post_job
        ),
        _FaqItem(
          question: 'Can I save a job as draft?', // l10n: faq_q_draft
          answer: 'Yes! On the Review step, tap "Save as Draft" instead of "Publish Listing". '
              'You can find your draft listings in My Listings under the Draft filter tab '
              'and publish them when ready.', // l10n: faq_a_draft
        ),
        _FaqItem(
          question: 'How do I manage applications?', // l10n: faq_q_manage_applications
          answer: 'From any listing, tap "Candidates" to see all applicants. '
              'Each candidate shows their verified skills and application status. '
              'You can:\n\n'
              '• View their full profile and test scores\n'
              '• Send them a direct message\n'
              '• Schedule an interview\n'
              '• Shortlist or reject candidates', // l10n: faq_a_manage_applications
        ),
      ],
    ),
    _FaqSection(
      category: 'Interviews & Hiring', // l10n: faq_interviews
      items: [
        _FaqItem(
          question: 'How do I schedule an interview?', // l10n: faq_q_schedule
          answer: 'From a candidate\'s profile, tap "Schedule Interview". '
              'Choose the interview type (Video Call, Phone, or In Person), '
              'pick a date, time, and duration, then add a location or meeting link. '
              'The candidate will be notified automatically.', // l10n: faq_a_schedule
        ),
        _FaqItem(
          question: 'What do candidate statuses mean?', // l10n: faq_q_statuses
          answer: '• Envoyée (Sent): The candidate applied\n'
              '• Vue (Viewed): You\'ve seen their application\n'
              '• Entretien (Interview): Interview has been scheduled\n'
              '• Acceptée (Accepted): You\'ve made them an offer\n'
              '• Rejetée (Rejected): Application was declined', // l10n: faq_a_statuses
        ),
      ],
    ),
    _FaqSection(
      category: 'Subscription & Billing', // l10n: faq_billing
      items: [
        _FaqItem(
          question: 'What does the Business plan include?', // l10n: faq_q_business_plan
          answer: 'The Business plan gives you:\n\n'
              '• Unlimited job listings\n'
              '• Advanced candidate search & filters\n'
              '• Priority placement in talent search results\n'
              '• Analytics dashboard with hiring insights\n'
              '• Team collaboration features\n'
              '• Dedicated support\n\n'
              'Go to Settings > Subscription to view your plan details.', // l10n: faq_a_business_plan
        ),
        _FaqItem(
          question: 'How do I cancel my subscription?', // l10n: faq_q_cancel
          answer: 'Go to Settings > Subscription and tap "Cancel Subscription" at the bottom. '
              'Your plan remains active until the end of the current billing period. '
              'You can resubscribe at any time.', // l10n: faq_a_cancel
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
        title: Text('Help & FAQ', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: help_title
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
                        'Contact our recruiter support team', // l10n: help_contact_support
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
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
