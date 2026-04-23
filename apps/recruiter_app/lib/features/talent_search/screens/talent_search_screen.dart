/// BigUp V3 Recruiter App — Talent Search Screen (R02 + R03 combined)
/// Search and filter talent profiles with inline results.
/// Supports embedded: true for use in bottom nav tab.
///
/// Mock data source: MockData.talentProfiles
/// TODO(backend): Replace with talentRepository.searchTalents(query, filters)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TalentSearchScreen extends StatefulWidget {
  /// When true, renders without its own Scaffold (for embedding in bottom nav tabs).
  final bool embedded;

  const TalentSearchScreen({super.key, this.embedded = false});

  @override
  State<TalentSearchScreen> createState() => _TalentSearchScreenState();
}

class _TalentSearchScreenState extends State<TalentSearchScreen> {
  String _searchQuery = '';
  String? _selectedSkill;
  final Set<String> _favorites = {};

  static const _skillFilters = ['Design', 'Tech', 'Construction', 'Marketing', 'Media'];

  List<TalentProfile> get _filteredTalents {
    // TODO(backend): Call talentRepository.searchTalents(_searchQuery, _selectedSkill)
    var talents = MockData.talentProfiles;
    if (_selectedSkill != null) {
      talents = talents.where((t) => t.skills.any((s) => s.name.contains(_selectedSkill!))).toList();
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      talents = talents.where((t) =>
        t.name.toLowerCase().contains(q) || t.title.toLowerCase().contains(q),
      ).toList();
    }
    return talents;
  }

  Widget _buildBody() {
    final filtered = _filteredTalents;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: SearchBarCustom(
            hintText: 'Search by name, skill...', // l10n: search_talent_hint
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        // Filter chips row
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            children: [
              _FilterChip(
                label: 'All', // l10n: filter_all
                selected: _selectedSkill == null,
                onTap: () => setState(() => _selectedSkill = null),
              ),
              ..._skillFilters.map((skill) => _FilterChip(
                label: skill,
                selected: _selectedSkill == skill,
                onTap: () => setState(() => _selectedSkill = _selectedSkill == skill ? null : skill),
              )),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            '${filtered.length} talents found', // l10n: talents_found
            style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: filtered.isEmpty
              ? const EmptyState(
                  icon: Icons.search_off,
                  title: 'No talents found', // l10n: empty_search_title
                  subtitle: 'Try different keywords or filters.', // l10n: empty_search_subtitle
                )
              : ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final talent = filtered[index];
                    return _TalentResultCard(
                      talent: talent,
                      isFavorited: _favorites.contains(talent.id),
                      onFavoriteToggle: () {
                        setState(() {
                          if (_favorites.contains(talent.id)) {
                            _favorites.remove(talent.id);
                          } else {
                            _favorites.add(talent.id);
                          }
                        });
                      },
                      onTap: () => context.push(RecruiterRoutes.talentProfile.replaceAll(':id', talent.id)),
                    );
                  },
                ),
        ),
      ],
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
              child: Text('Find Talent', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: find_talent_title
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
        title: Text('Find Talent', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: find_talent_title
      ),
      body: _buildBody(),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryLight : AppColors.surfaceWhite,
          borderRadius: AppSpacing.borderRadiusBadge,
          border: Border.all(color: selected ? AppColors.primaryLight : AppColors.divider),
        ),
        child: Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: selected ? AppColors.textOnDark : AppColors.textPrimary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class _TalentResultCard extends StatelessWidget {
  final TalentProfile talent;
  final bool isFavorited;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  const _TalentResultCard({
    required this.talent,
    required this.isFavorited,
    required this.onFavoriteToggle,
    required this.onTap,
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
                UserAvatar(name: talent.name, photoUrl: talent.photoUrl, radius: 28),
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
                      Text(
                        talent.location,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    VerifiedBadge(type: talent.badge),
                    const SizedBox(height: AppSpacing.xs),
                    GestureDetector(
                      onTap: onFavoriteToggle,
                      child: Icon(
                        isFavorited ? Icons.favorite : Icons.favorite_border,
                        color: isFavorited ? AppColors.accentRed : AppColors.textSecondary,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: AppSpacing.lg),
            // Skill pills
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: talent.skills.take(3).map((s) {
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
            // Profile completion bar
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: ClipRRect(
                    borderRadius: AppSpacing.borderRadiusBadge,
                    child: LinearProgressIndicator(
                      value: talent.profileCompletion,
                      backgroundColor: AppColors.divider,
                      color: AppColors.primaryLight,
                      minHeight: 4,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  '${talent.testsCompleted} tests', // l10n: tests_completed
                  style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
