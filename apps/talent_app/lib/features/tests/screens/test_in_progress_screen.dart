/// BigUp V3 Talent App — Test In Progress Screen (T07)
/// The interactive test-taking experience. One question at a time with
/// 4 multiple-choice options, a progress bar, and a live countdown timer.
/// After the last question, navigates to results (T08).
///
/// Receives test ID from route param: /tests/:id/take
/// Mock data source: MockData.tests, MockData.sampleQuestions (3 questions)
/// TODO(backend): Fetch real questions from testRepository.getTestQuestions(testId)
library;

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TestInProgressScreen extends StatefulWidget {
  const TestInProgressScreen({super.key});

  @override
  State<TestInProgressScreen> createState() => _TestInProgressScreenState();
}

class _TestInProgressScreenState extends State<TestInProgressScreen> {
  int _currentIndex = 0;
  int? _selectedOptionIndex;
  final Map<String, int> _answers = {};
  late int _remainingSeconds;
  Timer? _timer;

  late final String _testId;
  late final PsychometryTest _test;
  late final List<TestQuestion> _questions;

  @override
  void initState() {
    super.initState();
    // Resolve test data — done after first frame so context is available
    WidgetsBinding.instance.addPostFrameCallback((_) => _startTimer());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _testId = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch from testRepository.getTestQuestions(_testId)
    _test = MockData.tests.firstWhere(
      (t) => t.id == _testId,
      orElse: () => MockData.tests.first,
    );
    _questions = MockData.sampleQuestions; // 3 sample questions for prototype
    _remainingSeconds = _test.durationMinutes * 60;
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _remainingSeconds--;
        if (_remainingSeconds <= 0) _finishTest();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onNext() {
    if (_selectedOptionIndex == null) return;

    // Save this answer
    _answers[_questions[_currentIndex].id] = _selectedOptionIndex!;

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null; // Reset for next question
      });
    } else {
      _finishTest();
    }
  }

  void _finishTest() {
    _timer?.cancel();
    // TODO(backend): Submit _answers via testRepository.submitTest(_testId, _answers)
    context.go('/tests/$_testId/results');
  }

  void _showExitDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Leave Test?'), // l10n: exit_test_title
        content: const Text('Your progress will be lost.'), // l10n: exit_test_body
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'), // l10n: btn_cancel
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.pop();
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.accentRed),
            child: const Text('Leave'), // l10n: btn_leave
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final question = _questions[_currentIndex];
    final isLastQuestion = _currentIndex == _questions.length - 1;
    final isTimeLow = _remainingSeconds < 60;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // No back button — use X to exit
        title: Text(
          _test.title,
          style: AppTypography.titleSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: _showExitDialog,
            tooltip: 'Exit Test', // l10n: exit_test
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Progress section ─────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.sm),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_currentIndex + 1}/${_questions.length}', // l10n: question_progress
                        style: AppTypography.bodyMedium,
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.timer, color: isTimeLow ? AppColors.accentRed : AppColors.accentGold, size: 16),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            _formatTime(_remainingSeconds),
                            style: AppTypography.bodyMedium.copyWith(
                              color: isTimeLow ? AppColors.accentRed : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (_currentIndex + 1) / _questions.length,
                      backgroundColor: AppColors.divider,
                      color: AppColors.primaryLight,
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Question and options ─────────────────────────────────
            Expanded(
              child: Padding(
                padding: AppSpacing.screenPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      question.questionText,
                      style: AppTypography.titleMedium,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Expanded(
                      child: ListView.builder(
                        itemCount: question.options.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                            child: _OptionCard(
                              text: question.options[index],
                              index: index,
                              isSelected: _selectedOptionIndex == index,
                              onTap: () => setState(() => _selectedOptionIndex = index),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Next / Finish button ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: PrimaryButton(
                label: isLastQuestion ? 'Finish Test' : 'Next Question', // l10n: btn_finish / btn_next
                // Disabled (null onTap) until an option is selected
                onTap: _selectedOptionIndex != null ? _onNext : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _OptionCard extends StatelessWidget {
  final String text;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionCard({
    required this.text,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight.withValues(alpha: 0.08) : AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          border: Border.all(
            color: isSelected ? AppColors.primaryLight : AppColors.divider,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Option letter circle (A, B, C, D)
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryLight : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primaryLight : AppColors.textSecondary,
                ),
              ),
              child: Center(
                child: isSelected
                    ? const Icon(Icons.check, color: AppColors.textOnDark, size: 16)
                    : Text(
                        String.fromCharCode(65 + index), // A, B, C, D
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                text,
                style: AppTypography.bodyLarge,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
