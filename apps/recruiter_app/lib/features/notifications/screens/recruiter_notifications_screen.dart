/// BigUp V3 Recruiter App — Notifications Screen (R20)
/// List of notifications with type icons, unread indicators, and
/// "Mark All Read" action. Tapping a notification marks it read and navigates.
///
/// Mock data source: MockData.notifications
/// TODO(backend): Replace with notificationsRepository.getNotifications(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class RecruiterNotificationsScreen extends StatefulWidget {
  const RecruiterNotificationsScreen({super.key});

  @override
  State<RecruiterNotificationsScreen> createState() => _RecruiterNotificationsScreenState();
}

class _RecruiterNotificationsScreenState extends State<RecruiterNotificationsScreen> {
  // TODO(backend): Initialize from notificationsRepository.getNotifications(userId)
  late List<NotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = List.from(MockData.notifications);
  }

  void _markAllRead() {
    setState(() {
      _notifications = _notifications.map((n) => NotificationItem(
        id: n.id,
        type: n.type,
        title: n.title,
        body: n.body,
        createdAt: n.createdAt,
        isRead: true,
        targetRoute: n.targetRoute,
      )).toList();
    });
  }

  void _onTap(NotificationItem n) {
    final idx = _notifications.indexWhere((x) => x.id == n.id);
    if (idx >= 0) {
      setState(() {
        _notifications[idx] = NotificationItem(
          id: n.id,
          type: n.type,
          title: n.title,
          body: n.body,
          createdAt: n.createdAt,
          isRead: true,
          targetRoute: n.targetRoute,
        );
      });
    }
    if (n.targetRoute != null) {
      context.push(n.targetRoute!);
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final isToday = time.day == now.day && time.month == now.month && time.year == now.year;
    if (isToday) return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    // l10n: month abbreviations
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[time.month - 1]} ${time.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Notifications', style: AppTypography.titleMedium), // l10n: notifications_title
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: Text('Mark All Read', style: AppTypography.bodySmall.copyWith(color: AppColors.primaryLight)), // l10n: btn_mark_read
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_none,
              title: 'No Notifications', // l10n: empty_notif_title
              subtitle: 'You\'re all caught up!', // l10n: empty_notif_subtitle
            )
          : ListView.builder(
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final n = _notifications[index];
                return _NotificationTile(
                  notification: n,
                  formattedTime: _formatTime(n.createdAt),
                  onTap: () => _onTap(n),
                );
              },
            ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _NotificationIcon extends StatelessWidget {
  final NotificationType type;
  const _NotificationIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;
    switch (type) {
      case NotificationType.jobMatch:
        icon = Icons.work_outline; color = AppColors.primaryLight; break;
      case NotificationType.testResult:
        icon = Icons.quiz_outlined; color = AppColors.accentGold; break;
      case NotificationType.messageReceived:
        icon = Icons.mail_outline; color = AppColors.accentBlue; break;
      case NotificationType.applicationUpdate:
        icon = Icons.description_outlined; color = AppColors.accentGreen; break;
      case NotificationType.interviewScheduled:
        icon = Icons.calendar_today; color = AppColors.accentGreen; break;
      case NotificationType.systemAlert:
        icon = Icons.info_outline; color = AppColors.textSecondary; break;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final NotificationItem notification;
  final String formattedTime;
  final VoidCallback onTap;

  const _NotificationTile({required this.notification, required this.formattedTime, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: AppSpacing.cardPadding,
            color: notification.isRead
                ? AppColors.surfaceWhite
                : AppColors.primaryLight.withValues(alpha: 0.04),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _NotificationIcon(type: notification.type),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification.title,
                        style: AppTypography.titleSmall.copyWith(
                          fontWeight: notification.isRead ? FontWeight.w500 : FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        notification.body,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        formattedTime,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (!notification.isRead)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(left: AppSpacing.xs, top: AppSpacing.xs),
                    decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                  ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
        ],
      ),
    );
  }
}
