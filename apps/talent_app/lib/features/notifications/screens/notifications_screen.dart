/// BigUp V3 Talent App — Notifications Screen (T21)
/// Shows all notifications: job matches, test results, messages, application updates.
/// Tapping a notification navigates to its target route.
/// Unread notifications are highlighted.
///
/// Mock data source: MockData.notifications
/// TODO(backend): Replace with notificationRepository.getNotifications(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Local copy so we can mark as read on tap
  late List<NotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    // TODO(backend): Fetch from notificationRepository.getNotifications(userId)
    _notifications = List.from(MockData.notifications);
  }

  void _onTap(NotificationItem item) {
    // Mark as read locally
    setState(() {
      final index = _notifications.indexWhere((n) => n.id == item.id);
      if (index != -1) {
        _notifications[index] = NotificationItem(
          id: item.id,
          type: item.type,
          title: item.title,
          body: item.body,
          createdAt: item.createdAt,
          isRead: true,
          targetRoute: item.targetRoute,
        );
      }
    });
    // Navigate to the target screen if defined
    if (item.targetRoute != null) {
      context.push(item.targetRoute!);
    }
  }

  void _markAllRead() {
    // TODO(backend): Call notificationRepository.markAllRead(userId)
    setState(() {
      _notifications = _notifications.map((n) => NotificationItem(
        id: n.id, type: n.type, title: n.title, body: n.body,
        createdAt: n.createdAt, isRead: true, targetRoute: n.targetRoute,
      )).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Notifications', style: AppTypography.titleMedium), // l10n: notifications_title
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: Text(
                'Mark all read', // l10n: btn_mark_all_read
                style: AppTypography.bodySmall.copyWith(color: AppColors.primaryLight),
              ),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_none,
              title: 'No Notifications', // l10n: empty_notifications_title
              subtitle: 'You\'re all caught up! Check back later.', // l10n: empty_notifications_subtitle
            )
          : ListView.builder(
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                return _NotificationTile(
                  item: _notifications[index],
                  onTap: () => _onTap(_notifications[index]),
                );
              },
            ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _NotificationTile extends StatelessWidget {
  final NotificationItem item;
  final VoidCallback onTap;

  const _NotificationTile({required this.item, required this.onTap});

  IconData get _icon {
    switch (item.type) {
      case NotificationType.jobMatch: return Icons.work_outline;
      case NotificationType.testResult: return Icons.assignment_turned_in;
      case NotificationType.messageReceived: return Icons.mail_outline;
      case NotificationType.applicationUpdate: return Icons.update;
      case NotificationType.interviewScheduled: return Icons.calendar_today;
      case NotificationType.systemAlert: return Icons.info_outline;
    }
  }

  Color get _iconColor {
    switch (item.type) {
      case NotificationType.jobMatch: return AppColors.primaryLight;
      case NotificationType.testResult: return AppColors.accentGreen;
      case NotificationType.messageReceived: return AppColors.accentBlue;
      case NotificationType.applicationUpdate: return AppColors.accentGold;
      case NotificationType.interviewScheduled: return AppColors.accentGreen;
      case NotificationType.systemAlert: return AppColors.textSecondary;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: item.isRead
              ? AppColors.surfaceWhite
              : AppColors.primaryLight.withValues(alpha: 0.05),
          border: const Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _iconColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(_icon, color: _iconColor, size: 22),
            ),
            const SizedBox(width: AppSpacing.md),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: AppTypography.titleSmall.copyWith(
                            fontWeight: item.isRead ? FontWeight.w600 : FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(_formatTime(item.createdAt), style: AppTypography.bodySmall),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    item.body,
                    style: AppTypography.bodySmall.copyWith(
                      color: item.isRead ? AppColors.textSecondary : AppColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Unread dot
            if (!item.isRead) ...[
              const SizedBox(width: AppSpacing.sm),
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: AppSpacing.sm),
                decoration: const BoxDecoration(
                  color: AppColors.primaryLight,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
