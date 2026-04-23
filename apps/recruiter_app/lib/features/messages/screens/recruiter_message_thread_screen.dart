/// BigUp V3 Recruiter App — Message Thread Screen (R15)
/// Chat view for a single conversation with a candidate. Messages
/// on the right (recruiter / purple), theirs on the left (white).
/// Typing input at the bottom. Mock sends appended locally.
///
/// Mock data source: MockData.sampleMessages, MockData.conversations
/// TODO(backend): Replace with messageRepository.getMessages(conversationId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class RecruiterMessageThreadScreen extends StatefulWidget {
  const RecruiterMessageThreadScreen({super.key});

  @override
  State<RecruiterMessageThreadScreen> createState() => _RecruiterMessageThreadScreenState();
}

class _RecruiterMessageThreadScreenState extends State<RecruiterMessageThreadScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<Message> _messages;
  late Conversation _conversation;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final convId = GoRouterState.of(context).pathParameters['id'] ?? '';
    // TODO(backend): Fetch from messageRepository.getConversation(convId)
    _conversation = MockData.conversations.firstWhere(
      (c) => c.id == convId,
      orElse: () => MockData.conversations.first,
    );
    _messages = MockData.sampleMessages
        .where((m) => m.conversationId == _conversation.id)
        .toList();
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSend() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    // TODO(backend): Call messageRepository.sendMessage(conversationId, text)
    setState(() {
      _messages.add(Message(
        id: 'msg_local_${DateTime.now().millisecondsSinceEpoch}',
        conversationId: _conversation.id,
        senderId: 'recruiter_001',
        text: text,
        sentAt: DateTime.now(),
        isMe: true,
      ));
      _inputController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWhite,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Row(
          children: [
            UserAvatar(
              name: _conversation.participantName,
              photoUrl: _conversation.participantPhotoUrl,
              radius: 18,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_conversation.participantName, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text('Online', style: AppTypography.bodySmall.copyWith(color: AppColors.accentGreen), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: status_online
                ],
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.textPrimary),
            onSelected: (val) {
              if (val == 'profile') {
                context.push(RecruiterRoutes.talentProfile.replaceAll(':id', 'talent_001')); // mock
              } else if (val == 'schedule') {
                context.push(RecruiterRoutes.scheduleInterview);
              } else if (val == 'block') {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User blocked'))); // l10n: user_blocked
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'profile', child: Text('View Profile')), // l10n: btn_view_profile
              const PopupMenuItem(value: 'schedule', child: Text('Schedule Interview')), // l10n: btn_schedule
              const PopupMenuItem(value: 'block', child: Text('Block')), // l10n: btn_block
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const EmptyState(
                    icon: Icons.chat_bubble_outline,
                    title: 'No messages yet', // l10n: empty_thread_title
                    subtitle: 'Start the conversation!', // l10n: empty_thread_subtitle
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      final showDate = index == 0 ||
                          _messages[index - 1].sentAt.day != msg.sentAt.day;
                      return Column(
                        children: [
                          if (showDate) _DateSeparator(date: msg.sentAt),
                          _MessageBubble(message: msg),
                        ],
                      );
                    },
                  ),
          ),
          _InputBar(controller: _inputController, onSend: _onSend),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _MessageBubble extends StatelessWidget {
  final Message message;
  const _MessageBubble({required this.message});

  String _formatTime(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[
            const CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.divider,
              child: Icon(Icons.person, size: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primaryLight : AppColors.surfaceWhite,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isMe ? 16 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 16),
                ),
                boxShadow: isMe ? null : [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    message.text,
                    style: AppTypography.bodyMedium.copyWith(
                      color: isMe ? AppColors.textOnDark : AppColors.textPrimary,
                    ),
                    maxLines: 50,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _formatTime(message.sentAt),
                    style: AppTypography.bodySmall.copyWith(
                      color: isMe ? AppColors.textOnDark.withValues(alpha: 0.7) : AppColors.textSecondary,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateSeparator extends StatelessWidget {
  final DateTime date;
  const _DateSeparator({required this.date});

  String _format(DateTime d) {
    // l10n: month abbreviations — replace with DateFormat when l10n is wired
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          const Expanded(child: Divider(color: AppColors.divider)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Text(_format(date), style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const Expanded(child: Divider(color: AppColors.divider)),
        ],
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  const _InputBar({required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.surfacePage,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.divider),
                ),
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'Type a message...', // l10n: message_hint
                    hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: AppTypography.bodyMedium,
                  maxLines: 4,
                  minLines: 1,
                  textInputAction: TextInputAction.newline,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            GestureDetector(
              onTap: onSend,
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                child: const Icon(Icons.send, color: AppColors.textOnDark, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
