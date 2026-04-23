/// BigUp V3 Talent App — Community Feed Screen (T16)
/// Shows a mock social feed of skill showcases and community posts.
/// Two tabs: Feed and WhatsApp Groups. Tapping a post opens T17.
///
/// Mock data: generated inline — no dedicated model for posts yet.
/// TODO(backend): Replace with communityRepository.getFeed(page)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class CommunityFeedScreen extends StatefulWidget {
  const CommunityFeedScreen({super.key});

  @override
  State<CommunityFeedScreen> createState() => _CommunityFeedScreenState();
}

class _CommunityFeedScreenState extends State<CommunityFeedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock posts — inline data for prototype
  static final _posts = [
    _PostData(
      id: 'post_001',
      authorName: 'Aya Koné',
      authorTitle: 'Graphiste UI/UX',
      timeAgo: '2h ago',
      content: 'Just passed the Design Graphique — Advanced test with 94%! 🎉 So proud of this achievement. Keep pushing everyone!',
      likeCount: 47,
      commentCount: 12,
      skillTag: 'Design Graphique',
    ),
    _PostData(
      id: 'post_002',
      authorName: 'Moussa Diallo',
      authorTitle: 'Développeur Web Full-Stack',
      timeAgo: '5h ago',
      content: 'Looking for a Laravel developer for a 3-month project in Dakar. DM me if interested. The pay is competitive.',
      likeCount: 23,
      commentCount: 8,
      skillTag: 'Développement Web',
    ),
    _PostData(
      id: 'post_003',
      authorName: 'Fatoumata Bamba',
      authorTitle: 'Community Manager',
      timeAgo: '1d ago',
      content: 'Pro tip: Always tailor your profile skills to the jobs you\'re applying for. Recruiters look at skill match first! 💡',
      likeCount: 89,
      commentCount: 31,
      skillTag: null,
    ),
    _PostData(
      id: 'post_004',
      authorName: 'Kofi Mensah',
      authorTitle: 'Électricien Bâtiment',
      timeAgo: '2d ago',
      content: 'Got my BigUp Verified badge today after passing the Electrical Safety certification. Highly recommend taking the exam!',
      likeCount: 62,
      commentCount: 15,
      skillTag: 'Électricité',
    ),
    _PostData(
      id: 'post_005',
      authorName: 'Aminata Traoré',
      authorTitle: 'Monteur Vidéo',
      timeAgo: '3d ago',
      content: 'New showreel just dropped! 6 months of work summarized in 2 minutes. Check it out and let me know what you think.',
      likeCount: 134,
      commentCount: 44,
      skillTag: 'Montage Vidéo',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Community', style: AppTypography.titleMedium), // l10n: community_title
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primaryLight,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryLight,
          tabs: const [
            Tab(text: 'Feed'), // l10n: tab_feed
            Tab(text: 'Groups'), // l10n: tab_groups
          ],
        ),
      ),
      // FAB for new post
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO(backend): Navigate to new post composer
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Post composer coming soon')), // l10n: post_soon
          );
        },
        backgroundColor: AppColors.primaryLight,
        child: const Icon(Icons.add, color: AppColors.textOnDark),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFeed(context),
          _buildGroups(context),
        ],
      ),
    );
  }

  Widget _buildFeed(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: _PostCard(
            post: _posts[index],
            onTap: () => context.push('/community/${_posts[index].id}'),
          ),
        );
      },
    );
  }

  Widget _buildGroups(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          'Join community WhatsApp groups', // l10n: groups_subtitle
          style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSpacing.md),
        ...MockData.whatsappGroups.map((group) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: _GroupCard(group: group),
        )),
      ],
    );
  }
}

// ── Data & Sub-widgets ────────────────────────────────────────────────────────

class _PostData {
  final String id;
  final String authorName;
  final String authorTitle;
  final String timeAgo;
  final String content;
  final int likeCount;
  final int commentCount;
  final String? skillTag;

  const _PostData({
    required this.id,
    required this.authorName,
    required this.authorTitle,
    required this.timeAgo,
    required this.content,
    required this.likeCount,
    required this.commentCount,
    this.skillTag,
  });
}

class _PostCard extends StatefulWidget {
  final _PostData post;
  final VoidCallback onTap;

  const _PostCard({required this.post, required this.onTap});

  @override
  State<_PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<_PostCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Author row
            Row(
              children: [
                UserAvatar(name: widget.post.authorName, radius: 20),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.post.authorName, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(widget.post.authorTitle, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Text(widget.post.timeAgo, style: AppTypography.bodySmall),
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            // Post content
            Text(
              widget.post.content,
              style: AppTypography.bodyMedium,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),

            // Skill tag
            if (widget.post.skillTag != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusBadge,
                ),
                child: Text(
                  '#${widget.post.skillTag}',
                  style: AppTypography.labelSmall.copyWith(color: AppColors.primaryLight),
                ),
              ),
            ],

            const SizedBox(height: AppSpacing.md),
            const Divider(color: AppColors.divider),
            const SizedBox(height: AppSpacing.sm),

            // Actions row
            Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => _liked = !_liked),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _liked ? Icons.favorite : Icons.favorite_border,
                        color: _liked ? AppColors.accentRed : AppColors.textSecondary,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        '${widget.post.likeCount + (_liked ? 1 : 0)}',
                        style: AppTypography.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.chat_bubble_outline, color: AppColors.textSecondary, size: 20),
                    const SizedBox(width: AppSpacing.xs),
                    Text('${widget.post.commentCount}', style: AppTypography.bodySmall),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.share_outlined, color: AppColors.textSecondary, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  final Map<String, dynamic> group;

  const _GroupCard({required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.groups, color: AppColors.accentGreen, size: 24),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(group['name'] as String, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text('${group['members']} members', style: AppTypography.bodySmall), // l10n: group_members
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              // TODO(backend): Open WhatsApp deep link
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Opening ${group['name']}...')), // l10n: opening_group
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.accentGreen,
                borderRadius: AppSpacing.borderRadiusButton,
              ),
              child: Text(
                'Join', // l10n: btn_join
                style: AppTypography.labelLarge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
