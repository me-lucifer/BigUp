/// BigUp V3 — Recruiter Profile Model
/// Represents a recruiter / company user profile.
/// Used in: Recruiter Dashboard, Company Profile, Settings.
library;

import '../constants/enums.dart';

class RecruiterProfile {
  final String id;
  final String name;
  final String companyName; // e.g. "Cabinet RH Connect"
  final String? photoUrl;
  final String? companyDescription;
  final String location;
  final BadgeType badge; // Usually BadgeType.premium
  final int recommendedTalents;
  final int activeCandidatures;
  final int scheduledInterviews;
  final int publishedListings;

  const RecruiterProfile({
    required this.id,
    required this.name,
    required this.companyName,
    this.photoUrl,
    this.companyDescription,
    required this.location,
    this.badge = BadgeType.none,
    this.recommendedTalents = 0,
    this.activeCandidatures = 0,
    this.scheduledInterviews = 0,
    this.publishedListings = 0,
  });

  bool get isPremium => badge == BadgeType.premium;
}
