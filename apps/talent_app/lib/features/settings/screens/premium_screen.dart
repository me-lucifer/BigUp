/// BigUp V3 Talent App — Premium Subscription Screen
/// Shows premium plans with feature comparison and mock subscribe flow.
/// BigUp Premium unlocks unlimited test retakes, priority placement,
/// advanced analytics, and direct recruiter messaging.
///
/// TODO(backend): Integrate subscription API and payment gateway
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  int _selectedPlanIndex = 1; // Default to annual (best value)
  bool _isProcessing = false;

  static const _plans = [
    _Plan(
      name: 'Monthly', // l10n: plan_monthly
      price: '2,500 XOF',
      period: '/month', // l10n: per_month
      savings: null,
    ),
    _Plan(
      name: 'Annual', // l10n: plan_annual
      price: '20,000 XOF',
      period: '/year', // l10n: per_year
      savings: 'Save 33%', // l10n: save_33
    ),
    _Plan(
      name: 'Weekly', // l10n: plan_weekly
      price: '750 XOF',
      period: '/week', // l10n: per_week
      savings: null,
    ),
  ];

  static const _features = [
    _FeatureCompare(
      feature: 'Psychometry Tests', // l10n: feature_tests
      free: '3 per month', // l10n: free_tests
      premium: 'Unlimited', // l10n: premium_tests
      icon: Icons.quiz_outlined,
    ),
    _FeatureCompare(
      feature: 'Test Retakes', // l10n: feature_retakes
      free: '7-day cooldown', // l10n: free_retakes
      premium: 'Anytime', // l10n: premium_retakes
      icon: Icons.refresh,
    ),
    _FeatureCompare(
      feature: 'Recruiter Visibility', // l10n: feature_visibility
      free: 'Standard', // l10n: free_visibility
      premium: 'Priority placement', // l10n: premium_visibility
      icon: Icons.visibility_outlined,
    ),
    _FeatureCompare(
      feature: 'Skill Analytics', // l10n: feature_analytics
      free: 'Basic scores', // l10n: free_analytics
      premium: 'Detailed insights', // l10n: premium_analytics
      icon: Icons.analytics_outlined,
    ),
    _FeatureCompare(
      feature: 'Certificates', // l10n: feature_certificates
      free: 'Standard', // l10n: free_certificates
      premium: 'Gold-verified badge', // l10n: premium_certificates
      icon: Icons.workspace_premium_outlined,
    ),
    _FeatureCompare(
      feature: 'Direct Messages', // l10n: feature_messages
      free: '5 per month', // l10n: free_messages
      premium: 'Unlimited', // l10n: premium_messages
      icon: Icons.mail_outline,
    ),
    _FeatureCompare(
      feature: 'Job Applications', // l10n: feature_applications
      free: '10 per month', // l10n: free_applications
      premium: 'Unlimited + priority', // l10n: premium_applications
      icon: Icons.work_outline,
    ),
  ];

  void _onSubscribe() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isProcessing = false);
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.accentGold.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.workspace_premium, color: AppColors.accentGold, size: 40),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Welcome to Premium!', // l10n: premium_welcome
              style: AppTypography.titleMedium,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'You now have access to unlimited tests, priority placement, '
              'and all premium features.', // l10n: premium_welcome_body
              style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.pop();
            },
            child: const Text('Start Exploring'), // l10n: btn_start_exploring
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: CustomScrollView(
        slivers: [
          // ── Hero header ─────────────────────────────────────────────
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
                    // App bar row
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => context.pop(),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => context.pop(),
                            child: Text(
                              'Maybe Later', // l10n: btn_maybe_later
                              style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Crown icon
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

                    Text(
                      'BigUp Premium', // l10n: premium_title
                      style: AppTypography.displayLarge.copyWith(color: Colors.white),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                      child: Text(
                        'Unlock your full potential with unlimited tests, '
                        'priority placement, and advanced career tools.', // l10n: premium_subtitle
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.textOnDark70),
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
          ),

          // ── Plan selector ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Choose Your Plan', style: AppTypography.titleMedium), // l10n: choose_plan
                  const SizedBox(height: AppSpacing.md),
                  ...List.generate(_plans.length, (i) {
                    final plan = _plans[i];
                    final isSelected = i == _selectedPlanIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedPlanIndex = i),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                        padding: AppSpacing.cardPadding,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceWhite,
                          borderRadius: AppSpacing.borderRadiusCard,
                          border: Border.all(
                            color: isSelected ? AppColors.accentGold : AppColors.divider,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected ? AppColors.accentGold : AppColors.textSecondary,
                                  width: 2,
                                ),
                                color: isSelected ? AppColors.accentGold : Colors.transparent,
                              ),
                              child: isSelected
                                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                                  : null,
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(plan.name, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                  Text(
                                    '${plan.price} ${plan.period}',
                                    style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            if (plan.savings != null)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.accentGreen.withValues(alpha: 0.1),
                                  borderRadius: AppSpacing.borderRadiusBadge,
                                ),
                                child: Text(
                                  plan.savings!,
                                  style: AppTypography.labelSmall.copyWith(color: AppColors.accentGreen),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          // ── Feature comparison ──────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('What You Get', style: AppTypography.titleMedium), // l10n: what_you_get
                  const SizedBox(height: AppSpacing.md),

                  // Table header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.05),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text('Feature', style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: col_feature
                        ),
                        Expanded(
                          flex: 2,
                          child: Text('Free', style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: col_free
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Premium',
                            style: AppTypography.labelSmall.copyWith(color: AppColors.accentGold, fontWeight: FontWeight.w700),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ), // l10n: col_premium
                        ),
                      ],
                    ),
                  ),

                  // Feature rows
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
                      boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
                    ),
                    child: Column(
                      children: _features.map((f) => _FeatureRow(feature: f)).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Subscribe button ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.xl, bottom: AppSpacing.md),
              child: PrimaryButton(
                label: 'Subscribe to Premium', // l10n: btn_subscribe
                isLoading: _isProcessing,
                onTap: _isProcessing ? null : _onSubscribe,
              ),
            ),
          ),

          // ── Footer ──────────────────────────────────────────────────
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
                      Text(
                        'Cancel anytime. No hidden fees.', // l10n: premium_cancel
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Payment via mobile money (Orange, MTN, Moov)', // l10n: premium_payment_note
                    style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data classes ──────────────────────────────────────────────────────────────

class _Plan {
  final String name;
  final String price;
  final String period;
  final String? savings;
  const _Plan({required this.name, required this.price, required this.period, this.savings});
}

class _FeatureCompare {
  final String feature;
  final String free;
  final String premium;
  final IconData icon;
  const _FeatureCompare({required this.feature, required this.free, required this.premium, required this.icon});
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _FeatureRow extends StatelessWidget {
  final _FeatureCompare feature;
  const _FeatureRow({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Icon(feature.icon, size: 16, color: AppColors.primaryLight),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    feature.feature,
                    style: AppTypography.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              feature.free,
              style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              feature.premium,
              style: AppTypography.bodySmall.copyWith(color: AppColors.accentGold, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
