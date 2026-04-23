/// BigUp V3 Recruiter App — Saved Talent / Favorites Screen (R16)
/// Displays a list of favorited talent profiles. Supports embedded: true
/// for use inside the bottom nav tab.
///
/// Mock data source: MockData.talentProfiles (first 4 as mock favorites)
/// TODO(backend): Replace with favoritesRepository.getFavorites(recruiterId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class FavoritesScreen extends StatefulWidget {
  /// When true, renders without its own Scaffold (for embedding in bottom nav tabs).
  final bool embedded;

  const FavoritesScreen({super.key, this.embedded = false});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // TODO(backend): Initialize from favoritesRepository.getFavorites(recruiterId)
  late List<String> _favoriteTalentIds;

  @override
  void initState() {
    super.initState();
    _favoriteTalentIds = MockData.talentProfiles.take(4).map((t) => t.id).toList();
  }

  void _onRemove(String id) {
    setState(() => _favoriteTalentIds.remove(id));
  }

  Widget _buildBody() {
    // TODO(backend): Fetch talent details from talentRepository.getByIds(_favoriteTalentIds)
    final favorites = MockData.talentProfiles.where((t) => _favoriteTalentIds.contains(t.id)).toList();

    if (favorites.isEmpty) {
      return const EmptyState(
        icon: Icons.favorite_border,
        title: 'No Saved Talents', // l10n: empty_favorites_title
        subtitle: 'Tap the heart icon on a talent profile to save them here.', // l10n: empty_favorites_subtitle
      );
    }

    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final talent = favorites[index];
        return _FavoriteTalentCard(
          talent: talent,
          onTap: () => context.push(RecruiterRoutes.talentProfile.replaceAll(':id', talent.id)),
          onRemove: () => _onRemove(talent.id),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.embedded) {
      return Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg, bottom: AppSpacing.sm),
              child: Text('Saved Talent', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: favorites_title
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Saved Talent', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: favorites_title
      ),
      body: _buildBody(),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _FavoriteTalentCard extends StatelessWidget {
  final TalentProfile talent;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _FavoriteTalentCard({
    required this.talent,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusCard,
          boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                UserAvatar(name: talent.name, photoUrl: talent.photoUrl, radius: 24),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        talent.name,
                        style: AppTypography.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        talent.title,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                VerifiedBadge(type: talent.badge),
                const SizedBox(width: AppSpacing.xs),
                GestureDetector(
                  onTap: onRemove,
                  child: const Icon(Icons.favorite, color: AppColors.accentRed, size: 22),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              children: talent.skills.take(2).map((s) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                  decoration: BoxDecoration(
                    color: s.color.withValues(alpha: 0.1),
                    borderRadius: AppSpacing.borderRadiusBadge,
                  ),
                  child: Text(
                    s.name,
                    style: AppTypography.labelSmall.copyWith(color: s.color),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(Icons.quiz_outlined, size: 14, color: AppColors.textSecondary),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '${talent.testsCompleted} tests completed', // l10n: tests_completed
                  style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),
                Text(
                  '${(talent.profileCompletion * 100).toInt()}% profile', // l10n: profile_pct
                  style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                TextButton(
                  onPressed: onTap,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'View Profile', // l10n: btn_view_profile
                    style: AppTypography.bodySmall.copyWith(color: AppColors.primaryLight),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
