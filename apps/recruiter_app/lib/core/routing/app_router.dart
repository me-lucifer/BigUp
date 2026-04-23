/// BigUp V3 Recruiter App — GoRouter Configuration
/// Defines all routes for the Recruiter app.
/// All screens are fully implemented — splash → onboarding → auth → dashboard.
library;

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
import '../../features/home/screens/recruiter_home_screen.dart';

// ── Talent Search ─────────────────────────────────────────────────────────────
import '../../features/talent_search/screens/talent_search_screen.dart';
import '../../features/talent_search/screens/talent_profile_screen.dart';

// ── Favorites ─────────────────────────────────────────────────────────────────
import '../../features/favorites/screens/favorites_screen.dart';

// ── Job Posting ───────────────────────────────────────────────────────────────
import '../../features/jobs/screens/post_job_step1_screen.dart';
import '../../features/jobs/screens/post_job_step2_screen.dart';
import '../../features/jobs/screens/post_job_review_screen.dart';
import '../../features/jobs/screens/post_job_success_screen.dart';

// ── Job Management ────────────────────────────────────────────────────────────
import '../../features/jobs/screens/my_listings_screen.dart';
import '../../features/jobs/screens/listing_detail_screen.dart';

// ── Candidates & Interviews ───────────────────────────────────────────────────
import '../../features/candidates/screens/candidate_list_screen.dart';
import '../../features/candidates/screens/candidate_detail_screen.dart';
import '../../features/candidates/screens/schedule_interview_screen.dart';

// ── Messages ──────────────────────────────────────────────────────────────────
import '../../features/messages/screens/recruiter_messages_list_screen.dart';
import '../../features/messages/screens/recruiter_message_thread_screen.dart';

// ── Analytics ─────────────────────────────────────────────────────────────────
import '../../features/analytics/screens/analytics_screen.dart';

// ── Notifications ─────────────────────────────────────────────────────────────
import '../../features/notifications/screens/recruiter_notifications_screen.dart';

// ── Settings ──────────────────────────────────────────────────────────────────
import '../../features/settings/screens/recruiter_settings_screen.dart';
import '../../features/settings/screens/company_profile_screen.dart';
import '../../features/settings/screens/subscription_screen.dart';
import '../../features/settings/screens/help_faq_screen.dart';
import '../../features/settings/screens/privacy_policy_screen.dart';
import '../../features/settings/screens/terms_of_service_screen.dart';

/// Creates the GoRouter instance for the Recruiter app.
GoRouter createRecruiterRouter() {
  return GoRouter(
    initialLocation: SharedRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // ── Onboarding & Auth ───────────────────────────────────────
      GoRoute(
        path: SharedRoutes.splash,
        builder: (context, state) => const SplashScreen(),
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

      // ── Home (bottom nav shell) ─────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.home,
        builder: (context, state) => const RecruiterHomeScreen(),
      ),

      // ── Talent Search ───────────────────────────────────────────
      // Static before parameterized
      GoRoute(
        path: RecruiterRoutes.searchResults, // '/search/results'
        builder: (context, state) => const TalentSearchScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.search,        // '/search'
        builder: (context, state) => const TalentSearchScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.talentProfile, // '/search/talent/:id'
        builder: (context, state) => const TalentProfileScreen(),
      ),

      // ── Job Posting — static paths BEFORE parameterized ──────────
      GoRoute(
        path: RecruiterRoutes.postJobStep1,  // '/jobs/new/1'
        builder: (context, state) => const PostJobStep1Screen(),
      ),
      GoRoute(
        path: RecruiterRoutes.postJobStep2,  // '/jobs/new/2'
        builder: (context, state) => const PostJobStep2Screen(),
      ),
      GoRoute(
        path: RecruiterRoutes.postJobReview, // '/jobs/new/review'
        builder: (context, state) => const PostJobReviewScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.postJobSuccess, // '/jobs/new/success'
        builder: (context, state) => const PostJobSuccessScreen(),
      ),

      // ── Job Management — static paths BEFORE parameterized ────────
      GoRoute(
        path: RecruiterRoutes.myListings,    // '/jobs'
        builder: (context, state) => const MyListingsScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.listingDetail, // '/jobs/:id'
        builder: (context, state) => const ListingDetailScreen(),
      ),

      // ── Candidates — static path before nested parameterized ──────
      // '/jobs/:id/candidates' must come BEFORE '/jobs/:id/candidates/:cid'
      GoRoute(
        path: RecruiterRoutes.candidateList, // '/jobs/:id/candidates'
        builder: (context, state) => const CandidateListScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.candidateDetail, // '/jobs/:id/candidates/:cid'
        builder: (context, state) => const CandidateDetailScreen(),
      ),

      // ── Interviews ───────────────────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.scheduleInterview, // '/interviews/schedule'
        builder: (context, state) => const ScheduleInterviewScreen(),
      ),

      // ── Messages ────────────────────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.messages,      // '/messages'
        builder: (context, state) => const RecruiterMessagesListScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.messageThread, // '/messages/:id'
        builder: (context, state) => const RecruiterMessageThreadScreen(),
      ),

      // ── Favorites ───────────────────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.favorites,
        builder: (context, state) => const FavoritesScreen(),
      ),

      // ── Analytics ───────────────────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.analytics,
        builder: (context, state) => const AnalyticsScreen(),
      ),

      // ── Notifications ───────────────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.notifications,
        builder: (context, state) => const RecruiterNotificationsScreen(),
      ),

      // ── Settings — static paths BEFORE parameterized ─────────────
      GoRoute(
        path: RecruiterRoutes.companyProfile, // '/settings/company'
        builder: (context, state) => const CompanyProfileScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.subscription,   // '/settings/subscription'
        builder: (context, state) => const SubscriptionScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.settings,       // '/settings'
        builder: (context, state) => const RecruiterSettingsScreen(),
      ),

      // ── Support ─────────────────────────────────────────────────
      GoRoute(
        path: RecruiterRoutes.helpFaq,
        builder: (context, state) => const HelpFaqScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.privacyPolicy,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: RecruiterRoutes.termsOfService,
        builder: (context, state) => const TermsOfServiceScreen(),
      ),
    ],
  );
}
// All screens are fully implemented — no placeholder needed.
