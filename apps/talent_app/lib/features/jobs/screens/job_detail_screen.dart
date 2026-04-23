/// BigUp V3 Talent App — Job Detail Screen (T13)
/// Full job listing — company, description, requirements, skills, salary.
/// Sticky "Apply Now" button at bottom. Disabled if already applied.
///
/// Receives job ID from route param: /jobs/:id
/// Mock data source: MockData.jobs, MockData.talentApplications
/// TODO(backend): Replace with jobRepository.getJobById(jobId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class JobDetailScreen extends StatelessWidget {
  const JobDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jobId = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch from jobRepository.getJobById(jobId)
    final job = MockData.jobs.firstWhere(
      (j) => j.id == jobId,
      orElse: () => MockData.jobs.first,
    );
    // Check if talent has already applied to this job
    final hasApplied = MockData.talentApplications.any((a) => a.jobId == jobId);

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Job saved')), // l10n: job_saved
            ),
            tooltip: 'Save Job', // l10n: btn_save_job
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Share coming soon')), // l10n: share_coming_soon
            ),
            tooltip: 'Share', // l10n: btn_share
          ),
        ],
      ),
      // Sticky apply button at bottom
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: const BoxDecoration(
          color: AppColors.surfaceWhite,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: Offset(0, -2))],
        ),
        child: hasApplied
            ? SecondaryButton(
                label: 'Already Applied ✓', // l10n: btn_already_applied
                onTap: null, // Disabled
              )
            : PrimaryButton(
                label: 'Apply Now', // l10n: btn_apply
                icon: Icons.send,
                onTap: () => context.push('/jobs/${job.id}/applied'),
              ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Company header ───────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Company initial placeholder
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        job.company.substring(0, 1),
                        style: AppTypography.titleLarge.copyWith(color: AppColors.primaryLight),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(job.title, style: AppTypography.titleLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: AppSpacing.xs),
                        Text(job.company, style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, color: AppColors.textSecondary, size: 14),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                '${job.location}, ${job.country}${job.countryFlag != null ? ' ${job.countryFlag}' : ''}',
                                style: AppTypography.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Quick info tags ──────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _InfoTag(icon: Icons.work_outline, text: job.contractType),
                  _InfoTag(icon: Icons.category_outlined, text: job.category),
                  if (job.salaryRange != null) _InfoTag(icon: Icons.payments_outlined, text: job.salaryRange!),
                  _InfoTag(icon: Icons.people_outline, text: '${job.applicantCount} applicants'),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Description ──────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Job Description', style: AppTypography.titleMedium), // l10n: job_description
                  const SizedBox(height: AppSpacing.sm),
                  Text(job.description, style: AppTypography.bodyMedium, maxLines: 15, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Requirements ─────────────────────────────────────────
            if (job.requirements.isNotEmpty)
              Padding(
                padding: AppSpacing.screenPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Requirements', style: AppTypography.titleMedium), // l10n: job_requirements
                    const SizedBox(height: AppSpacing.sm),
                    ...job.requirements.map((req) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 18),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(child: Text(req, style: AppTypography.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    )),
                  ],
                ),
              ),

            if (job.requirements.isNotEmpty) const SizedBox(height: AppSpacing.lg),

            // ── Required skills ──────────────────────────────────────
            if (job.requiredSkills.isNotEmpty)
              Padding(
                padding: AppSpacing.screenPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Required Skills', style: AppTypography.titleMedium), // l10n: job_skills
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: job.requiredSkills.map((skill) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            skill,
                            style: AppTypography.bodySmall.copyWith(color: AppColors.primaryLight),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: AppSpacing.lg),

            // ── Posted date ──────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Text(
                'Posted ${_daysAgo(job.postedDate)}', // l10n: job_posted
                style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
              ),
            ),

            const SizedBox(height: 100), // Space for sticky bottom button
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

class _InfoTag extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoTag({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 14),
          const SizedBox(width: AppSpacing.xs),
          Text(text, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
