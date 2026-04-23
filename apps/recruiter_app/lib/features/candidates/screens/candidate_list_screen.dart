/// BigUp V3 Recruiter App — Candidate List Screen (R11)
/// Lists simulated candidates for a given job. Filter by application status.
/// Action buttons: View Profile, Message, Schedule Interview.
///
/// Mock data source: MockData.talentProfiles, MockData.jobs — by path param :id
/// TODO(backend): Replace with candidateRepository.getCandidatesByJobId(jobId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class CandidateListScreen extends StatefulWidget {
  const CandidateListScreen({super.key});

  @override
  State<CandidateListScreen> createState() => _CandidateListScreenState();
}

class _CandidateListScreenState extends State<CandidateListScreen> {
  ApplicationStatus? _statusFilter;
  late Job _job;

  static const _mockStatuses = [
    ApplicationStatus.entretien,
    ApplicationStatus.vue,
    ApplicationStatus.envoyee,
    ApplicationStatus.acceptee,
    ApplicationStatus.vue,
    ApplicationStatus.envoyee,
    ApplicationStatus.rejetee,
    ApplicationStatus.envoyee,
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final id = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch job from jobsRepository.getJobById(id)
    _job = MockData.jobs.firstWhere((j) => j.id == id, orElse: () => MockData.jobs.first);
  }

  List<_CandidateItem> get _allCandidates {
    // TODO(backend): Fetch from candidateRepository.getCandidatesByJobId(_job.id)
    final count = _job.applicantCount.clamp(0, 8);
    final talents = MockData.talentProfiles.take(count).toList();
    return talents.asMap().entries.map((e) => _CandidateItem(
      talent: e.value,
      status: _mockStatuses[e.key % _mockStatuses.length],
      appliedDate: _job.postedDate.add(Duration(days: e.key)),
    )).toList();
  }

  List<_CandidateItem> get _filteredCandidates {
    final all = _allCandidates;
    if (_statusFilter == null) return all;
    return all.where((c) => c.status == _statusFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredCandidates;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text('Candidates', style: AppTypography.titleMedium), // l10n: candidates_title
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Center(
              child: Text(
                '${_allCandidates.length}',
                style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Job summary banner
          Container(
            color: AppColors.surfaceWhite,
            padding: AppSpacing.cardPadding,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_job.title, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(
                        '${_job.company} · ${_job.location}',
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.accentGreen.withValues(alpha: 0.1),
                    borderRadius: AppSpacing.borderRadiusBadge,
                    border: Border.all(color: AppColors.accentGreen.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    'Active', // l10n: status_active
                    style: AppTypography.labelSmall.copyWith(color: AppColors.accentGreen),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          // Status filter chips
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                _StatusChip(label: 'All', selected: _statusFilter == null, onTap: () => setState(() => _statusFilter = null)), // l10n: filter_all
                _StatusChip(label: 'Sent', selected: _statusFilter == ApplicationStatus.envoyee, onTap: () => setState(() => _statusFilter = ApplicationStatus.envoyee)), // l10n: status_sent
                _StatusChip(label: 'Viewed', selected: _statusFilter == ApplicationStatus.vue, onTap: () => setState(() => _statusFilter = ApplicationStatus.vue)), // l10n: status_viewed
                _StatusChip(label: 'Interview', selected: _statusFilter == ApplicationStatus.entretien, onTap: () => setState(() => _statusFilter = ApplicationStatus.entretien)), // l10n: status_interview
                _StatusChip(label: 'Accepted', selected: _statusFilter == ApplicationStatus.acceptee, onTap: () => setState(() => _statusFilter = ApplicationStatus.acceptee)), // l10n: status_accepted
                _StatusChip(label: 'Rejected', selected: _statusFilter == ApplicationStatus.rejetee, onTap: () => setState(() => _statusFilter = ApplicationStatus.rejetee)), // l10n: status_rejected
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    icon: Icons.people_outline,
                    title: 'No candidates', // l10n: empty_candidates_title
                    subtitle: 'No candidates match this filter.', // l10n: empty_candidates_subtitle
                  )
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return _CandidateCard(
                        item: item,
                        onTap: () => context.push(RecruiterRoutes.candidateDetail.replaceAll(':id', _job.id).replaceAll(':cid', item.talent.id)),
                        onMessage: () => context.push(RecruiterRoutes.messageThread.replaceAll(':id', 'conv_001')), // mock
                        onInterview: () => context.push(RecruiterRoutes.scheduleInterview),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Data class ────────────────────────────────────────────────────────────────

class _CandidateItem {
  final TalentProfile talent;
  final ApplicationStatus status;
  final DateTime appliedDate;
  const _CandidateItem({required this.talent, required this.status, required this.appliedDate});
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _StatusChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _StatusChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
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

class _ApplicationStatusBadge extends StatelessWidget {
  final ApplicationStatus status;
  const _ApplicationStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    switch (status) {
      case ApplicationStatus.envoyee:
        color = AppColors.accentBlue; label = 'Sent'; // l10n: status_sent
        break;
      case ApplicationStatus.vue:
        color = AppColors.accentGold; label = 'Viewed'; // l10n: status_viewed
        break;
      case ApplicationStatus.entretien:
        color = AppColors.accentGreen; label = 'Interview'; // l10n: status_interview
        break;
      case ApplicationStatus.acceptee:
        color = AppColors.accentGreen; label = 'Accepted'; // l10n: status_accepted
        break;
      case ApplicationStatus.rejetee:
        color = AppColors.accentRed; label = 'Rejected'; // l10n: status_rejected
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppSpacing.borderRadiusBadge,
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(label, style: AppTypography.labelSmall.copyWith(color: color), maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}

class _CandidateCard extends StatelessWidget {
  final _CandidateItem item;
  final VoidCallback onTap;
  final VoidCallback onMessage;
  final VoidCallback onInterview;
  const _CandidateCard({required this.item, required this.onTap, required this.onMessage, required this.onInterview});

  String _formatDate(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}';
  }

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
                UserAvatar(name: item.talent.name, photoUrl: item.talent.photoUrl, radius: 24),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(item.talent.name, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          VerifiedBadge(type: item.talent.badge),
                        ],
                      ),
                      Text(item.talent.title, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                      Wrap(
                        spacing: AppSpacing.xs,
                        children: item.talent.skills.take(2).map((s) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                            decoration: BoxDecoration(color: s.color.withValues(alpha: 0.1), borderRadius: AppSpacing.borderRadiusBadge),
                            child: Text(s.name, style: AppTypography.labelSmall.copyWith(color: s.color, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _ApplicationStatusBadge(status: item.status),
                    const SizedBox(height: AppSpacing.xs),
                    Text(_formatDate(item.appliedDate), style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            const Divider(height: 1),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.visibility_outlined, size: 16),
                  label: Text('View', style: AppTypography.bodySmall), // l10n: btn_view_profile
                  style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
                ),
                TextButton.icon(
                  onPressed: onMessage,
                  icon: const Icon(Icons.message_outlined, size: 16),
                  label: Text('Message', style: AppTypography.bodySmall), // l10n: btn_message
                  style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs)),
                ),
                TextButton.icon(
                  onPressed: onInterview,
                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                  label: Text('Interview', style: AppTypography.bodySmall), // l10n: btn_interview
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
