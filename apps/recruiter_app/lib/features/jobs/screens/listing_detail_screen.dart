/// BigUp V3 Recruiter App — Listing Detail Screen (R10)
/// Full view of a job listing: header with stats, description,
/// requirements, skills, applicant preview. Sticky CTA bottom bar.
///
/// Mock data source: MockData.jobs — resolved by path param :id
/// TODO(backend): Replace with jobsRepository.getJobById(id)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch from jobsRepository.getJobById(id)
    final job = MockData.jobs.firstWhere(
      (j) => j.id == id,
      orElse: () => MockData.jobs.first,
    );

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Gradient Header ─────────────────────────────────────
            GradientHeader(
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => context.pop(),
                      ),
                      Expanded(
                        child: Text(
                          'Listing Detail', // l10n: listing_detail_title
                          style: AppTypography.titleMedium.copyWith(color: Colors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert, color: Colors.white),
                        onSelected: (val) {
                          if (val == 'edit') {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Edit coming soon'))); // l10n: edit_coming_soon
                          } else if (val == 'close') {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Listing closed'))); // l10n: listing_closed
                          } else if (val == 'delete') {
                            _showDeleteDialog(context);
                          }
                        },
                        itemBuilder: (_) => [
                          const PopupMenuItem(value: 'edit', child: Text('Edit')), // l10n: action_edit
                          const PopupMenuItem(value: 'close', child: Text('Close Listing')), // l10n: action_close
                          const PopupMenuItem(value: 'delete', child: Text('Delete')), // l10n: action_delete
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _ListingStatusBadge(status: job.status),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    job.title,
                    style: AppTypography.titleLarge.copyWith(color: Colors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    job.company,
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textOnDark70),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on, size: 14, color: AppColors.textOnDark70),
                      const SizedBox(width: 4),
                      Text(
                        '${job.location}, ${job.country}',
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // Quick stats
            _buildQuickStats(job),

            const SizedBox(height: AppSpacing.lg),

            // Detail rows
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                children: [
                  _DetailRow(icon: Icons.category_outlined, label: 'Category', value: job.category), // l10n: field_category
                  _DetailRow(icon: Icons.work_outline, label: 'Contract', value: job.contractType), // l10n: field_contract
                  _DetailRow(icon: Icons.payments_outlined, label: 'Salary', value: job.salaryRange ?? 'Not specified'), // l10n: field_salary, not_specified
                  _DetailRow(
                    icon: Icons.calendar_today,
                    label: 'Posted', // l10n: field_posted
                    value: '${job.postedDate.day}/${job.postedDate.month}/${job.postedDate.year}',
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            SectionHeader(title: 'Description'), // l10n: section_description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(job.description, style: AppTypography.bodyMedium, maxLines: 10, overflow: TextOverflow.ellipsis),
            ),

            if (job.requirements.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Requirements'), // l10n: section_requirements
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: job.requirements.map((req) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 16),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(child: Text(req, style: AppTypography.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],

            if (job.requiredSkills.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Required Skills'), // l10n: section_skills
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: job.requiredSkills.map((skill) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withValues(alpha: 0.1),
                        borderRadius: AppSpacing.borderRadiusBadge,
                      ),
                      child: Text(skill, style: AppTypography.bodySmall.copyWith(color: AppColors.primaryLight), maxLines: 1, overflow: TextOverflow.ellipsis),
                    );
                  }).toList(),
                ),
              ),
            ],

            const SizedBox(height: AppSpacing.lg),

            SectionHeader(
              title: 'Applicants', // l10n: section_applicants
              actionText: 'View All', // l10n: see_all
              onAction: () => context.push(RecruiterRoutes.candidateList.replaceAll(':id', job.id)),
            ),
            _buildApplicantPreview(context, job),

            const SizedBox(height: 100), // space for bottom bar
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context, job),
    );
  }

  Widget _buildQuickStats(Job job) {
    final daysActive = DateTime.now().difference(job.postedDate).inDays;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(child: _StatItem(label: 'Applicants', value: '${job.applicantCount}')), // l10n: stat_applicants
            const VerticalDivider(width: 1),
            const Expanded(child: _StatItem(label: 'Views', value: '124')), // l10n: stat_views — hardcoded mock
            const VerticalDivider(width: 1),
            Expanded(child: _StatItem(label: 'Days Active', value: '$daysActive')), // l10n: stat_days
          ],
        ),
      ),
    );
  }

  Widget _buildApplicantPreview(BuildContext context, Job job) {
    final count = job.applicantCount.clamp(0, 8);
    final talents = MockData.talentProfiles.take(count).toList(); // TODO(backend): Fetch real applicants
    final shown = talents.take(5).toList();
    final extra = count > 5 ? count - 5 : 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        children: [
          ...shown.asMap().entries.map((e) {
            return Transform.translate(
              offset: Offset(e.key * -8.0, 0),
              child: UserAvatar(name: e.value.name, radius: 20),
            );
          }),
          if (extra > 0)
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text('+$extra', style: AppTypography.labelSmall.copyWith(color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            '${job.applicantCount} applicants', // l10n: applicant_count
            style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, Job job) {
    return Container(
      padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md, bottom: AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: 'View Candidates', // l10n: btn_view_candidates
                onTap: () => context.push(RecruiterRoutes.candidateList.replaceAll(':id', job.id)),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: PrimaryButton(
                label: 'Share Listing', // l10n: btn_share
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link copied to clipboard!')), // l10n: link_copied
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Listing?'), // l10n: delete_listing_title
        content: const Text('This listing will be permanently removed.'), // l10n: delete_listing_body
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'), // l10n: btn_cancel
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.accentRed),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Listing deleted')), // l10n: listing_deleted
              );
              context.pop();
            },
            child: const Text('Delete'), // l10n: btn_delete
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _ListingStatusBadge extends StatelessWidget {
  final ListingStatus status;
  const _ListingStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (status) {
      case ListingStatus.active:
        color = AppColors.accentGreen;
        label = 'Active'; // l10n: status_active
        break;
      case ListingStatus.draft:
        color = AppColors.accentGold;
        label = 'Draft'; // l10n: status_draft
        break;
      case ListingStatus.closed:
        color = AppColors.textSecondary;
        label = 'Closed'; // l10n: status_closed
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: AppSpacing.borderRadiusBadge,
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(color: color, fontWeight: FontWeight.w700),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
        Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primaryLight),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(value, style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }
}
