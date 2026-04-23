/// BigUp V3 — Talent Profile Model
/// Represents a talent/artisan user's full profile.
/// Used in: Talent Dashboard, Profile screens, Recruiter's talent search results.
library;

import '../constants/enums.dart';
import 'skill.dart';

class TalentProfile {
  final String id;
  final String name;
  final String title; // e.g. "Graphiste UI/UX"
  final String? photoUrl;
  final String? bio;
  final String location; // e.g. "Abidjan, Côte d'Ivoire"
  final BadgeType badge;
  final List<Skill> skills;
  final double profileCompletion; // 0.0 to 1.0
  final int testsCompleted;
  final int applicationsCount;

  const TalentProfile({
    required this.id,
    required this.name,
    required this.title,
    this.photoUrl,
    this.bio,
    required this.location,
    this.badge = BadgeType.none,
    this.skills = const [],
    this.profileCompletion = 0.0,
    this.testsCompleted = 0,
    this.applicationsCount = 0,
  });

  bool get isVerified => badge == BadgeType.verified || badge == BadgeType.expert;
}
