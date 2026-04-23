/// BigUp V3 — Bottom Navigation Bar Widget
/// 5-tab navigation bar used on both apps.
/// Talent tabs: Accueil, Recherche, Missions, Messages, Mon Compte
/// Recruiter tabs: Accueil, Recherche, Messages, Favoris, Mon Compte
///
/// [currentIndex] — Active tab index (0-4).
/// [onTap] — Callback with the tapped tab index.
/// [items] — List of BottomNavItem defining each tab.
library;

import 'package:flutter/material.dart';

class BottomNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavItem> items;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  /// Predefined tabs for the Talent app.
  static const talentItems = [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home', // l10n: nav_home — FR: Accueil
    ),
    BottomNavItem(
      icon: Icons.search_outlined,
      activeIcon: Icons.search,
      label: 'Search', // l10n: nav_search — FR: Recherche
    ),
    BottomNavItem(
      icon: Icons.work_outline,
      activeIcon: Icons.work,
      label: 'Missions', // l10n: nav_missions — FR: Missions
    ),
    BottomNavItem(
      icon: Icons.mail_outline,
      activeIcon: Icons.mail,
      label: 'Messages', // l10n: nav_messages
    ),
    BottomNavItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Account', // l10n: nav_account — FR: Mon Compte
    ),
  ];

  /// Predefined tabs for the Recruiter app.
  static const recruiterItems = [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home', // l10n: nav_home — FR: Accueil
    ),
    BottomNavItem(
      icon: Icons.search_outlined,
      activeIcon: Icons.search,
      label: 'Search', // l10n: nav_search — FR: Recherche
    ),
    BottomNavItem(
      icon: Icons.mail_outline,
      activeIcon: Icons.mail,
      label: 'Messages', // l10n: nav_messages
    ),
    BottomNavItem(
      icon: Icons.favorite_border,
      activeIcon: Icons.favorite,
      label: 'Favorites', // l10n: nav_favorites — FR: Favoris
    ),
    BottomNavItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Account', // l10n: nav_account — FR: Mon Compte
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: items.map((item) {
        return BottomNavigationBarItem(
          icon: Icon(item.icon),
          activeIcon: Icon(item.activeIcon),
          label: item.label,
        );
      }).toList(),
    );
  }
}
