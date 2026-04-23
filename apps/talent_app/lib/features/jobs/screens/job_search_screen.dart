/// BigUp V3 Talent App — Job Search Screen (T11)
/// Browse and search available job opportunities.
/// Search bar + category filter chips + filtered job list.
///
/// Mock data source: MockData.jobs
/// TODO(backend): Replace with jobRepository.getJobs(query, category, contractType)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class JobSearchScreen extends StatefulWidget {
  /// When true, renders without its own Scaffold (for embedding in bottom nav tabs).
  final bool embedded;

  const JobSearchScreen({super.key, this.embedded = false});

  @override
  State<JobSearchScreen> createState() => _JobSearchScreenState();
}

class _JobSearchScreenState extends State<JobSearchScreen> {
  String _searchQuery = '';
  String? _selectedCategory; // null = All

  static const _categories = ['Design', 'Tech', 'Marketing', 'Construction', 'Media'];

  List<Job> get _filteredJobs {
    var jobs = MockData.jobs;
    if (_selectedCategory != null) {
      jobs = jobs.where((j) => j.category == _selectedCategory).toList();
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      jobs = jobs.where((j) {
        return j.title.toLowerCase().contains(q) || j.company.toLowerCase().contains(q);
      }).toList();
    }
    return jobs;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredJobs;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Inline header when embedded ───────────────────────────
        if (widget.embedded)
          SafeArea(
            bottom: false,
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg, bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Find Opportunities', style: AppTypography.titleMedium), // l10n: jobs_title
                  ),
                  IconButton(
                    icon: const Icon(Icons.bookmark_outline),
                    onPressed: () => context.push(TalentRoutes.myApplications),
                    tooltip: 'My Applications', // l10n: my_applications
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(height: AppSpacing.sm),

        // ── Search bar ────────────────────────────────────────────
        Padding(
          padding: AppSpacing.screenPadding,
          child: SearchBarCustom(
            hintText: 'Search jobs, companies...', // l10n: jobs_search_hint
            onChanged: (val) => setState(() => _searchQuery = val),
            hasFilter: true,
            onFilterTap: () => context.push(TalentRoutes.jobFilters),
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        // ── Category filter chips ─────────────────────────────────
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            children: [
              // "All" chip
              _FilterChip(
                label: 'All', // l10n: filter_all
                isSelected: _selectedCategory == null,
                onTap: () => setState(() => _selectedCategory = null),
              ),
              ..._categories.map((cat) => _FilterChip(
                label: cat,
                isSelected: _selectedCategory == cat,
                onTap: () => setState(() {
                  _selectedCategory = _selectedCategory == cat ? null : cat;
                }),
              )),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        // ── Results count ─────────────────────────────────────────
        Padding(
          padding: AppSpacing.screenPadding,
          child: Text(
            '${filtered.length} opportunities found', // l10n: jobs_count
            style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        // ── Job list ──────────────────────────────────────────────
        Expanded(
          child: filtered.isEmpty
              ? const EmptyState(
                  icon: Icons.work_off,
                  title: 'No Jobs Found', // l10n: empty_jobs_title
                  subtitle: 'Try adjusting your search or filters.', // l10n: empty_jobs_subtitle
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final job = filtered[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: OpportunityCard(
                        job: job,
                        onTap: () => context.push('/jobs/${job.id}'),
                      ),
                    );
                  },
                ),
        ),
      ],
    );

    if (widget.embedded) return body;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Find Opportunities', style: AppTypography.titleMedium), // l10n: jobs_title
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            onPressed: () => context.push(TalentRoutes.myApplications),
            tooltip: 'My Applications', // l10n: my_applications
          ),
        ],
      ),
      body: body,
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        margin: const EdgeInsets.only(right: AppSpacing.sm),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? AppColors.primaryLight : AppColors.divider),
        ),
        child: Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: isSelected ? AppColors.textOnDark : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
