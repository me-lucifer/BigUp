/// BigUp V3 Talent App — Messages List Screen (T19)
/// Shows all conversations with preview of last message, timestamp,
/// and unread badge. Tapping a conversation opens the thread (T20).
///
/// Mock data source: MockData.conversations
/// TODO(backend): Replace with messageRepository.getConversations(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class MessagesListScreen extends StatelessWidget {
  /// When true, renders without its own Scaffold (for embedding in bottom nav tabs).
  final bool embedded;

  const MessagesListScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Stream from messageRepository.getConversations(userId)
    final conversations = MockData.conversations;

    final body = conversations.isEmpty
        ? const EmptyState(
            icon: Icons.mail_outline,
            title: 'No Messages Yet', // l10n: empty_messages_title
            subtitle: 'When recruiters contact you, conversations will appear here.', // l10n: empty_messages_subtitle
          )
        : ListView.builder(
            itemCount: conversations.length,
            itemBuilder: (context, index) {
              return _ConversationTile(
                conversation: conversations[index],
                onTap: () => context.push('/messages/${conversations[index].id}'),
              );
            },
          );

    if (embedded) {
      return Column(
        children: [
          // Inline header when embedded (no AppBar/Scaffold)
          SafeArea(
            bottom: false,
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg, bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Messages', style: AppTypography.titleMedium), // l10n: messages_title
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('New message coming soon')), // l10n: new_message_soon
                      );
                    },
                    tooltip: 'New Message', // l10n: btn_new_message
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: body),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Messages', style: AppTypography.titleMedium), // l10n: messages_title
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              // TODO(backend): New conversation composer
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('New message coming soon')), // l10n: new_message_soon
              );
            },
            tooltip: 'New Message', // l10n: btn_new_message
          ),
        ],
      ),
      body: body,
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _ConversationTile extends StatelessWidget {
  final Conversation conversation;
  final VoidCallback onTap;

  const _ConversationTile({required this.conversation, required this.onTap});

  /// Format time as "10:30" for today, or "Apr 12" for older messages.
  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final isToday = time.day == now.day && time.month == now.month && time.year == now.year;
    if (isToday) {
      return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    }
    // l10n: month abbreviations — replace with DateFormat when l10n is wired
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[time.month - 1]} ${time.day}';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: conversation.isUnread
              ? AppColors.primaryLight.withValues(alpha: 0.04)
              : AppColors.surfaceWhite,
          border: const Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            // Avatar with unread indicator
            Stack(
              children: [
                UserAvatar(
                  name: conversation.participantName,
                  photoUrl: conversation.participantPhotoUrl,
                  radius: 24,
                ),
                if (conversation.isUnread)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surfaceWhite, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: AppSpacing.md),

            // Name + last message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conversation.participantName,
                    style: AppTypography.titleSmall.copyWith(
                      fontWeight: conversation.isUnread ? FontWeight.w700 : FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    conversation.lastMessage,
                    style: AppTypography.bodySmall.copyWith(
                      color: conversation.isUnread ? AppColors.textPrimary : AppColors.textSecondary,
                      fontWeight: conversation.isUnread ? FontWeight.w500 : FontWeight.w400,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            const SizedBox(width: AppSpacing.sm),

            // Time + unread count
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatTime(conversation.lastMessageTime),
                  style: AppTypography.bodySmall.copyWith(
                    color: conversation.isUnread ? AppColors.primaryLight : AppColors.textSecondary,
                  ),
                ),
                if (conversation.unreadCount > 0) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${conversation.unreadCount}',
                        style: AppTypography.labelSmall.copyWith(color: AppColors.textOnDark),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
