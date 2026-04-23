/// BigUp V3 — Verified / Premium Badge Widget
/// Matches the "Vérifié par Big-Up" green badge and "Premium Account"
/// gold badge from the client design references.
library;

import 'package:flutter/material.dart';

import '../constants/enums.dart';

class VerifiedBadge extends StatelessWidget {
  /// The type of badge to display.
  final BadgeType type;

  const VerifiedBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    if (type == BadgeType.none) return const SizedBox.shrink();

    return Image.asset(
      'assets/icons/badge_verify.png',
      package: 'shared',
      width: 100,
      height: 100,
    );
  }
}
