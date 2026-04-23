/// BigUp V3 Talent App — Dashboard / Home Screen (T01)
/// Primary screen matching the client's talent design reference.
/// Displays: gradient header with user profile, skill cards with
/// proficiency levels, community avatars, and recommended opportunities.
///
/// Mock data source: MockData.currentTalent, MockData.jobs
/// TODO(backend): Replace MockData references with Provider-based
/// repository calls to GET /api/v3/dashboard/talent
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';
import '../../../features/jobs/screens/job_search_screen.dart';
import '../../../features/jobs/screens/my_applications_screen.dart';
import '../../../features/messages/screens/messages_list_screen.dart';
import '../../../features/settings/screens/settings_screen.dart';

class TalentHomeScreen extends StatefulWidget {
  const TalentHomeScreen({super.key});

  @override
  State<TalentHomeScreen> createState() => _TalentHomeScreenState();
}

class _TalentHomeScreenState extends State<TalentHomeScreen> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: _buildBody(),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentNavIndex,
        items: AppBottomNavBar.talentItems,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildBody() {
    // Show different content based on bottom nav tab
    switch (_currentNavIndex) {
      case 0:
        return _buildDashboard();
      case 1:
        return const JobSearchScreen(embedded: true); // l10n: nav_search — T11
      case 2:
        return const MyApplicationsScreen(embedded: true); // l10n: nav_missions — T15
      case 3:
        return _buildMessages();
      case 4:
        return _buildAccount();
      default:
        return _buildDashboard();
    }
  }

  Widget _buildDashboard() {
    final talent = MockData.currentTalent;
    final recommendedJobs = MockData.jobs.take(4).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Gradient Header with Profile ──────────────────────────
          _buildHeader(talent),

          const SizedBox(height: AppSpacing.lg),

          // ── Skills Section ────────────────────────────────────────
          SectionHeader(
            title: 'My Skills', // l10n: dashboard_my_skills
            actionText: 'See All', // l10n: see_all
            onAction: () => context.push(TalentRoutes.profile),
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildSkillCards(talent.skills),

          const SizedBox(height: AppSpacing.lg),

          // ── Community Section ─────────────────────────────────────
          SectionHeader(
            title: 'Community', // l10n: dashboard_community
            actionText: 'Join us', // l10n: join_us
            onAction: () => context.push(TalentRoutes.community),
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildCommunityAvatars(),

          const SizedBox(height: AppSpacing.lg),

          // ── Recommended Opportunities ─────────────────────────────
          SectionHeader(
            title: 'Recommended Opportunities', // l10n: dashboard_opportunities
            actionText: 'See All', // l10n: see_all
            onAction: () => context.push(TalentRoutes.jobSearch),
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildOpportunityList(recommendedJobs),

          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }

  /// Gradient header matching the client design reference.
  Widget _buildHeader(TalentProfile talent) {
    return GradientHeader(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo row with notification bell
          HeaderLogoRow(
            onNotificationTap: () => context.push(TalentRoutes.notifications),
          ),
          const SizedBox(height: AppSpacing.lg),

          // User profile row
          Row(
            children: [
              UserAvatar(
                name: talent.name,
                photoUrl: talent.photoUrl,
                radius: AppSpacing.avatarRadiusLarge,
                showVerifiedBadge: talent.isVerified,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      talent.name,
                      style: AppTypography.titleLarge.copyWith(
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      talent.title,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textOnDark70,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              VerifiedBadge(type: talent.badge),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Greeting text
          Text(
            // l10n: dashboard_greeting
            'Hello, ${talent.name.split(' ').first}! \u{1F44B} Ready for new missions?',
            style: AppTypography.bodyLarge.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// Horizontal scrolling skill cards matching design reference.
  Widget _buildSkillCards(List<Skill> skills) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: skills.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(
              right: index < skills.length - 1 ? AppSpacing.sm : 0,
            ),
            child: SkillCard(
              skill: skills[index],
              onTap: () {
                // TODO: Navigate to skill detail
                // context.push('/skills/${skills[index].id}');
              },
            ),
          );
        },
      ),
    );
  }

  /// Community member avatar row with "Join" prompt.
  Widget _buildCommunityAvatars() {
    final members = MockData.talentProfiles.take(5).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: GestureDetector(
        onTap: () => context.push(TalentRoutes.community),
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
          child: Row(
            children: [
              // Stacked avatars
              SizedBox(
                width: 100,
                height: 36,
                child: Stack(
                  children: List.generate(
                    members.length.clamp(0, 4),
                    (i) => Positioned(
                      left: i * 22.0,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: [
                          AppColors.skillYellow,
                          AppColors.skillGreen,
                          AppColors.skillBlue,
                          AppColors.skillOrange,
                        ][i % 4].withValues(alpha: 0.3),
                        child: Text(
                          members[i].name.substring(0, 1),
                          style: AppTypography.labelSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Join ${members.length}+ members', // l10n: community_join_prompt
                  style: AppTypography.bodySmall.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Vertical list of recommended job opportunities.
  Widget _buildOpportunityList(List<Job> jobs) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: jobs.map((job) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: OpportunityCard(
              job: job,
              onTap: () => context.push('/jobs/${job.id}'),
            ),
          );
        }).toList(),
      ),
    );
  }

  /// Messages tab — shows real MessagesListScreen inline (no nested Scaffold).
  Widget _buildMessages() {
    return const MessagesListScreen(embedded: true);
  }

  /// Account tab — shows real SettingsScreen inline (no nested Scaffold).
  Widget _buildAccount() {
    return const SettingsScreen(embedded: true);
  }

  /// Placeholder content for non-dashboard tabs.
  Widget _buildPlaceholder(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: AppColors.primaryLight.withValues(alpha: 0.3)),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: AppTypography.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Text('Coming soon', style: AppTypography.bodyMedium), // l10n: coming_soon
        ],
      ),
    );
  }

  void _onNavTap(int index) {
    setState(() => _currentNavIndex = index);
  }
}
