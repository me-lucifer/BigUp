/// BigUp V3 — Job Model
/// Represents a job listing / opportunity.
/// Used in: Job Search, Recommended Opportunities, Recruiter Listings.
library;

import '../constants/enums.dart';

class Job {
  final String id;
  final String title; // e.g. "UI Designer - Abidjan"
  final String company;
  final String? companyLogoUrl;
  final String location; // e.g. "Abidjan"
  final String country; // e.g. "Côte d'Ivoire"
  final String? countryFlag; // Emoji flag e.g. "🇨🇮"
  final String category; // e.g. "Design", "Tech", "Construction"
  final String contractType; // e.g. "Freelance", "Full-time", "Contract"
  final String description;
  final List<String> requirements;
  final List<String> requiredSkills;
  final String? salaryRange;
  final ListingStatus status;
  final DateTime postedDate;
  final int applicantCount;

  const Job({
    required this.id,
    required this.title,
    required this.company,
    this.companyLogoUrl,
    required this.location,
    required this.country,
    this.countryFlag,
    required this.category,
    required this.contractType,
    required this.description,
    this.requirements = const [],
    this.requiredSkills = const [],
    this.salaryRange,
    this.status = ListingStatus.active,
    required this.postedDate,
    this.applicantCount = 0,
  });
}

/// A talent's application to a job.
class JobApplication {
  final String id;
  final String jobId;
  final String talentId;
  final ApplicationStatus status;
  final DateTime appliedDate;

  const JobApplication({
    required this.id,
    required this.jobId,
    required this.talentId,
    required this.status,
    required this.appliedDate,
  });
}
