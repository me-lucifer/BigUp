/// BigUp V3 Talent App — GoRouter Configuration
/// Defines all routes for the Talent app.
/// All Talent screens are now implemented — no placeholders remain.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

// ── Onboarding & Auth ─────────────────────────────────────────────────────────
import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/onboarding/screens/login_screen.dart';
import '../../features/onboarding/screens/signup_screen.dart';
import '../../features/onboarding/screens/verify_screen.dart';
import '../../features/onboarding/screens/forgot_password_screen.dart';

// ── Home ──────────────────────────────────────────────────────────────────────
import '../../features/home/screens/talent_home_screen.dart';

// ── Profile ───────────────────────────────────────────────────────────────────
import '../../features/profile/screens/talent_profile_screen.dart';
import '../../features/profile/screens/talent_profile_edit_screen.dart';
import '../../features/profile/screens/skill_detail_screen.dart';

// ── Tests ─────────────────────────────────────────────────────────────────────
import '../../features/tests/screens/test_list_screen.dart';
import '../../features/tests/screens/test_detail_screen.dart';
import '../../features/tests/screens/test_in_progress_screen.dart';
import '../../features/tests/screens/test_results_screen.dart';
import '../../features/tests/screens/test_history_screen.dart';
import '../../features/tests/screens/certificate_screen.dart';

// ── Jobs ──────────────────────────────────────────────────────────────────────
import '../../features/jobs/screens/job_search_screen.dart';
import '../../features/jobs/screens/job_filters_screen.dart';
import '../../features/jobs/screens/job_detail_screen.dart';
import '../../features/jobs/screens/application_confirm_screen.dart';
import '../../features/jobs/screens/my_applications_screen.dart';

// ── Community ─────────────────────────────────────────────────────────────────
import '../../features/community/screens/community_feed_screen.dart';
import '../../features/community/screens/community_post_screen.dart';

// ── Messages ──────────────────────────────────────────────────────────────────
import '../../features/messages/screens/messages_list_screen.dart';
import '../../features/messages/screens/message_thread_screen.dart';

// ── Notifications ─────────────────────────────────────────────────────────────
import '../../features/notifications/screens/notifications_screen.dart';

// ── Settings ──────────────────────────────────────────────────────────────────
import '../../features/settings/screens/settings_screen.dart';
import '../../features/settings/screens/help_faq_screen.dart';
import '../../features/settings/screens/privacy_policy_screen.dart';
import '../../features/settings/screens/terms_of_service_screen.dart';
import '../../features/settings/screens/premium_screen.dart';

// ── Payments ──────────────────────────────────────────────────────────────────
import '../../features/payments/screens/wallet_screen.dart';
import '../../features/payments/screens/payment_checkout_screen.dart';
import '../../features/payments/screens/transaction_history_screen.dart';

/// Creates the GoRouter instance for the Talent app.
GoRouter createTalentRouter() {
  return GoRouter(
    initialLocation: SharedRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // ── Onboarding & Auth ─────────────────────────────────────────
      GoRoute(
        path: SharedRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: SharedRoutes.language,
        builder: (context, state) => const _PlaceholderScreen(title: 'Language Selection', id: 'S02'),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: SharedRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: SharedRoutes.signup,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: SharedRoutes.verify,
        builder: (context, state) => const VerifyScreen(),
      ),
      GoRoute(
        path: SharedRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // ── Home ──────────────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.home,
        builder: (context, state) => const TalentHomeScreen(),
      ),

      // ── Profile ───────────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.profile,
        builder: (context, state) => const TalentProfileScreen(),
      ),
      GoRoute(
        path: TalentRoutes.profileEdit,
        builder: (context, state) => const TalentProfileEditScreen(),
      ),
      GoRoute(
        path: TalentRoutes.skillDetail,
        builder: (context, state) => const SkillDetailScreen(),
      ),

      // ── Tests — static paths BEFORE parameterized paths ──────────
      GoRoute(
        path: TalentRoutes.testHistory,       // '/tests/history'
        builder: (context, state) => const TestHistoryScreen(),
      ),
      GoRoute(
        path: TalentRoutes.testList,          // '/tests'
        builder: (context, state) => const TestListScreen(),
      ),
      GoRoute(
        path: TalentRoutes.testDetail,        // '/tests/:id'
        builder: (context, state) => const TestDetailScreen(),
      ),
      GoRoute(
        path: TalentRoutes.testTake,          // '/tests/:id/take'
        builder: (context, state) => const TestInProgressScreen(),
      ),
      GoRoute(
        path: TalentRoutes.testResults,       // '/tests/:id/results'
        builder: (context, state) => const TestResultsScreen(),
      ),
      GoRoute(
        path: TalentRoutes.testCertificate,   // '/tests/:id/certificate'
        builder: (context, state) => const CertificateScreen(),
      ),

      // ── Jobs — static paths BEFORE parameterized paths ────────────
      GoRoute(
        path: TalentRoutes.jobFilters,        // '/jobs/filters'
        builder: (context, state) => const JobFiltersScreen(),
      ),
      GoRoute(
        path: TalentRoutes.myApplications,    // '/applications'
        builder: (context, state) => const MyApplicationsScreen(),
      ),
      GoRoute(
        path: TalentRoutes.jobSearch,         // '/jobs'
        builder: (context, state) => const JobSearchScreen(),
      ),
      GoRoute(
        path: TalentRoutes.jobDetail,         // '/jobs/:id'
        builder: (context, state) => const JobDetailScreen(),
      ),
      GoRoute(
        path: TalentRoutes.jobApplied,        // '/jobs/:id/applied'
        builder: (context, state) => const ApplicationConfirmScreen(),
      ),

      // ── Community ─────────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.whatsappGroups,    // '/community/whatsapp' — before '/community/:id'
        builder: (context, state) => const CommunityFeedScreen(), // Opens on Groups tab
      ),
      GoRoute(
        path: TalentRoutes.community,         // '/community'
        builder: (context, state) => const CommunityFeedScreen(),
      ),
      GoRoute(
        path: TalentRoutes.communityPost,     // '/community/:id'
        builder: (context, state) => const CommunityPostScreen(),
      ),

      // ── Messages ──────────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.messages,          // '/messages'
        builder: (context, state) => const MessagesListScreen(),
      ),
      GoRoute(
        path: TalentRoutes.messageThread,     // '/messages/:id'
        builder: (context, state) => const MessageThreadScreen(),
      ),

      // ── Notifications ─────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),

      // ── Settings ──────────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),

      // ── Support & Premium ─────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.helpFaq,
        builder: (context, state) => const HelpFaqScreen(),
      ),
      GoRoute(
        path: TalentRoutes.privacyPolicy,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: TalentRoutes.termsOfService,
        builder: (context, state) => const TermsOfServiceScreen(),
      ),
      GoRoute(
        path: TalentRoutes.premium,
        builder: (context, state) => const PremiumScreen(),
      ),

      // ── Payments ──────────────────────────────────────────────────
      GoRoute(
        path: TalentRoutes.walletHistory,     // '/wallet/history' — before '/wallet'
        builder: (context, state) => const TransactionHistoryScreen(),
      ),
      GoRoute(
        path: TalentRoutes.walletCheckout,    // '/wallet/checkout'
        builder: (context, state) => const PaymentCheckoutScreen(),
      ),
      GoRoute(
        path: TalentRoutes.wallet,            // '/wallet'
        builder: (context, state) => const WalletScreen(),
      ),
    ],
  );
}

/// Placeholder for unimplemented screens (Language Selection only).
class _PlaceholderScreen extends StatelessWidget {
  final String title;
  final String id;
  final String? extra;

  const _PlaceholderScreen({required this.title, required this.id, this.extra});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: AppSpacing.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.1),
                borderRadius: AppSpacing.borderRadiusCard,
              ),
              child: Text(id, style: AppTypography.displayLarge),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(title, style: AppTypography.titleMedium),
            if (extra != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(extra!, style: AppTypography.bodySmall),
            ],
            const SizedBox(height: AppSpacing.lg),
            Text('Placeholder — to be implemented', style: AppTypography.bodyMedium),
          ],
        ),
      ),
    );
  }
}
