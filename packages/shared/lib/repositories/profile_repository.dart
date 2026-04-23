/// BigUp V3 — Profile Repository Interface
/// Defines the contract for fetching user profiles.
/// TODO(backend): Implement ApiProfileRepository hitting /api/v3/profiles
library;

import '../models/talent_profile.dart';
import '../models/recruiter_profile.dart';

abstract class ProfileRepository {
  /// Fetch the current talent user's profile.
  Future<TalentProfile> getTalentProfile(String userId);

  /// Fetch the current recruiter user's profile.
  Future<RecruiterProfile> getRecruiterProfile(String userId);

  /// Update talent profile fields.
  /// TODO(backend): PATCH /api/v3/profiles/{userId}
  Future<TalentProfile> updateTalentProfile(TalentProfile profile);

  /// Search for talents by skill, location, or name.
  /// Used by the Recruiter app's talent search feature.
  Future<List<TalentProfile>> searchTalents({
    String? query,
    String? skill,
    String? location,
  });
}
