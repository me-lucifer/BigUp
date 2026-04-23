/// BigUp V3 — Route Path Constants
/// All route paths are defined here to avoid hardcoded strings.
/// Both apps import these. App-specific routes are in separate classes.
library;

/// Routes shared between Talent and Recruiter apps.
class SharedRoutes {
  SharedRoutes._();

  static const splash = '/';
  static const language = '/language';
  static const onboarding1 = '/onboarding/1';
  static const onboarding2 = '/onboarding/2';
  static const onboarding3 = '/onboarding/3';
  static const login = '/login';
  static const signup = '/signup';
  static const verify = '/verify';
  static const forgotPassword = '/forgot-password';
}

/// Routes specific to the Talent app.
class TalentRoutes {
  TalentRoutes._();

  // ── Main tabs ─────────────────────────────────────────────────────
  static const home = '/home';
  static const search = '/search';
  static const missions = '/missions';
  static const messages = '/messages';
  static const account = '/account';

  // ── Profile ───────────────────────────────────────────────────────
  static const profile = '/profile';
  static const profileEdit = '/profile/edit';
  static const skillDetail = '/skills/:id';

  // ── Tests ─────────────────────────────────────────────────────────
  static const testList = '/tests';
  static const testDetail = '/tests/:id';
  static const testTake = '/tests/:id/take';
  static const testResults = '/tests/:id/results';
  static const testHistory = '/tests/history';
  static const testCertificate = '/tests/:id/certificate';

  // ── Jobs ──────────────────────────────────────────────────────────
  static const jobSearch = '/jobs';
  static const jobFilters = '/jobs/filters';
  static const jobDetail = '/jobs/:id';
  static const jobApplied = '/jobs/:id/applied';
  static const myApplications = '/applications';

  // ── Community ─────────────────────────────────────────────────────
  static const community = '/community';
  static const communityPost = '/community/:id';
  static const whatsappGroups = '/community/whatsapp';

  // ── Messages ──────────────────────────────────────────────────────
  static const messageThread = '/messages/:id';

  // ── Notifications ─────────────────────────────────────────────────
  static const notifications = '/notifications';

  // ── Settings ──────────────────────────────────────────────────────
  static const settings = '/settings';

  // ── Payments ──────────────────────────────────────────────────────
  static const wallet = '/wallet';
  static const walletCheckout = '/wallet/checkout';
  static const walletHistory = '/wallet/history';

  // ── Support ──────────────────────────────────────────────────────
  static const helpFaq = '/help';
  static const privacyPolicy = '/privacy';
  static const termsOfService = '/terms';

  // ── Premium ──────────────────────────────────────────────────────
  static const premium = '/premium';
}

/// Routes specific to the Recruiter app.
class RecruiterRoutes {
  RecruiterRoutes._();

  // ── Main tabs ─────────────────────────────────────────────────────
  static const home = '/home';
  static const search = '/search';
  static const messages = '/messages';
  static const favorites = '/favorites';
  static const account = '/account';

  // ── Talent Search ─────────────────────────────────────────────────
  static const searchResults = '/search/results';
  static const talentProfile = '/search/talent/:id';

  // ── Job Posting ───────────────────────────────────────────────────
  static const postJobStep1 = '/jobs/new/1';
  static const postJobStep2 = '/jobs/new/2';
  static const postJobReview = '/jobs/new/review';
  static const postJobSuccess = '/jobs/new/success';

  // ── Job Management ────────────────────────────────────────────────
  static const myListings = '/jobs';
  static const listingDetail = '/jobs/:id';
  static const candidateList = '/jobs/:id/candidates';
  static const candidateDetail = '/jobs/:id/candidates/:cid';

  // ── Interviews ────────────────────────────────────────────────────
  static const scheduleInterview = '/interviews/schedule';

  // ── Messages ──────────────────────────────────────────────────────
  static const messageThread = '/messages/:id';

  // ── Analytics ─────────────────────────────────────────────────────
  static const analytics = '/analytics';

  // ── Notifications ─────────────────────────────────────────────────
  static const notifications = '/notifications';

  // ── Settings ──────────────────────────────────────────────────────
  static const settings = '/settings';
  static const companyProfile = '/settings/company';
  static const subscription = '/settings/subscription';

  // ── Support ───────────────────────────────────────────────────────
  static const helpFaq = '/help';
  static const privacyPolicy = '/privacy';
  static const termsOfService = '/terms';
}
