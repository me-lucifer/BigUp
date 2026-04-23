/// BigUp V3 Recruiter App — Onboarding Screen (S02-S04)
/// 3-step onboarding carousel introducing the BigUp platform to recruiters.
/// Shown on first launch between splash and login.
/// Uses PageView with dot indicator and Next/Get Started flow.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _pages = [
    _OnboardingPageData(
      icon: Icons.verified_user,
      color: AppColors.primaryLight,
      title: 'Find Verified Talent', // l10n: onboarding_title_1
      subtitle: 'Browse pre-screened profiles with certified skills you can trust before the first interview.', // l10n: onboarding_subtitle_1
    ),
    _OnboardingPageData(
      icon: Icons.post_add,
      color: AppColors.accentGreen,
      title: 'Post Jobs Easily', // l10n: onboarding_title_2
      subtitle: 'Create detailed job listings in minutes and reach thousands of qualified candidates instantly.', // l10n: onboarding_subtitle_2
    ),
    _OnboardingPageData(
      icon: Icons.people_alt,
      color: AppColors.accentGold,
      title: 'Manage Your Pipeline', // l10n: onboarding_title_3
      subtitle: 'Track applicants, schedule interviews, and make hiring decisions — all in one place.', // l10n: onboarding_subtitle_3
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      context.go(SharedRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      body: SafeArea(
        child: Column(
          children: [
            // Swipeable onboarding pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) => _OnboardingPage(data: _pages[index]),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // Dot indicator
            _DotIndicator(currentPage: _currentPage, totalPages: _pages.length),

            const SizedBox(height: AppSpacing.xl),

            // Action buttons
            Padding(
              padding: AppSpacing.screenPadding,
              child: PrimaryButton(
                label: _currentPage == _pages.length - 1
                    ? 'Get Started' // l10n: btn_get_started
                    : 'Next', // l10n: btn_next
                onTap: _onNext,
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // Skip button — hidden on last page
            if (_currentPage < _pages.length - 1)
              TextButton(
                onPressed: () => context.go(SharedRoutes.login),
                child: Text(
                  'Skip', // l10n: btn_skip
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),

            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

/// Data model for a single onboarding page.
class _OnboardingPageData {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _OnboardingPageData({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });
}

/// Single onboarding page with icon, title, and subtitle.
class _OnboardingPage extends StatelessWidget {
  final _OnboardingPageData data;

  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: data.color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(data.icon, color: data.color, size: 60),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            data.title,
            style: AppTypography.displayLarge,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            data.subtitle,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// Animated dot indicator for the PageView.
class _DotIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const _DotIndicator({required this.currentPage, required this.totalPages});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (i) {
        final bool isActive = i == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: isActive ? 24 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryLight : AppColors.divider,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
