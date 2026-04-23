/// BigUp V3 — Job Repository Interface
/// Defines the contract for job listing operations.
/// TODO(backend): Implement ApiJobRepository hitting /api/v3/jobs
library;

import '../models/job.dart';

abstract class JobRepository {
  /// Get jobs with optional filters. Used by Talent job search.
  Future<List<Job>> getJobs({
    String? query,
    String? location,
    String? category,
    String? contractType,
  });

  /// Get a single job by ID. Used by Job Detail screen.
  Future<Job> getJobById(String id);

  /// Get jobs posted by a recruiter. Used by Recruiter's My Listings.
  Future<List<Job>> getRecruiterJobs(String recruiterId);

  /// Get recommended jobs for a talent. Used by Talent Dashboard.
  Future<List<Job>> getRecommendedJobs(String talentId);

  /// Apply to a job. Returns the created application.
  /// TODO(backend): POST /api/v3/jobs/{jobId}/apply
  Future<JobApplication> applyToJob(String jobId, String talentId);

  /// Get applications submitted by a talent.
  Future<List<JobApplication>> getTalentApplications(String talentId);

  /// Get applications received for a job listing.
  Future<List<JobApplication>> getJobApplications(String jobId);
}
