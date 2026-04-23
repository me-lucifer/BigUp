/// BigUp V3 — Test Repository Interface
/// Defines the contract for psychometry test operations.
/// TODO(backend): Implement ApiTestRepository hitting /api/v3/tests
library;

import '../models/test_model.dart';

abstract class TestRepository {
  /// Get all test categories.
  Future<List<TestCategory>> getCategories();

  /// Get tests, optionally filtered by category.
  Future<List<PsychometryTest>> getTests({String? categoryId});

  /// Get a single test by ID.
  Future<PsychometryTest> getTestById(String id);

  /// Get questions for a test (for the test-taking screen).
  Future<List<TestQuestion>> getTestQuestions(String testId);

  /// Submit test answers and get result.
  /// TODO(backend): POST /api/v3/tests/{testId}/submit
  Future<TestResult> submitTest(String testId, Map<String, int> answers);

  /// Get the user's test history.
  Future<List<TestResult>> getTestHistory(String userId);
}
