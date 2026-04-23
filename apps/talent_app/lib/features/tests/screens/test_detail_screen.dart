/// BigUp V3 Talent App — Test Detail Screen (T06)
/// Information page for a specific psychometry test.
/// Shows description, duration, question count, difficulty, and instructions.
/// CTA starts the test (T07).
///
/// Receives test ID from route param: /tests/:id
/// Mock data source: MockData.tests, MockData.testCategories
/// TODO(backend): Replace with testRepository.getTestById(testId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TestDetailScreen extends StatelessWidget {
  const TestDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final testId = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch from testRepository.getTestById(testId)
    final test = MockData.tests.firstWhere(
      (t) => t.id == testId,
      orElse: () => MockData.tests.first,
    );
    final category = MockData.testCategories.firstWhere(
      (c) => c.id == test.categoryId,
      orElse: () => MockData.testCategories.first,
    );

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Hero card ────────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(_iconForName(category.iconName), color: AppColors.primaryLight, size: 40),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      test.title,
                      style: AppTypography.titleLarge,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _DifficultyBadge(difficulty: test.difficulty),
                    if (test.isPremium) ...[
                      const SizedBox(height: AppSpacing.sm),
                      _PremiumBadge(),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Info tiles row ───────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Row(
                children: [
                  Expanded(
                    child: _InfoTile(
                      icon: Icons.timer_outlined,
                      value: '${test.durationMinutes} min',
                      label: 'Duration', // l10n: tile_duration
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: _InfoTile(
                      icon: Icons.quiz_outlined,
                      value: '${test.questionCount}',
                      label: 'Questions', // l10n: tile_questions
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: _InfoTile(
                      icon: Icons.trending_up,
                      value: test.difficulty,
                      label: 'Level', // l10n: tile_level
                    ),
                  ),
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
                  Text('About This Test', style: AppTypography.titleMedium), // l10n: test_about
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    test.description,
                    style: AppTypography.bodyMedium,
                    maxLines: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Instructions ─────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Container(
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withValues(alpha: 0.05),
                  borderRadius: AppSpacing.borderRadiusCard,
                  border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.info_outline, color: AppColors.accentGold, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Text('Instructions', style: AppTypography.titleSmall), // l10n: test_instructions
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const _InstructionItem('Read each question carefully before answering.'), // l10n: instruction_1
                    const _InstructionItem("You can't go back to previous questions."), // l10n: instruction_2
                    const _InstructionItem('Complete the test in one session.'), // l10n: instruction_3
                    const _InstructionItem('Your score determines your proficiency level.'), // l10n: instruction_4
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Start button ─────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: PrimaryButton(
                label: 'Start Test', // l10n: btn_start_test
                icon: Icons.play_arrow,
                onTap: () => context.push('/tests/${test.id}/take'),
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

IconData _iconForName(String name) {
  switch (name) {
    case 'palette': return Icons.palette;
    case 'code': return Icons.code;
    case 'people': return Icons.people;
    case 'videocam': return Icons.videocam;
    case 'bolt': return Icons.bolt;
    case 'plumbing': return Icons.plumbing;
    default: return Icons.quiz;
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _InfoTile({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primaryLight, size: 24),
          const SizedBox(height: AppSpacing.sm),
          Text(value, style: AppTypography.titleSmall, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(label, style: AppTypography.bodySmall, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _InstructionItem extends StatelessWidget {
  final String text;

  const _InstructionItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('•', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text, style: AppTypography.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}

class _DifficultyBadge extends StatelessWidget {
  final String difficulty;
  const _DifficultyBadge({required this.difficulty});

  Color get _color {
    switch (difficulty) {
      case 'Easy': return AppColors.accentGreen;
      case 'Hard': return AppColors.accentRed;
      default: return AppColors.accentGold;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(color: _color.withValues(alpha: 0.1), borderRadius: AppSpacing.borderRadiusBadge),
      child: Text(difficulty, style: AppTypography.labelSmall.copyWith(color: _color)),
    );
  }
}

class _PremiumBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(color: AppColors.accentGold.withValues(alpha: 0.1), borderRadius: AppSpacing.borderRadiusBadge),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: AppColors.accentGold, size: 12),
          const SizedBox(width: 2),
          Text('Premium', style: AppTypography.labelSmall.copyWith(color: AppColors.accentGold)), // l10n: badge_premium
        ],
      ),
    );
  }
}
