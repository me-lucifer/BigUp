/// BigUp V3 Talent App — Test History Screen (T09)
/// List of all past test results with scores, dates, and a retake link.
///
/// Mock data source: MockData.testResults
/// TODO(backend): Replace with testRepository.getTestHistory(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TestHistoryScreen extends StatelessWidget {
  const TestHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from testRepository.getTestHistory(userId)
    final results = MockData.testResults;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Test History', style: AppTypography.titleMedium), // l10n: test_history_title
      ),
      body: results.isEmpty
          ? const EmptyState(
              icon: Icons.history,
              title: 'No Tests Yet', // l10n: empty_test_history_title
              subtitle: 'Complete a test to see your history here.', // l10n: empty_test_history_subtitle
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: results.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _HistoryCard(
                    result: results[index],
                    onRetake: () => context.push('/tests/${results[index].testId}'),
                  ),
                );
              },
            ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _HistoryCard extends StatelessWidget {
  final TestResult result;
  final VoidCallback onRetake;

  const _HistoryCard({required this.result, required this.onRetake});

  @override
  Widget build(BuildContext context) {
    final scoreColor = result.score >= 0.6 ? AppColors.accentGreen : AppColors.accentRed;

    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row + score
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.assignment_turned_in, color: AppColors.primaryLight, size: 24),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(result.testTitle, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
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
                  Text(result.scoreDisplay, style: AppTypography.titleMedium.copyWith(color: scoreColor)),
                  Text(_levelLabel(result.levelEarned), style: AppTypography.bodySmall),
                ],
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),
          const Divider(color: AppColors.divider),
          const SizedBox(height: AppSpacing.sm),

          // Correct / total + retake
          Row(
            children: [
              Text(
                '${result.correctAnswers}/${result.totalQuestions} correct', // l10n: results_fraction
                style: AppTypography.bodySmall,
              ),
              const Spacer(),
              GestureDetector(
                onTap: onRetake,
                child: Text(
                  'Retake', // l10n: btn_retake
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.primaryLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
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
