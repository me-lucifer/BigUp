/// BigUp V3 — Shared Enumerations
/// All enums used across both apps are defined here.
library;

/// User roles in the BigUp platform.
enum UserRole { talent, recruiter, admin }

/// Verification badge types displayed on profiles.
enum BadgeType { none, verified, premium, expert }

/// Skill proficiency levels matching client design reference.
enum ProficiencyLevel {
  debutant, // Beginner — 0-30%
  confirme, // Confirmed — 31-60%
  expert, // Expert — 61-85%
  maitrise, // Mastery — 86-100%
}

/// Job application status — shown in "My Applications" screen.
enum ApplicationStatus {
  envoyee, // Sent
  vue, // Viewed
  entretien, // Interview scheduled
  acceptee, // Accepted
  rejetee, // Rejected
}

/// Job listing status — shown in recruiter's "My Listings" screen.
enum ListingStatus { active, closed, draft }

/// Test result status.
enum TestStatus { notStarted, inProgress, completed, failed }

/// Payment transaction status for the mock wallet screen.
enum TransactionStatus { pending, completed, failed }

/// Notification types.
enum NotificationType {
  jobMatch,
  testResult,
  messageReceived,
  applicationUpdate,
  interviewScheduled,
  systemAlert,
}
