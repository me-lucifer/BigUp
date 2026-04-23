/// BigUp V3 — Mock Repository Implementations
/// These implement the repository interfaces using static mock data.
/// Every method includes a simulated network delay for realistic UX.
/// TODO(backend): Replace each class with an API-backed implementation.
library;

import '../models/talent_profile.dart';
import '../models/recruiter_profile.dart';
import '../models/job.dart';
import '../models/test_model.dart';
import '../models/message.dart';
import '../repositories/profile_repository.dart';
import '../repositories/job_repository.dart';
import '../repositories/test_repository.dart';
import '../repositories/message_repository.dart';
import '../constants/enums.dart';
import 'mock_data.dart';

// ══════════════════════════════════════════════════════════════════════
// PROFILE
// ══════════════════════════════════════════════════════════════════════

/// TODO(backend): Replace with ApiProfileRepository using Dio client.
/// Endpoints: GET /api/v3/profiles/{id}, PATCH /api/v3/profiles/{id},
///            GET /api/v3/talents/search
class MockProfileRepository implements ProfileRepository {
  @override
  Future<TalentProfile> getTalentProfile(String userId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.talentProfiles.firstWhere(
      (p) => p.id == userId,
      orElse: () => MockData.currentTalent,
    );
  }

  @override
  Future<RecruiterProfile> getRecruiterProfile(String userId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.currentRecruiter;
  }

  @override
  Future<TalentProfile> updateTalentProfile(TalentProfile profile) async {
    await Future.delayed(MockData.networkDelay);
    // Mock: just return the same profile as if it was saved
    return profile;
  }

  @override
  Future<List<TalentProfile>> searchTalents({
    String? query,
    String? skill,
    String? location,
  }) async {
    await Future.delayed(MockData.networkDelay);
    var results = MockData.talentProfiles.toList();

    if (query != null && query.isNotEmpty) {
      final q = query.toLowerCase();
      results = results.where((t) =>
        t.name.toLowerCase().contains(q) ||
        t.title.toLowerCase().contains(q)
      ).toList();
    }

    if (location != null && location.isNotEmpty) {
      results = results.where((t) =>
        t.location.toLowerCase().contains(location.toLowerCase())
      ).toList();
    }

    return results;
  }
}

// ══════════════════════════════════════════════════════════════════════
// JOBS
// ══════════════════════════════════════════════════════════════════════

/// TODO(backend): Replace with ApiJobRepository.
/// Endpoints: GET /api/v3/jobs, GET /api/v3/jobs/{id},
///            POST /api/v3/jobs/{id}/apply, GET /api/v3/applications
class MockJobRepository implements JobRepository {
  @override
  Future<List<Job>> getJobs({
    String? query,
    String? location,
    String? category,
    String? contractType,
  }) async {
    await Future.delayed(MockData.networkDelay);
    var results = MockData.jobs.toList();

    if (query != null && query.isNotEmpty) {
      final q = query.toLowerCase();
      results = results.where((j) =>
        j.title.toLowerCase().contains(q) ||
        j.company.toLowerCase().contains(q)
      ).toList();
    }

    if (location != null && location.isNotEmpty) {
      results = results.where((j) =>
        j.location.toLowerCase().contains(location.toLowerCase())
      ).toList();
    }

    if (category != null && category.isNotEmpty) {
      results = results.where((j) =>
        j.category.toLowerCase() == category.toLowerCase()
      ).toList();
    }

    return results;
  }

  @override
  Future<Job> getJobById(String id) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.jobs.firstWhere((j) => j.id == id);
  }

  @override
  Future<List<Job>> getRecruiterJobs(String recruiterId) async {
    await Future.delayed(MockData.networkDelay);
    // Mock: return a subset as if posted by this recruiter
    return MockData.jobs.where((j) => j.company == 'Cabinet RH Connect').toList();
  }

  @override
  Future<List<Job>> getRecommendedJobs(String talentId) async {
    await Future.delayed(MockData.networkDelay);
    // Mock: return first 4 jobs as "recommended"
    return MockData.jobs.take(4).toList();
  }

  @override
  Future<JobApplication> applyToJob(String jobId, String talentId) async {
    await Future.delayed(MockData.networkDelay);
    return JobApplication(
      id: 'app_new_${DateTime.now().millisecondsSinceEpoch}',
      jobId: jobId,
      talentId: talentId,
      status: ApplicationStatus.envoyee,
      appliedDate: DateTime.now(),
    );
  }

  @override
  Future<List<JobApplication>> getTalentApplications(String talentId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.talentApplications;
  }

  @override
  Future<List<JobApplication>> getJobApplications(String jobId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.talentApplications.where((a) => a.jobId == jobId).toList();
  }
}

// ══════════════════════════════════════════════════════════════════════
// TESTS
// ══════════════════════════════════════════════════════════════════════

/// TODO(backend): Replace with ApiTestRepository.
/// Endpoints: GET /api/v3/tests, GET /api/v3/tests/{id},
///            POST /api/v3/tests/{id}/submit, GET /api/v3/tests/history
class MockTestRepository implements TestRepository {
  @override
  Future<List<TestCategory>> getCategories() async {
    await Future.delayed(MockData.networkDelay);
    return MockData.testCategories;
  }

  @override
  Future<List<PsychometryTest>> getTests({String? categoryId}) async {
    await Future.delayed(MockData.networkDelay);
    if (categoryId != null) {
      return MockData.tests.where((t) => t.categoryId == categoryId).toList();
    }
    return MockData.tests;
  }

  @override
  Future<PsychometryTest> getTestById(String id) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.tests.firstWhere((t) => t.id == id);
  }

  @override
  Future<List<TestQuestion>> getTestQuestions(String testId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.sampleQuestions;
  }

  @override
  Future<TestResult> submitTest(String testId, Map<String, int> answers) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Longer delay for "processing"
    // Mock: calculate a fixed score
    return TestResult(
      id: 'result_new_${DateTime.now().millisecondsSinceEpoch}',
      testId: testId,
      testTitle: MockData.tests.firstWhere((t) => t.id == testId).title,
      score: 0.80,
      levelEarned: ProficiencyLevel.expert,
      completedDate: DateTime.now(),
      correctAnswers: 12,
      totalQuestions: 15,
    );
  }

  @override
  Future<List<TestResult>> getTestHistory(String userId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.testResults;
  }
}

// ══════════════════════════════════════════════════════════════════════
// MESSAGES
// ══════════════════════════════════════════════════════════════════════

/// TODO(backend): Replace with ApiMessageRepository.
/// Endpoints: GET /api/v3/conversations, GET /api/v3/messages/{convId},
///            POST /api/v3/messages/{convId}
class MockMessageRepository implements MessageRepository {
  @override
  Future<List<Conversation>> getConversations(String userId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.conversations;
  }

  @override
  Future<List<Message>> getMessages(String conversationId) async {
    await Future.delayed(MockData.networkDelay);
    return MockData.sampleMessages
        .where((m) => m.conversationId == conversationId)
        .toList();
  }

  @override
  Future<Message> sendMessage(String conversationId, String text) async {
    await Future.delayed(MockData.networkDelay);
    return Message(
      id: 'msg_new_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: 'current_user',
      text: text,
      sentAt: DateTime.now(),
      isMe: true,
    );
  }
}
