/// BigUp V3 Talent App — Test List Screen (T05)
/// Browse available psychometry tests organized by category.
/// Horizontal category filter chips + vertical test card list.
///
/// Mock data source: MockData.testCategories, MockData.tests
/// TODO(backend): Replace MockData with testRepository.getCategories() + getTests()
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TestListScreen extends StatefulWidget {
  const TestListScreen({super.key});

  @override
  State<TestListScreen> createState() => _TestListScreenState();
}

class _TestListScreenState extends State<TestListScreen> {
  String? _selectedCategoryId; // null = All

  List<PsychometryTest> get _filteredTests {
    if (_selectedCategoryId == null) return MockData.tests;
    return MockData.tests.where((t) => t.categoryId == _selectedCategoryId).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Skill Tests', style: AppTypography.titleMedium), // l10n: tests_title
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.push(TalentRoutes.testHistory),
            tooltip: 'Test History', // l10n: test_history
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.sm),

          // ── Category Filter Cards ─────────────────────────────────
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: MockData.testCategories.length,
              itemBuilder: (context, index) {
                final category = MockData.testCategories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: _CategoryCard(
                    category: category,
                    isSelected: _selectedCategoryId == category.id,
                    onTap: () => setState(() {
                      // Toggle: tap again to deselect
                      _selectedCategoryId = _selectedCategoryId == category.id ? null : category.id;
                    }),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ── Results count ─────────────────────────────────────────
          Padding(
            padding: AppSpacing.screenPadding,
            child: Text(
              '${_filteredTests.length} tests available', // l10n: tests_count
              style: AppTypography.bodyMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          // ── Test list ─────────────────────────────────────────────
          Expanded(
            child: _filteredTests.isEmpty
                ? const EmptyState(
                    icon: Icons.quiz_outlined,
                    title: 'No Tests Found',
                    subtitle: 'Try selecting a different category.', // l10n: empty_tests
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    itemCount: _filteredTests.length,
                    itemBuilder: (context, index) {
                      final test = _filteredTests[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: _TestCard(
                          test: test,
                          onTap: () => context.push('/tests/${test.id}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

/// Maps the iconName string from TestCategory to a real IconData.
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

class _CategoryCard extends StatelessWidget {
  final TestCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          border: isSelected ? null : Border.all(color: AppColors.divider),
          boxShadow: isSelected
              ? null
              : [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _iconForName(category.iconName),
              color: isSelected ? AppColors.textOnDark : AppColors.primaryLight,
              size: 28,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              category.name,
              style: AppTypography.bodySmall.copyWith(
                color: isSelected ? AppColors.textOnDark : AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _TestCard extends StatelessWidget {
  final PsychometryTest test;
  final VoidCallback onTap;

  const _TestCard({required this.test, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Find the category for icon lookup
    final category = MockData.testCategories.firstWhere(
      (c) => c.id == test.categoryId,
      orElse: () => MockData.testCategories.first,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            // Category icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_iconForName(category.iconName), color: AppColors.primaryLight, size: 24),
            ),
            const SizedBox(width: AppSpacing.md),

            // Title + meta
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    test.title,
                    style: AppTypography.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined, color: AppColors.textSecondary, size: 14),
                      const SizedBox(width: AppSpacing.xs),
                      Text('${test.durationMinutes} min', style: AppTypography.bodySmall),
                      const SizedBox(width: AppSpacing.md),
                      const Icon(Icons.quiz_outlined, color: AppColors.textSecondary, size: 14),
                      const SizedBox(width: AppSpacing.xs),
                      Text('${test.questionCount} questions', style: AppTypography.bodySmall),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      _DifficultyBadge(difficulty: test.difficulty),
                      if (test.isPremium) ...[
                        const SizedBox(width: AppSpacing.sm),
                        _PremiumBadge(),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary, size: 20),
          ],
        ),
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
      default: return AppColors.accentGold; // Medium
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.1),
        borderRadius: AppSpacing.borderRadiusBadge,
      ),
      child: Text(
        difficulty,
        style: AppTypography.labelSmall.copyWith(color: _color),
      ),
    );
  }
}

class _PremiumBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.accentGold.withValues(alpha: 0.1),
        borderRadius: AppSpacing.borderRadiusBadge,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: AppColors.accentGold, size: 12),
          const SizedBox(width: 2),
          Text(
            'Premium', // l10n: badge_premium
            style: AppTypography.labelSmall.copyWith(color: AppColors.accentGold),
          ),
        ],
      ),
    );
  }
}
