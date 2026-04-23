/// BigUp V3 Recruiter App — Candidate Detail Screen (R12)
/// Full candidate profile view with application status bar, stats,
/// skills, recruiter notes, and activity timeline. Sticky bottom CTA.
///
/// Mock data source: MockData.talentProfiles — resolved by path param :cid
/// TODO(backend): Replace with candidateRepository.getCandidateDetail(cid, jobId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class CandidateDetailScreen extends StatelessWidget {
  const CandidateDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cid = GoRouterState.of(context).pathParameters['cid'] ?? '';
    // TODO(backend): Fetch from candidateRepository.getCandidateDetail(cid)
    final talent = MockData.talentProfiles.firstWhere(
      (t) => t.id == cid,
      orElse: () => MockData.talentProfiles.first,
    );
    // Hardcoded mock status for prototype
    const status = ApplicationStatus.entretien;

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
                          'Candidate', // l10n: candidate_title
                          style: AppTypography.titleMedium.copyWith(color: Colors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert, color: Colors.white),
                        onSelected: (val) {
                          if (val == 'shortlist') {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Candidate shortlisted'))); // l10n: candidate_shortlisted
                          } else if (val == 'reject') {
                            _showRejectDialog(context);
                          }
                        },
                        itemBuilder: (_) => [
                          const PopupMenuItem(value: 'shortlist', child: Text('Shortlist')), // l10n: action_shortlist
                          const PopupMenuItem(value: 'reject', child: Text('Reject')), // l10n: action_reject
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  UserAvatar(name: talent.name, photoUrl: talent.photoUrl, radius: 48),
                  const SizedBox(height: AppSpacing.xs),
                  VerifiedBadge(type: talent.badge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(talent.name, style: AppTypography.titleLarge.copyWith(color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
                  Text(talent.title, style: AppTypography.bodyMedium.copyWith(color: AppColors.textOnDark70), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on, size: 14, color: AppColors.textOnDark70),
                      const SizedBox(width: 4),
                      Text(talent.location, style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ],
              ),
            ),

            // ── Status Banner ────────────────────────────────────────
            _ApplicationStatusBar(status: status),

            const SizedBox(height: AppSpacing.lg),

            // ── Stats Row ───────────────────────────────────────────
            _buildStatsRow(talent),

            const SizedBox(height: AppSpacing.lg),

            // ── Bio ─────────────────────────────────────────────────
            if (talent.bio != null) ...[
              const SectionHeader(title: 'About'), // l10n: section_about
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Text(talent.bio!, style: AppTypography.bodyMedium, maxLines: 6, overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // ── Skills ──────────────────────────────────────────────
            const SectionHeader(title: 'Verified Skills'), // l10n: section_skills
            ...talent.skills.map((skill) => Container(
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
              padding: AppSpacing.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: AppSpacing.borderRadiusCard,
                boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
              ),
              child: Row(
                children: [
                  Container(width: 4, height: 40, decoration: BoxDecoration(color: skill.color, borderRadius: AppSpacing.borderRadiusBadge)),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(skill.name, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(skill.level.name, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 18),
                  const SizedBox(width: AppSpacing.xs),
                  Text('${(skill.percentage * 100).toInt()}%', style: AppTypography.titleSmall.copyWith(color: skill.color), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            )),

            const SizedBox(height: AppSpacing.lg),

            // ── Recruiter Notes ─────────────────────────────────────
            const SectionHeader(title: 'Recruiter Notes'), // l10n: section_notes
            Container(
              margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              padding: AppSpacing.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: AppSpacing.borderRadiusCard,
                boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Strong candidate. Good portfolio. Schedule technical interview.', // l10n: mock_note
                    style: AppTypography.bodyMedium,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Notes coming soon'))), // l10n: notes_coming_soon
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    label: Text('Add Note', style: AppTypography.bodySmall), // l10n: btn_add_note
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Activity Timeline ────────────────────────────────────
            const SectionHeader(title: 'Activity Timeline'), // l10n: section_timeline
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                children: const [
                  _TimelineItem(icon: Icons.send, label: 'Application received', date: 'Apr 10, 2026'), // l10n: timeline_applied
                  _TimelineItem(icon: Icons.visibility, label: 'Profile viewed', date: 'Apr 11, 2026'), // l10n: timeline_viewed
                  _TimelineItem(icon: Icons.calendar_today, label: 'Interview scheduled', date: 'Apr 12, 2026'), // l10n: timeline_interview
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildStatsRow(TalentProfile talent) {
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
            Expanded(child: _StatItem(label: 'Tests', value: '${talent.testsCompleted}')), // l10n: stat_tests
            const VerticalDivider(width: 1),
            Expanded(child: _StatItem(label: 'Skills', value: '${talent.skills.length}')), // l10n: stat_skills
            const VerticalDivider(width: 1),
            Expanded(child: _StatItem(label: 'Profile', value: '${(talent.profileCompletion * 100).toInt()}%')), // l10n: stat_profile
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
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
                label: 'Message', // l10n: btn_message
                onTap: () => context.push(RecruiterRoutes.messageThread.replaceAll(':id', 'conv_001')), // mock
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: PrimaryButton(
                label: 'Schedule Interview', // l10n: btn_schedule
                onTap: () => context.push(RecruiterRoutes.scheduleInterview),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRejectDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reject Candidate?'), // l10n: reject_title
        content: const Text('The candidate will be marked as rejected.'), // l10n: reject_body
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')), // l10n: btn_cancel
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.accentRed),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Candidate rejected'))); // l10n: candidate_rejected
              context.pop();
            },
            child: const Text('Reject'), // l10n: btn_reject
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _ApplicationStatusBar extends StatelessWidget {
  final ApplicationStatus status;
  const _ApplicationStatusBar({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (status) {
      case ApplicationStatus.entretien: color = AppColors.accentGreen; label = 'Status: Interview Scheduled'; break; // l10n: status_interview
      case ApplicationStatus.vue: color = AppColors.accentGold; label = 'Status: Profile Viewed'; break; // l10n: status_viewed
      case ApplicationStatus.envoyee: color = AppColors.accentBlue; label = 'Status: Application Sent'; break; // l10n: status_sent
      case ApplicationStatus.acceptee: color = AppColors.accentGreen; label = 'Status: Accepted'; break; // l10n: status_accepted
      case ApplicationStatus.rejetee: color = AppColors.accentRed; label = 'Status: Rejected'; break; // l10n: status_rejected
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      color: color.withValues(alpha: 0.1),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: color, size: 16),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(label, style: AppTypography.bodySmall.copyWith(color: color, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 2),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: AppSpacing.borderRadiusBadge),
            child: Text('Since Apr 10', style: AppTypography.labelSmall.copyWith(color: color), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: since_date
          ),
        ],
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

class _TimelineItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String date;
  const _TimelineItem({required this.icon, required this.label, required this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: AppColors.primaryLight),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(label, style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
          Text(date, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
