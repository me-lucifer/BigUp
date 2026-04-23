/// BigUp V3 Recruiter App — My Listings Screen (R09)
/// Displays all job listings with status filter tabs.
/// Supports View, Candidates, and Edit actions per listing.
///
/// Mock data source: MockData.jobs
/// TODO(backend): Replace with jobsRepository.getListingsByRecruiterId(recruiterId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({super.key});

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {
  ListingStatus? _statusFilter;

  List<Job> get _filteredListings {
    // TODO(backend): Fetch from jobsRepository.getListingsByRecruiterId()
    final jobs = MockData.jobs;
    if (_statusFilter == null) return jobs;
    return jobs.where((j) => j.status == _statusFilter).toList();
  }

  int _countByStatus(ListingStatus? status) {
    if (status == null) return MockData.jobs.length;
    return MockData.jobs.where((j) => j.status == status).length;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredListings;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('My Listings', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: my_listings_title
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Post new listing', // l10n: tooltip_post_new
            onPressed: () => context.push(RecruiterRoutes.postJobStep1),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status filter chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                _StatusFilterChip(
                  label: 'All (${_countByStatus(null)})', // l10n: filter_all
                  selected: _statusFilter == null,
                  onTap: () => setState(() => _statusFilter = null),
                ),
                _StatusFilterChip(
                  label: 'Active (${_countByStatus(ListingStatus.active)})', // l10n: filter_active
                  selected: _statusFilter == ListingStatus.active,
                  onTap: () => setState(() => _statusFilter = ListingStatus.active),
                ),
                _StatusFilterChip(
                  label: 'Draft (${_countByStatus(ListingStatus.draft)})', // l10n: filter_draft
                  selected: _statusFilter == ListingStatus.draft,
                  onTap: () => setState(() => _statusFilter = ListingStatus.draft),
                ),
                _StatusFilterChip(
                  label: 'Closed (${_countByStatus(ListingStatus.closed)})', // l10n: filter_closed
                  selected: _statusFilter == ListingStatus.closed,
                  onTap: () => setState(() => _statusFilter = ListingStatus.closed),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text(
              '${filtered.length} listings', // l10n: listings_count
              style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: filtered.isEmpty
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const EmptyState(
                        icon: Icons.work_outline,
                        title: 'No listings yet', // l10n: empty_listings_title
                        subtitle: 'Post your first job to start finding talent.', // l10n: empty_listings_subtitle
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                        child: PrimaryButton(
                          label: 'Post a Job', // l10n: btn_post_job
                          onTap: () => context.push(RecruiterRoutes.postJobStep1),
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final job = filtered[index];
                      return _ListingCard(
                        job: job,
                        onTap: () => context.push(RecruiterRoutes.listingDetail.replaceAll(':id', job.id)),
                        onCandidates: () => context.push(RecruiterRoutes.candidateList.replaceAll(':id', job.id)),
                        onEdit: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Edit coming soon')), // l10n: edit_coming_soon
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _StatusFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _StatusFilterChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryLight : AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusBadge,
          border: Border.all(color: selected ? AppColors.primaryLight : AppColors.divider),
        ),
        child: Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: selected ? AppColors.textOnDark : AppColors.textPrimary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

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
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppSpacing.borderRadiusBadge,
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(color: color, fontWeight: FontWeight.w600),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _ListingCard extends StatelessWidget {
  final Job job;
  final VoidCallback onTap;
  final VoidCallback onCandidates;
  final VoidCallback onEdit;

  const _ListingCard({
    required this.job,
    required this.onTap,
    required this.onCandidates,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withValues(alpha: 0.1),
                    borderRadius: AppSpacing.borderRadiusSmall,
                  ),
                  child: Center(
                    child: Text(
                      job.company.substring(0, 1).toUpperCase(),
                      style: AppTypography.titleMedium.copyWith(color: AppColors.primaryLight),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(job.title, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(job.company, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 12, color: AppColors.textSecondary),
                          const SizedBox(width: 2),
                          Expanded(
                            child: Text(job.location, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _ListingStatusBadge(status: job.status),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${job.applicantCount} applicants', // l10n: applicant_count
                      style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            const Divider(height: 1),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.visibility_outlined, size: 16),
                  label: Text('View', style: AppTypography.bodySmall), // l10n: btn_view
                  style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
                ),
                TextButton.icon(
                  onPressed: onCandidates,
                  icon: const Icon(Icons.people_outline, size: 16),
                  label: Text('Candidates', style: AppTypography.bodySmall), // l10n: btn_candidates
                  style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
                ),
                TextButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: Text('Edit', style: AppTypography.bodySmall), // l10n: btn_edit
                  style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
