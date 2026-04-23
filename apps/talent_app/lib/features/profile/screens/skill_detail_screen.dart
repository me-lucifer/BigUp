/// BigUp V3 Talent App — Skill Detail Screen (T04)
/// Expanded view of a single skill — circular progress, proficiency level
/// breakdown, related test history, and CTA to take a test.
///
/// Receives skill ID from route parameter: /skills/:id
/// Mock data source: MockData.currentTalent.skills, MockData.testResults
/// TODO(backend): Fetch skill data from GET /api/v3/profiles/me/skills/:id
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class SkillDetailScreen extends StatelessWidget {
  const SkillDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Resolve skill from route param
    final skillId = GoRouterState.of(context).pathParameters['id'] ?? '';
    final skill = MockData.currentTalent.skills.firstWhere(
      (s) => s.id == skillId,
      orElse: () => MockData.skills.first, // Fallback for unknown IDs
    );

    // Filter test results related to this skill by matching name prefix
    final relatedResults = MockData.testResults.where((r) {
      final skillFirstWord = skill.name.toLowerCase().split(' ').first;
      return r.testTitle.toLowerCase().contains(skillFirstWord);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          skill.name,
          style: AppTypography.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Skill Hero Card ──────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: [
                    // Circular progress indicator
                    SizedBox(
                      width: 120,
                      height: 120,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 120,
                            height: 120,
                            child: CircularProgressIndicator(
                              value: skill.percentage,
                              strokeWidth: 10,
                              backgroundColor: AppColors.divider,
                              color: skill.color,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                skill.percentageDisplay,
                                style: AppTypography.titleLarge,
                              ),
                              Text(
                                skill.levelLabel,
                                style: AppTypography.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      skill.name,
                      style: AppTypography.titleLarge,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: skill.color.withValues(alpha: 0.1),
                        borderRadius: AppSpacing.borderRadiusBadge,
                      ),
                      child: Text(
                        skill.levelLabel,
                        style: AppTypography.labelLarge.copyWith(color: skill.color),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Proficiency Breakdown ────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Proficiency Levels', style: AppTypography.titleMedium), // l10n: proficiency_levels
                  const SizedBox(height: AppSpacing.md),
                  _LevelRow(
                    label: 'Mastery',
                    range: '86-100%',
                    level: ProficiencyLevel.maitrise,
                    currentLevel: skill.level,
                    accentColor: skill.color,
                  ),
                  _LevelRow(
                    label: 'Expert',
                    range: '61-85%',
                    level: ProficiencyLevel.expert,
                    currentLevel: skill.level,
                    accentColor: skill.color,
                  ),
                  _LevelRow(
                    label: 'Confirmed',
                    range: '31-60%',
                    level: ProficiencyLevel.confirme,
                    currentLevel: skill.level,
                    accentColor: skill.color,
                  ),
                  _LevelRow(
                    label: 'Beginner',
                    range: '0-30%',
                    level: ProficiencyLevel.debutant,
                    currentLevel: skill.level,
                    accentColor: skill.color,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Related Test History ─────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Test History', style: AppTypography.titleMedium), // l10n: test_history
                  const SizedBox(height: AppSpacing.sm),
                  if (relatedResults.isEmpty)
                    Text(
                      'No tests taken for this skill yet.', // l10n: no_tests_yet
                      style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
                    )
                  else
                    ...relatedResults.map((result) => _TestResultRow(result: result)),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── CTAs ─────────────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: PrimaryButton(
                label: 'Take a Test to Improve', // l10n: btn_take_test
                icon: Icons.school,
                onTap: () => context.push(TalentRoutes.testList),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: AppSpacing.screenPadding,
              child: SecondaryButton(
                label: 'View All Tests', // l10n: btn_view_tests
                onTap: () => context.push(TalentRoutes.testList),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _LevelRow extends StatelessWidget {
  final String label;
  final String range;
  final ProficiencyLevel level;
  final ProficiencyLevel currentLevel;
  final Color accentColor;

  const _LevelRow({
    required this.label,
    required this.range,
    required this.level,
    required this.currentLevel,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final bool isCurrentLevel = level == currentLevel;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          // Status circle
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isCurrentLevel ? accentColor : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: isCurrentLevel ? accentColor : AppColors.divider,
                width: 2,
              ),
            ),
            child: isCurrentLevel
                ? const Icon(Icons.check, color: AppColors.textOnDark, size: 14)
                : null,
          ),
          const SizedBox(width: AppSpacing.md),

          // Label and range
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.titleSmall.copyWith(
                    color: isCurrentLevel ? AppColors.textPrimary : AppColors.textSecondary,
                    fontWeight: isCurrentLevel ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
                Text(range, style: AppTypography.bodySmall),
              ],
            ),
          ),

          // "Current" badge on the matching level
          if (isCurrentLevel)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.accentGreen.withValues(alpha: 0.1),
                borderRadius: AppSpacing.borderRadiusBadge,
              ),
              child: Text(
                'Current', // l10n: level_current
                style: AppTypography.labelSmall.copyWith(color: AppColors.accentGreen),
              ),
            ),
        ],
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
                Text(result.testTitle, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(
                  '${result.completedDate.day}/${result.completedDate.month}/${result.completedDate.year}',
                  style: AppTypography.bodySmall,
                ),
              ],
            ),
          ),
          Text(result.scoreDisplay, style: AppTypography.titleSmall.copyWith(color: scoreColor)),
        ],
      ),
    );
  }
}
