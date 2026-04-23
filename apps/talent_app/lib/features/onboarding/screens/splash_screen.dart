/// BigUp V3 Talent App — Splash Screen (S01)
/// Brand intro screen shown on launch.
/// Displays the Big-Up logo with gradient background for 2 seconds,
/// then navigates to the home dashboard.
/// TODO(backend): Check first-launch flag to route to onboarding vs. home.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate after 2 seconds — goes to onboarding for demo flow.
    // TODO(backend): Check SharedPreferences for first-launch flag,
    // and auth token to decide: onboarding vs. login vs. home.
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) context.go('/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppGradients.headerGradient,
        ),
        child: Stack(
          children: [
            // Decorative blobs — top right, matching GradientHeader style
            Positioned(
              top: -20,
              right: -10,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: AppColors.blobOrange.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 50,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.blobRed.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: -10,
              right: 100,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.blobYellow.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Centered logo and tagline
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Big-Up X logo placeholder
                  Image.asset(
                    'assets/icons/app_icon.png',
                    package: 'shared',
                    width: 80,
                    height: 80,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Big-Up',
                    style: AppTypography.displayLarge.copyWith(
                      color: AppColors.textOnDark,
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Your Skills, Your Future', // l10n: splash_tagline
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textOnDark70,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
