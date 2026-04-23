/// BigUp V3 — Test / Assessment Model
/// Represents a psychometry test and its questions.
/// Used in: Test List, Test Detail, Test Taking, Test Results.
library;

import '../constants/enums.dart';

class TestCategory {
  final String id;
  final String name; // e.g. "Design Graphique", "Développement Web"
  final String iconName; // Material icon name
  final int testCount;

  const TestCategory({
    required this.id,
    required this.name,
    required this.iconName,
    this.testCount = 0,
  });
}

class PsychometryTest {
  final String id;
  final String title;
  final String description;
  final String categoryId;
  final String difficulty; // "Easy", "Medium", "Hard"
  final int questionCount;
  final int durationMinutes;
  final bool isPremium; // Free vs. Premium test
  final String? imageUrl;

  const PsychometryTest({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.difficulty,
    required this.questionCount,
    required this.durationMinutes,
    this.isPremium = false,
    this.imageUrl,
  });
}

class TestQuestion {
  final String id;
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;

  const TestQuestion({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });
}

class TestResult {
  final String id;
  final String testId;
  final String testTitle;
  final double score; // 0.0 to 1.0
  final ProficiencyLevel levelEarned;
  final DateTime completedDate;
  final int correctAnswers;
  final int totalQuestions;

  const TestResult({
    required this.id,
    required this.testId,
    required this.testTitle,
    required this.score,
    required this.levelEarned,
    required this.completedDate,
    required this.correctAnswers,
    required this.totalQuestions,
  });

  String get scoreDisplay => '${(score * 100).round()}%';
}
