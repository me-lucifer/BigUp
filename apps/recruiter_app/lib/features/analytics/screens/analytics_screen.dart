/// BigUp V3 Recruiter App — Analytics Dashboard (R17)
/// Overview metrics, application funnel, top performing listings,
/// and talent pool breakdown. All data is mock.
///
/// Mock data source: MockData.currentRecruiter, MockData.jobs
/// TODO(backend): Replace with analyticsRepository.getDashboardStats(recruiterId)
library;

import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _selectedPeriod = 'This Month';

  static const _periods = ['This Week', 'This Month', 'All Time'];

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from analyticsRepository.getDashboardStats(recruiterId, period: _selectedPeriod)
    final recruiter = MockData.currentRecruiter;
    final topJobs = [...MockData.jobs]..sort((a, b) => b.applicantCount.compareTo(a.applicantCount));

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Analytics', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: analytics_title
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Date range coming soon')), // l10n: date_range_soon
            ),
            tooltip: 'Date Range', // l10n: btn_date_range
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Period selector
              Row(
                children: _periods.map((period) {
                  final selected = _selectedPeriod == period;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedPeriod = period),
                      child: Container(
                        margin: EdgeInsets.only(right: period != _periods.last ? AppSpacing.xs : 0),
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.primaryLight : AppColors.surfaceWhite,
                          borderRadius: AppSpacing.borderRadiusBadge,
                          border: Border.all(color: selected ? AppColors.primaryLight : AppColors.divider),
                        ),
                        child: Text(
                          period,
                          textAlign: TextAlign.center,
                          style: AppTypography.bodySmall.copyWith(
                            color: selected ? AppColors.textOnDark : AppColors.textPrimary,
                            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Overview cards 2×2
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                childAspectRatio: 1.6,
                children: [
                  StatCard(label: 'Total Views', value: '1,247', accentColor: AppColors.primaryLight, trailingIcon: Icons.visibility), // l10n: stat_views
                  StatCard(label: 'Applications', value: '89', accentColor: AppColors.accentGold, trailingIcon: Icons.description_outlined), // l10n: stat_applications
                  StatCard(label: 'Interviews', value: '${recruiter.scheduledInterviews}', accentColor: AppColors.accentGreen, trailingIcon: Icons.calendar_today), // l10n: stat_interviews
                  const StatCard(label: 'Hires', value: '4', accentColor: AppColors.accentBlue, trailingIcon: Icons.check_circle_outline), // l10n: stat_hires
                ],
              ),

              const SizedBox(height: AppSpacing.lg),

              // Application Funnel
              const SectionHeader(title: 'Application Funnel'), // l10n: section_funnel
              Container(
                width: double.infinity,
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: const [
                    _FunnelBar(label: 'Applied', value: 89, maxValue: 89, color: AppColors.primaryLight), // l10n: funnel_applied
                    SizedBox(height: AppSpacing.sm),
                    _FunnelBar(label: 'Screened', value: 52, maxValue: 89, color: AppColors.accentBlue), // l10n: funnel_screened
                    SizedBox(height: AppSpacing.sm),
                    _FunnelBar(label: 'Interviewed', value: 18, maxValue: 89, color: AppColors.accentGold), // l10n: funnel_interviewed
                    SizedBox(height: AppSpacing.sm),
                    _FunnelBar(label: 'Hired', value: 4, maxValue: 89, color: AppColors.accentGreen), // l10n: funnel_hired
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Top Performing Listings
              const SectionHeader(title: 'Top Performing Listings'), // l10n: section_top_listings
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: topJobs.take(3).toList().asMap().entries.map((e) {
                    final job = e.value;
                    final rank = e.key + 1;
                    return Column(
                      children: [
                        Padding(
                          padding: AppSpacing.cardPadding,
                          child: Row(
                            children: [
                              SizedBox(
                                width: 24,
                                child: Text('#$rank', style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight), maxLines: 1, overflow: TextOverflow.ellipsis),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(job.title, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    Text(job.location, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('${job.applicantCount}', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                                  Text('applicants', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: applicants
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (rank < 3) const Divider(height: 1),
                      ],
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Talent Pool Breakdown
              const SectionHeader(title: 'Talent Pool Breakdown'), // l10n: section_talent_pool
              Container(
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: const [
                    _PoolRow(category: 'Design', count: 3, total: 8, color: AppColors.skillYellow), // l10n: category_design
                    SizedBox(height: AppSpacing.sm),
                    _PoolRow(category: 'Tech', count: 2, total: 8, color: AppColors.skillBlue), // l10n: category_tech
                    SizedBox(height: AppSpacing.sm),
                    _PoolRow(category: 'Construction', count: 1, total: 8, color: AppColors.skillGreen), // l10n: category_construction
                    SizedBox(height: AppSpacing.sm),
                    _PoolRow(category: 'Marketing', count: 1, total: 8, color: AppColors.skillOrange), // l10n: category_marketing
                    SizedBox(height: AppSpacing.sm),
                    _PoolRow(category: 'Other', count: 1, total: 8, color: AppColors.textSecondary), // l10n: category_other
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _FunnelBar extends StatelessWidget {
  final String label;
  final int value;
  final int maxValue;
  final Color color;

  const _FunnelBar({required this.label, required this.value, required this.maxValue, required this.color});

  @override
  Widget build(BuildContext context) {
    final ratio = maxValue > 0 ? value / maxValue : 0.0;
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: AppSpacing.borderRadiusBadge,
            child: LinearProgressIndicator(
              value: ratio,
              backgroundColor: AppColors.divider,
              color: color,
              minHeight: 12,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          width: 32,
          child: Text('$value', style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.right),
        ),
      ],
    );
  }
}

class _PoolRow extends StatelessWidget {
  final String category;
  final int count;
  final int total;
  final Color color;

  const _PoolRow({required this.category, required this.count, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    final ratio = total > 0 ? count / total : 0.0;
    return Row(
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          width: 90,
          child: Text(category, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: AppSpacing.borderRadiusBadge,
            child: LinearProgressIndicator(value: ratio, backgroundColor: AppColors.divider, color: color, minHeight: 8),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text('$count', style: AppTypography.bodySmall.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}
