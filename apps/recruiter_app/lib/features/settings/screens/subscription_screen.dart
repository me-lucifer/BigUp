/// BigUp V3 Recruiter App — Subscription Management Screen (R21)
/// Shows active plan status, included features, monthly usage stats,
/// and options to change or cancel the subscription.
///
/// Mock data source: MockData.currentRecruiter
/// TODO(backend): Replace with subscriptionRepository.getSubscriptionStatus(recruiterId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  static const _features = [
    _Feature(icon: Icons.work_outline, label: 'Unlimited Job Postings'), // l10n: feature_unlimited_posts
    _Feature(icon: Icons.people_outline, label: 'Access to Full Talent Pool'), // l10n: feature_talent_pool
    _Feature(icon: Icons.analytics_outlined, label: 'Advanced Analytics'), // l10n: feature_analytics
    _Feature(icon: Icons.mail_outline, label: 'Unlimited Messaging'), // l10n: feature_messaging
    _Feature(icon: Icons.verified_outlined, label: 'Verified Company Badge'), // l10n: feature_badge
    _Feature(icon: Icons.search, label: 'Priority Search Placement'), // l10n: feature_priority
    _Feature(icon: Icons.download_outlined, label: 'Export Candidate Data'), // l10n: feature_export
  ];

  void _showCancelDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Subscription?'), // l10n: cancel_sub_title
        content: const Text('You will lose access to premium features at the end of your billing period.'), // l10n: cancel_sub_body
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Keep Plan'), // l10n: btn_keep_plan
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.accentRed),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Subscription cancelled')), // l10n: sub_cancelled
              );
            },
            child: const Text('Cancel'), // l10n: btn_cancel
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from subscriptionRepository.getSubscriptionStatus(recruiterId)
    final recruiter = MockData.currentRecruiter;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: CustomScrollView(
        slivers: [
          // Hero header
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryLight, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => context.pop(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.workspace_premium, color: AppColors.accentGold, size: 48),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text('BigUp Business', style: AppTypography.displayLarge.copyWith(color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: subscription_title
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withValues(alpha: 0.2),
                        borderRadius: AppSpacing.borderRadiusBadge,
                        border: Border.all(color: AppColors.accentGold),
                      ),
                      child: Text(
                        'Active Plan: Annual', // l10n: active_plan
                        style: AppTypography.bodySmall.copyWith(color: AppColors.accentGold, fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Renews on May 15, 2026', // l10n: renews_on — hardcoded mock
                      style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ),

          // Current plan card
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Plan', style: AppTypography.titleMedium), // l10n: your_plan
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    width: double.infinity,
                    padding: AppSpacing.cardPadding,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: AppSpacing.borderRadiusCard,
                      border: Border.all(color: AppColors.accentGold, width: 2),
                      boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('Business Annual', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis)), // l10n: plan_business_annual
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                              decoration: BoxDecoration(color: AppColors.accentGreen.withValues(alpha: 0.1), borderRadius: AppSpacing.borderRadiusBadge),
                              child: Text('ACTIVE', style: AppTypography.labelSmall.copyWith(color: AppColors.accentGreen, fontWeight: FontWeight.w700)), // l10n: badge_active
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text('45,000 XOF / year', style: AppTypography.titleSmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: plan_price
                        const SizedBox(height: AppSpacing.xs),
                        Text('Next billing: May 15, 2026', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: next_billing — hardcoded mock
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Features included
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('What\'s Included', style: AppTypography.titleMedium), // l10n: whats_included
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: AppSpacing.borderRadiusCard,
                      boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      children: _features.map((f) {
                        return Container(
                          padding: AppSpacing.cardPadding,
                          decoration: const BoxDecoration(
                            border: Border(bottom: BorderSide(color: AppColors.divider, width: 0.5)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 20),
                              const SizedBox(width: AppSpacing.sm),
                              Icon(f.icon, size: 18, color: AppColors.primaryLight),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(child: Text(f.label, style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Usage stats
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('This Month\'s Usage', style: AppTypography.titleMedium), // l10n: usage_title
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: AppSpacing.cardPadding,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: AppSpacing.borderRadiusCard,
                      boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      children: [
                        _UsageRow(label: 'Jobs Posted', value: '${recruiter.publishedListings} / Unlimited', progress: recruiter.publishedListings / 20), // l10n: usage_jobs
                        const Divider(height: AppSpacing.lg),
                        const _UsageRow(label: 'Messages Sent', value: '156 / Unlimited', progress: 0.6), // l10n: usage_messages
                        const Divider(height: AppSpacing.lg),
                        const _UsageRow(label: 'Profile Views', value: '1,247'), // l10n: usage_views
                        const Divider(height: AppSpacing.lg),
                        _UsageRow(label: 'Interviews Scheduled', value: '${recruiter.scheduledInterviews}'), // l10n: usage_interviews
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Actions
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.xl, bottom: AppSpacing.md),
              child: Column(
                children: [
                  SecondaryButton(
                    label: 'Change Plan', // l10n: btn_change_plan
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Plan changes coming soon')), // l10n: plan_changes_soon
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Center(
                    child: TextButton(
                      onPressed: () => _showCancelDialog(context),
                      child: Text('Cancel Subscription', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)), // l10n: btn_cancel_sub
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Footer
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(bottom: AppSpacing.xl),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock, size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: AppSpacing.xs),
                      Text('Cancel anytime. No hidden fees.', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: sub_cancel_note
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Payment via mobile money (Orange, MTN, Moov)', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: sub_payment_note
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data & sub-widgets ────────────────────────────────────────────────────────

class _Feature {
  final IconData icon;
  final String label;
  const _Feature({required this.icon, required this.label});
}

class _UsageRow extends StatelessWidget {
  final String label;
  final String value;
  final double? progress;

  const _UsageRow({required this.label, required this.value, this.progress});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
            Text(value, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
        if (progress != null) ...[
          const SizedBox(height: AppSpacing.xs),
          ClipRRect(
            borderRadius: AppSpacing.borderRadiusBadge,
            child: LinearProgressIndicator(
              value: progress!.clamp(0.0, 1.0),
              backgroundColor: AppColors.divider,
              color: AppColors.primaryLight,
              minHeight: 6,
            ),
          ),
        ],
      ],
    );
  }
}
