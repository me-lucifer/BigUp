/// BigUp V3 Recruiter App — Dashboard / Home Screen (R01)
/// Primary shell screen with bottom nav. Tab 0: Dashboard with stat cards,
/// top candidates, active listings, and quick actions.
///
/// Mock data source: MockData.currentRecruiter, MockData.talentProfiles, MockData.jobs
/// TODO(backend): Replace MockData with Provider-based repository calls
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../features/favorites/screens/favorites_screen.dart';
import '../../../features/messages/screens/recruiter_messages_list_screen.dart';
import '../../../features/settings/screens/recruiter_settings_screen.dart';
import '../../../features/talent_search/screens/talent_search_screen.dart';

class RecruiterHomeScreen extends StatefulWidget {
  const RecruiterHomeScreen({super.key});

  @override
  State<RecruiterHomeScreen> createState() => _RecruiterHomeScreenState();
}

class _RecruiterHomeScreenState extends State<RecruiterHomeScreen> {
  int _currentNavIndex = 0;

  void _onNavTap(int index) {
    setState(() => _currentNavIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: _buildBody(),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentNavIndex,
        items: AppBottomNavBar.recruiterItems,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentNavIndex) {
      case 0:
        return _buildDashboard();
      case 1:
        return const TalentSearchScreen(embedded: true); // R02
      case 2:
        return const RecruiterMessagesListScreen(embedded: true); // R14
      case 3:
        return const FavoritesScreen(embedded: true); // R16
      case 4:
        return const RecruiterSettingsScreen(embedded: true); // R18
      default:
        return _buildDashboard();
    }
  }

  Widget _buildDashboard() {
    // TODO(backend): Fetch from recruiterRepository.getDashboard()
    final recruiter = MockData.currentRecruiter;
    final topTalents = MockData.talentProfiles.take(5).toList();
    final activeJobs = MockData.jobs
        .where((j) => j.status == ListingStatus.active)
        .take(3)
        .toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Gradient Header ─────────────────────────────────────────
          GradientHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderLogoRow(
                  onNotificationTap: () =>
                      context.push(RecruiterRoutes.notifications),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    UserAvatar(
                      name: recruiter.name,
                      photoUrl: recruiter.photoUrl,
                      radius: AppSpacing.avatarRadiusLarge,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recruiter.name,
                            style: AppTypography.titleLarge.copyWith(
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            recruiter.companyName,
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.textOnDark70,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    VerifiedBadge(type: recruiter.badge),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Welcome back, ${recruiter.name.split(' ').first}! You have ${recruiter.activeCandidatures} active candidates.', // l10n: recruiter_welcome
                  style: AppTypography.bodyMedium.copyWith(color: Colors.white),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ── Stat Cards 2×2 grid ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
              childAspectRatio: 1.6,
              children: [
                StatCard(
                  label: 'Talents', // l10n: stat_talents
                  value: '${recruiter.recommendedTalents}',
                  accentColor: AppColors.primaryLight,
                  trailingIcon: Icons.people,
                ),
                StatCard(
                  label: 'Candidatures', // l10n: stat_candidatures
                  value: '${recruiter.activeCandidatures}',
                  accentColor: AppColors.accentGold,
                  trailingIcon: Icons.folder_outlined,
                ),
                StatCard(
                  label: 'Interviews', // l10n: stat_interviews
                  value: '${recruiter.scheduledInterviews}',
                  accentColor: AppColors.accentGreen,
                  trailingIcon: Icons.calendar_today,
                ),
                StatCard(
                  label: 'Listings', // l10n: stat_listings
                  value: '${recruiter.publishedListings}',
                  accentColor: AppColors.accentBlue,
                  trailingIcon: Icons.work_outline,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ── Top Candidates horizontal scroll ────────────────────────
          SectionHeader(
            title: 'Top Candidates', // l10n: section_top_candidates
            actionText: 'See All', // l10n: see_all
            onAction: () => setState(() => _currentNavIndex = 1),
          ),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: topTalents.length,
              itemBuilder: (context, index) {
                final talent = topTalents[index];
                return Padding(
                  padding: EdgeInsets.only(
                    right: index < topTalents.length - 1 ? AppSpacing.sm : 0,
                  ),
                  child: _TalentMiniCard(
                    talent: talent,
                    onTap: () => context.push(
                      RecruiterRoutes.talentProfile.replaceAll(
                        ':id',
                        talent.id,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ── Active Listings ─────────────────────────────────────────
          SectionHeader(
            title: 'Your Active Listings', // l10n: section_active_listings
            actionText: 'See All', // l10n: see_all
            onAction: () => context.push(RecruiterRoutes.myListings),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              children: activeJobs.map((job) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Stack(
                    children: [
                      OpportunityCard(
                        job: job,
                        onTap: () => context.push(
                          RecruiterRoutes.listingDetail.replaceAll(
                            ':id',
                            job.id,
                          ),
                        ),
                      ),
                      Positioned(
                        top: AppSpacing.sm,
                        right: AppSpacing.sm,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accentGreen,
                            borderRadius: AppSpacing.borderRadiusBadge,
                          ),
                          child: Text(
                            '${job.applicantCount}', // l10n: applicant_count
                            style: AppTypography.labelSmall.copyWith(
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ── Quick Actions ───────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.add_circle_outline,
                    label: 'Post a Job', // l10n: quick_post_job
                    onTap: () => context.push(RecruiterRoutes.postJobStep1),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.search,
                    label: 'Find Talent', // l10n: quick_find_talent
                    onTap: () => setState(() => _currentNavIndex = 1),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _TalentMiniCard extends StatelessWidget {
  final TalentProfile talent;
  final VoidCallback onTap;

  const _TalentMiniCard({required this.talent, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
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
          mainAxisSize: MainAxisSize.min,
          children: [
            UserAvatar(
              name: talent.name,
              photoUrl: talent.photoUrl,
              radius: 24,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              talent.name,
              style: AppTypography.titleSmall.copyWith(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              talent.title,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            VerifiedBadge(type: talent.badge),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: 2,
              children: talent.skills.take(2).map((s) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: s.color.withValues(alpha: 0.15),
                    borderRadius: AppSpacing.borderRadiusBadge,
                  ),
                  child: Text(
                    s.name,
                    style: AppTypography.labelSmall.copyWith(
                      color: s.color,
                      fontSize: 9,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
          children: [
            Icon(icon, color: AppColors.primaryLight, size: 32),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
