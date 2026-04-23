/// BigUp V3 — Notification Model
/// Used in: Notifications screen in both apps.
library;

import '../constants/enums.dart';

class NotificationItem {
  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;
  final String? targetRoute; // Route to navigate to when tapped

  const NotificationItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    this.isRead = false,
    this.targetRoute,
  });
}
