/// BigUp V3 Talent App — Test Results Screen (T08)
/// Shows score, level earned, and correct/total breakdown after completing a test.
/// CTA to view certificate or return to test list.
///
/// Uses first mock test result as the "just completed" result.
/// TODO(backend): Receive actual TestResult from testRepository.submitTest() response.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TestResultsScreen extends StatelessWidget {
  const TestResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Receive the real TestResult from navigation extras or provider
    final result = MockData.testResults.first;
    final scoreColor = result.score >= 0.6 ? AppColors.accentGreen : AppColors.accentRed;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.xxl, bottom: AppSpacing.xl),
          child: Column(
            children: [
              // ── Trophy icon ──────────────────────────────────────
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.emoji_events, color: AppColors.accentGold, size: 50),
              ),

              const SizedBox(height: AppSpacing.xl),

              Text(
                'Congratulations!', // l10n: results_congrats
                style: AppTypography.displayLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'You completed the test', // l10n: results_completed
                style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.xl),

              // ── Score card ───────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: [
                    // Circular score indicator
                    SizedBox(
                      width: 140,
                      height: 140,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 140,
                            height: 140,
                            child: CircularProgressIndicator(
                              value: result.score,
                              strokeWidth: 12,
                              backgroundColor: AppColors.divider,
                              color: scoreColor,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(result.scoreDisplay, style: AppTypography.displayLarge),
                              Text('Score', style: AppTypography.bodySmall), // l10n: results_score
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.lg),
                    const Divider(color: AppColors.divider),
                    const SizedBox(height: AppSpacing.lg),

                    // Stats row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _ResultStat(value: '${result.correctAnswers}', label: 'Correct'), // l10n: results_correct
                        _ResultStat(value: '${result.totalQuestions}', label: 'Total'), // l10n: results_total
                        _ResultStat(value: _levelLabel(result.levelEarned), label: 'Level'), // l10n: results_level
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ── Level earned badge ───────────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusBadge,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.verified, color: AppColors.accentGreen, size: 20),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Level Earned: ${_levelLabel(result.levelEarned)}', // l10n: level_earned
                      style: AppTypography.titleSmall.copyWith(color: AppColors.accentGreen),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              // ── Action buttons ───────────────────────────────────
              PrimaryButton(
                label: 'View Certificate', // l10n: btn_view_cert
                icon: Icons.workspace_premium,
                onTap: () => context.push('/tests/${result.testId}/certificate'),
              ),
              const SizedBox(height: AppSpacing.md),
              SecondaryButton(
                label: 'Back to Tests', // l10n: btn_back_tests
                onTap: () => context.go(TalentRoutes.testList),
              ),
            ],
          ),
        ),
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

class _ResultStat extends StatelessWidget {
  final String value;
  final String label;

  const _ResultStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTypography.titleLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTypography.bodySmall),
      ],
    );
  }
}
