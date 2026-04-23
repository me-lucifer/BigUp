/// BigUp V3 Talent App — My Applications Screen (T15)
/// List of jobs the talent has applied to with status badges.
/// Status colors: Sent (gray), Viewed (purple), Interview (gold), Accepted (green), Rejected (red).
///
/// Mock data source: MockData.talentApplications, MockData.jobs
/// TODO(backend): Replace with jobRepository.getTalentApplications(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class MyApplicationsScreen extends StatelessWidget {
  /// When true, renders without its own Scaffold (for embedding in bottom nav tabs).
  final bool embedded;

  const MyApplicationsScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from jobRepository.getTalentApplications(userId)
    final applications = MockData.talentApplications;

    final body = applications.isEmpty
        ? const EmptyState(
            icon: Icons.inbox,
            title: 'No Applications', // l10n: empty_applications_title
            subtitle: 'Apply to jobs to see them here.', // l10n: empty_applications_subtitle
          )
        : ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: applications.length,
            itemBuilder: (context, index) {
              final application = applications[index];
              // Look up the job for display info
              final job = MockData.jobs.firstWhere(
                (j) => j.id == application.jobId,
                orElse: () => MockData.jobs.first,
              );
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _ApplicationCard(
                  application: application,
                  job: job,
                  onTap: () => context.push('/jobs/${job.id}'),
                ),
              );
            },
          );

    if (embedded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg, bottom: AppSpacing.sm),
              child: Text('My Missions', style: AppTypography.titleMedium), // l10n: missions_title
            ),
          ),
          Expanded(child: body),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('My Applications', style: AppTypography.titleMedium), // l10n: my_applications_title
      ),
      body: body,
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _ApplicationCard extends StatelessWidget {
  final JobApplication application;
  final Job job;
  final VoidCallback onTap;

  const _ApplicationCard({
    required this.application,
    required this.job,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Job info + status badge
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      job.company.substring(0, 1),
                      style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(job.title, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(job.company, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                _StatusBadge(status: application.status),
              ],
            ),

            const SizedBox(height: AppSpacing.md),
            const Divider(color: AppColors.divider),
            const SizedBox(height: AppSpacing.sm),

            // Location + applied date
            Row(
              children: [
                const Icon(Icons.location_on_outlined, color: AppColors.textSecondary, size: 14),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    '${job.location}, ${job.country}',
                    style: AppTypography.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  'Applied ${_daysAgo(application.appliedDate)}', // l10n: applied_date
                  style: AppTypography.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _daysAgo(DateTime date) {
    final diff = DateTime.now().difference(date).inDays;
    if (diff == 0) return 'today';
    if (diff == 1) return '1 day ago';
    return '$diff days ago';
  }
}

class _StatusBadge extends StatelessWidget {
  final ApplicationStatus status;

  const _StatusBadge({required this.status});

  String get _label {
    switch (status) {
      case ApplicationStatus.envoyee: return 'Sent'; // l10n: status_sent
      case ApplicationStatus.vue: return 'Viewed'; // l10n: status_viewed
      case ApplicationStatus.entretien: return 'Interview'; // l10n: status_interview
      case ApplicationStatus.acceptee: return 'Accepted'; // l10n: status_accepted
      case ApplicationStatus.rejetee: return 'Rejected'; // l10n: status_rejected
    }
  }

  Color get _color {
    switch (status) {
      case ApplicationStatus.envoyee: return AppColors.textSecondary;
      case ApplicationStatus.vue: return AppColors.primaryLight;
      case ApplicationStatus.entretien: return AppColors.accentGold;
      case ApplicationStatus.acceptee: return AppColors.accentGreen;
      case ApplicationStatus.rejetee: return AppColors.accentRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _label,
        style: AppTypography.labelSmall.copyWith(color: _color),
      ),
    );
  }
}
