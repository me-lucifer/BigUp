/// BigUp V3 Talent App — Community Post Detail Screen (T17)
/// Full post view with comments section.
/// Receives post ID from route param: /community/:id
/// Mock comments generated inline.
/// TODO(backend): Replace with communityRepository.getPost(postId) + getComments()
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class CommunityPostScreen extends StatefulWidget {
  const CommunityPostScreen({super.key});

  @override
  State<CommunityPostScreen> createState() => _CommunityPostScreenState();
}

class _CommunityPostScreenState extends State<CommunityPostScreen> {
  final TextEditingController _commentController = TextEditingController();
  bool _liked = false;

  // Mock comments inline
  final _comments = [
    _CommentData(
      author: 'Moussa Diallo',
      timeAgo: '1h ago',
      text: 'Congratulations! Well deserved! 👏',
    ),
    _CommentData(
      author: 'Fatoumata Bamba',
      timeAgo: '2h ago',
      text: 'Amazing achievement! What study resources did you use?',
    ),
    _CommentData(
      author: 'Kofi Mensah',
      timeAgo: '3h ago',
      text: 'Inspiring! I\'m working towards mine too.',
    ),
  ];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _onAddComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    // TODO(backend): Post comment via communityRepository.addComment()
    setState(() {
      _comments.insert(
        0,
        _CommentData(author: 'Aya Koné', timeAgo: 'Just now', text: text),
      );
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Post',
          style: AppTypography.titleMedium,
        ), // l10n: post_title
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                // ── Post content ─────────────────────────────────────
                Container(
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: AppSpacing.borderRadiusCard,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const UserAvatar(name: 'Aya Koné', radius: 22),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Aya Koné',
                                  style: AppTypography.titleSmall,
                                ),
                                Text(
                                  'Graphiste UI/UX · 2h ago',
                                  style: AppTypography.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.more_horiz,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Text(
                        'Just passed the Design Graphique — Advanced test with 94%! 🎉 So proud of this achievement. Keep pushing everyone! The key was consistent practice and reviewing the fundamentals before attempting the advanced level.',
                        style: AppTypography.bodyLarge,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withValues(alpha: 0.1),
                          borderRadius: AppSpacing.borderRadiusBadge,
                        ),
                        child: Text(
                          '#Design Graphique',
                          style: AppTypography.labelSmall.copyWith(
                            color: AppColors.primaryLight,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const Divider(color: AppColors.divider),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => setState(() => _liked = !_liked),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _liked
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: _liked
                                      ? AppColors.accentRed
                                      : AppColors.textSecondary,
                                  size: 20,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Text(
                                  '${47 + (_liked ? 1 : 0)} Likes',
                                  style: AppTypography.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.lg),
                          Text(
                            '${_comments.length} Comments',
                            style: AppTypography.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // ── Comments ─────────────────────────────────────────
                Text(
                  'Comments',
                  style: AppTypography.titleMedium,
                ), // l10n: comments_title
                const SizedBox(height: AppSpacing.md),
                ..._comments.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _CommentTile(comment: c),
                  ),
                ),
              ],
            ),
          ),

          // ── Comment input ────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: const BoxDecoration(
              color: AppColors.surfaceWhite,
              border: Border(top: BorderSide(color: AppColors.divider)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Write a comment...', // l10n: comment_hint
                        hintStyle: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textHint,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(
                            color: AppColors.divider,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  GestureDetector(
                    onTap: _onAddComment,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.send,
                        color: AppColors.textOnDark,
                        size: 18,
                      ),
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

class _CommentData {
  final String author;
  final String timeAgo;
  final String text;
  _CommentData({
    required this.author,
    required this.timeAgo,
    required this.text,
  });
}

class _CommentTile extends StatelessWidget {
  final _CommentData comment;
  const _CommentTile({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UserAvatar(name: comment.author, radius: 16),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: AppSpacing.borderRadiusCard,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      comment.author,
                      style: AppTypography.titleSmall.copyWith(fontSize: 13),
                    ),
                    const Spacer(),
                    Text(comment.timeAgo, style: AppTypography.bodySmall),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  comment.text,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
