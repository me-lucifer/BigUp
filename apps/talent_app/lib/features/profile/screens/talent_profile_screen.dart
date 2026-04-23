/// BigUp V3 Talent App — Profile View Screen (T02)
/// Full read-only profile view for the current talent user.
/// Shows avatar, badge, bio, profile completion, stats, skills, and test history.
/// Edit is on T03. Skill detail on T04.
///
/// Mock data source: MockData.currentTalent, MockData.testResults
/// TODO(backend): Replace MockData with Provider-based call to GET /api/v3/profiles/me
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TalentProfileScreen extends StatelessWidget {
  const TalentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from profileRepository.getTalentProfile(userId)
    final talent = MockData.currentTalent;
    final testResults = MockData.testResults;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Gradient Header with Profile Info ────────────────────
            _buildHeader(context, talent),

            const SizedBox(height: AppSpacing.lg),

            // ── Profile Completion Bar ───────────────────────────────
            _buildCompletionBar(talent),

            const SizedBox(height: AppSpacing.lg),

            // ── Stats Row ────────────────────────────────────────────
            _buildStatsRow(talent),

            const SizedBox(height: AppSpacing.lg),

            // ── Bio ──────────────────────────────────────────────────
            if (talent.bio != null) ...[
              _buildBioSection(talent.bio!),
              const SizedBox(height: AppSpacing.lg),
            ],

            // ── Skills ───────────────────────────────────────────────
            SectionHeader(
              title: 'Skills & Certifications', // l10n: profile_skills_section
              actionText: 'Edit', // l10n: btn_edit
              onAction: () => context.push(TalentRoutes.profileEdit),
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildSkillList(context, talent.skills),

            const SizedBox(height: AppSpacing.lg),

            // ── Recent Test Results ──────────────────────────────────
            SectionHeader(
              title: 'Recent Tests', // l10n: profile_recent_tests
              actionText: 'See All', // l10n: see_all
              onAction: () => context.push(TalentRoutes.testHistory),
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildTestResults(testResults),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, TalentProfile talent) {
    return GradientHeader(
      height: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back + Edit row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: const Icon(Icons.arrow_back, color: AppColors.textOnDark, size: 24),
              ),
              GestureDetector(
                onTap: () => context.push(TalentRoutes.profileEdit),
                child: const Icon(Icons.edit_outlined, color: AppColors.textOnDark, size: 24),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Centered profile info
          Center(
            child: Column(
              children: [
                UserAvatar(
                  name: talent.name,
                  photoUrl: talent.photoUrl,
                  radius: 48,
                  showVerifiedBadge: talent.isVerified,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  talent.name,
                  style: AppTypography.titleLarge.copyWith(color: AppColors.textOnDark),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  talent.title,
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.textOnDark70),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on_outlined, color: AppColors.textOnDark70, size: 16),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      talent.location,
                      style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                if (talent.badge != BadgeType.none) ...[
                  const SizedBox(height: AppSpacing.sm),
                  VerifiedBadge(type: talent.badge),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionBar(TalentProfile talent) {
    final pct = (talent.profileCompletion * 100).round();
    return Padding(
      padding: AppSpacing.screenPadding,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Profile Completion', style: AppTypography.titleSmall), // l10n: profile_completion
                Text('$pct%', style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: talent.profileCompletion,
                backgroundColor: AppColors.divider,
                color: AppColors.primaryLight,
                minHeight: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow(TalentProfile talent) {
    return Padding(
      padding: AppSpacing.screenPadding,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            _StatItem(value: '${talent.testsCompleted}', label: 'Tests Passed'), // l10n: stat_tests
            _VerticalDivider(),
            _StatItem(value: '${talent.skills.length}', label: 'Skills'), // l10n: stat_skills
            _VerticalDivider(),
            _StatItem(value: '${talent.applicationsCount}', label: 'Applied'), // l10n: stat_applications
          ],
        ),
      ),
    );
  }

  Widget _buildBioSection(String bio) {
    return Padding(
      padding: AppSpacing.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About', style: AppTypography.titleMedium), // l10n: profile_about
          const SizedBox(height: AppSpacing.sm),
          Text(
            bio,
            style: AppTypography.bodyMedium,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildSkillList(BuildContext context, List<Skill> skills) {
    if (skills.isEmpty) {
      return const Padding(
        padding: AppSpacing.screenPadding,
        child: EmptyState(
          icon: Icons.star_outline,
          title: 'No Skills Yet',
          subtitle: 'Add skills to your profile to get noticed by recruiters.', // l10n: empty_skills
        ),
      );
    }
    return Padding(
      padding: AppSpacing.screenPadding,
      child: Column(
        children: skills.map((skill) {
          return _SkillRow(
            skill: skill,
            onTap: () => context.push('/skills/${skill.id}'),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTestResults(List<TestResult> results) {
    if (results.isEmpty) {
      return const Padding(
        padding: AppSpacing.screenPadding,
        child: EmptyState(
          icon: Icons.quiz_outlined,
          title: 'No Tests Yet',
          subtitle: 'Complete a test to see results here.', // l10n: empty_test_results
        ),
      );
    }
    return Padding(
      padding: AppSpacing.screenPadding,
      child: Column(
        children: results.take(3).map((result) => _TestResultRow(result: result)).toList(),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: AppTypography.titleLarge.copyWith(color: AppColors.primaryLight),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: AppTypography.bodySmall,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: 1,
      color: AppColors.divider,
    );
  }
}

class _SkillRow extends StatelessWidget {
  final Skill skill;
  final VoidCallback? onTap;

  const _SkillRow({required this.skill, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            // Color accent bar
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: skill.color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: AppSpacing.md),

            // Name + progress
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
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: skill.percentage,
                            backgroundColor: AppColors.divider,
                            color: skill.color,
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(skill.percentageDisplay, style: AppTypography.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),

            // Level badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
              decoration: BoxDecoration(
                color: skill.color.withValues(alpha: 0.1),
                borderRadius: AppSpacing.borderRadiusBadge,
              ),
              child: Text(
                skill.levelLabel,
                style: AppTypography.labelSmall.copyWith(color: skill.color),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}

class _TestResultRow extends StatelessWidget {
  final TestResult result;

  const _TestResultRow({required this.result});

  @override
  Widget build(BuildContext context) {
    final scoreColor = result.score >= 0.6 ? AppColors.accentGreen : AppColors.accentRed;

    return Container(
      padding: AppSpacing.cardPadding,
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.assignment_turned_in, color: AppColors.primaryLight, size: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.testTitle,
                  style: AppTypography.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${result.completedDate.day}/${result.completedDate.month}/${result.completedDate.year}',
                  style: AppTypography.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(result.scoreDisplay, style: AppTypography.titleSmall.copyWith(color: scoreColor)),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _levelLabel(result.levelEarned),
                style: AppTypography.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _levelLabel(ProficiencyLevel level) {
    switch (level) {
      case ProficiencyLevel.debutant: return 'Beginner';
      case ProficiencyLevel.confirme: return 'Confirmed';
      case ProficiencyLevel.expert: return 'Expert';
      case ProficiencyLevel.maitrise: return 'Mastery';
    }
  }
}
