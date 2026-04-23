/// BigUp V3 Recruiter App — Talent Profile View (R04)
/// Shows a talent's full profile: header, stats, bio, verified skills,
/// test results. Sticky bottom bar with Message + Invite to Apply.
///
/// Mock data source: MockData.talentProfiles — resolved by path param :id
/// TODO(backend): Replace with talentRepository.getById(id)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TalentProfileScreen extends StatefulWidget {
  const TalentProfileScreen({super.key});

  @override
  State<TalentProfileScreen> createState() => _TalentProfileScreenState();
}

class _TalentProfileScreenState extends State<TalentProfileScreen> {
  bool _isFavorited = false;
  late TalentProfile _talent;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final id = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch from talentRepository.getById(id)
    _talent = MockData.talentProfiles.firstWhere(
      (t) => t.id == id,
      orElse: () => MockData.talentProfiles.first,
    );
  }

  @override
  Widget build(BuildContext context) {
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
                          'Talent Profile', // l10n: talent_profile_title
                          style: AppTypography.titleMedium.copyWith(color: Colors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _isFavorited ? Icons.favorite : Icons.favorite_border,
                          color: _isFavorited ? AppColors.accentRed : Colors.white,
                        ),
                        onPressed: () => setState(() => _isFavorited = !_isFavorited),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  UserAvatar(name: _talent.name, photoUrl: _talent.photoUrl, radius: 48),
                  const SizedBox(height: AppSpacing.sm),
                  VerifiedBadge(type: _talent.badge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    _talent.name,
                    style: AppTypography.titleLarge.copyWith(color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    _talent.title,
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
                        _talent.location,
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

            // ── Stats Row ───────────────────────────────────────────
            _buildStatsRow(),

            const SizedBox(height: AppSpacing.lg),

            // ── Bio Section ─────────────────────────────────────────
            if (_talent.bio != null) ...[
              const SectionHeader(title: 'About'), // l10n: section_about
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Text(
                  _talent.bio!,
                  style: AppTypography.bodyMedium,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],

            // ── Verified Skills ─────────────────────────────────────
            const SectionHeader(title: 'Verified Skills'), // l10n: section_skills
            _buildSkillsList(),

            const SizedBox(height: AppSpacing.lg),

            // ── Test Results ────────────────────────────────────────
            const SectionHeader(title: 'Test Results'), // l10n: section_test_results
            _buildTestResults(),

            const SizedBox(height: 100), // space for sticky bottom bar
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildStatsRow() {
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
            Expanded(child: _StatItem(label: 'Tests', value: '${_talent.testsCompleted}')), // l10n: stat_tests
            const VerticalDivider(width: 1),
            Expanded(child: _StatItem(label: 'Skills', value: '${_talent.skills.length}')), // l10n: stat_skills
            const VerticalDivider(width: 1),
            Expanded(child: _StatItem(label: 'Profile', value: '${(_talent.profileCompletion * 100).toInt()}%')), // l10n: stat_profile
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsList() {
    if (_talent.skills.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Text('No verified skills yet.', maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: no_verified_skills
      );
    }
    return Column(
      children: _talent.skills.map((skill) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
          padding: AppSpacing.cardPadding,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: AppSpacing.borderRadiusCard,
            boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: skill.color,
                  borderRadius: AppSpacing.borderRadiusBadge,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      skill.name,
                      style: AppTypography.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      skill.level.name,
                      style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 18),
              const SizedBox(width: AppSpacing.xs),
              Text(
                '${(skill.percentage * 100).toInt()}%',
                style: AppTypography.titleSmall.copyWith(color: skill.color),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTestResults() {
    // TODO(backend): Fetch test results for this talent from testRepository
    final mockResults = [
      _TestResultRow(testName: 'Design Graphique — Fundamentals', score: 88, level: 'Expert', date: 'Apr 10, 2026'),
      _TestResultRow(testName: 'UI/UX Design — User Research', score: 72, level: 'Confirmed', date: 'Apr 5, 2026'),
    ];

    return Column(
      children: mockResults.map((r) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
          padding: AppSpacing.cardPadding,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: AppSpacing.borderRadiusCard,
            boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.testName, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(r.date, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${r.score}%', style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.accentGreen.withValues(alpha: 0.1),
                      borderRadius: AppSpacing.borderRadiusBadge,
                    ),
                    child: Text(r.level, style: AppTypography.labelSmall.copyWith(color: AppColors.accentGreen), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBottomBar() {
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
                label: 'Invite to Apply', // l10n: btn_invite
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Invitation sent!')), // l10n: invitation_sent
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Data & sub-widgets ────────────────────────────────────────────────────────

class _TestResultRow {
  final String testName;
  final int score;
  final String level;
  final String date;
  const _TestResultRow({required this.testName, required this.score, required this.level, required this.date});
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
