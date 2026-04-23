/// BigUp V3 — Skill Model
/// Represents a user's skill with proficiency level.
/// Displayed as colored cards on the Talent Dashboard.
library;

import '../constants/enums.dart';
import 'package:flutter/material.dart';

class Skill {
  final String id;
  final String name;
  final double percentage; // 0.0 to 1.0
  final ProficiencyLevel level;
  final Color color; // Skill category color from AppColors

  const Skill({
    required this.id,
    required this.name,
    required this.percentage,
    required this.level,
    required this.color,
  });

  /// Human-readable proficiency label.
  String get levelLabel {
    switch (level) {
      case ProficiencyLevel.debutant:
        return 'Beginner'; // l10n: proficiency_beginner
      case ProficiencyLevel.confirme:
        return 'Confirmed'; // l10n: proficiency_confirmed
      case ProficiencyLevel.expert:
        return 'Expert'; // l10n: proficiency_expert
      case ProficiencyLevel.maitrise:
        return 'Mastery'; // l10n: proficiency_mastery
    }
  }

  /// Display percentage as integer string (e.g. "95%").
  String get percentageDisplay => '${(percentage * 100).round()}%';
}
