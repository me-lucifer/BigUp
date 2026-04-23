/// BigUp V3 — Centralized Mock Data
/// All mock data lives here. Realistic values, West African context.
/// Every collection has 8-12 items, including edge cases.
/// TODO(backend): This entire file is replaced when real APIs are connected.
library;

import '../models/talent_profile.dart';
import '../models/recruiter_profile.dart';
import '../models/skill.dart';
import '../models/job.dart';
import '../models/test_model.dart';
import '../models/message.dart';
import '../models/notification_item.dart';
import '../models/transaction.dart';
import '../constants/enums.dart';
import '../theme/app_colors.dart';

class MockData {
  MockData._();

  // ── Simulated network delay ─────────────────────────────────────
  /// Apply this delay in all mock repository methods to simulate API latency.
  static const networkDelay = Duration(milliseconds: 300);

  // ════════════════════════════════════════════════════════════════════
  // SKILLS
  // ════════════════════════════════════════════════════════════════════

  static const skills = [
    Skill(
      id: 'skill_001',
      name: 'Design Graphique',
      percentage: 0.95,
      level: ProficiencyLevel.maitrise,
      color: AppColors.skillYellow,
    ),
    Skill(
      id: 'skill_002',
      name: 'UI/UX Design',
      percentage: 0.60,
      level: ProficiencyLevel.confirme,
      color: AppColors.skillGreen,
    ),
    Skill(
      id: 'skill_003',
      name: 'Certified Expert',
      percentage: 0.60,
      level: ProficiencyLevel.expert,
      color: AppColors.skillBlue,
    ),
    Skill(
      id: 'skill_004',
      name: 'Montage Vidéo',
      percentage: 0.90,
      level: ProficiencyLevel.maitrise,
      color: AppColors.skillOrange,
    ),
    Skill(
      id: 'skill_005',
      name: 'Community Management',
      percentage: 0.40,
      level: ProficiencyLevel.debutant,
      color: AppColors.skillPurple,
    ),
    Skill(
      id: 'skill_006',
      name: 'Développement Web',
      percentage: 0.75,
      level: ProficiencyLevel.expert,
      color: AppColors.skillBlue,
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // TALENT PROFILES
  // ════════════════════════════════════════════════════════════════════

  static const currentTalent = TalentProfile(
    id: 'talent_001',
    name: 'Aya Koné',
    title: 'Graphiste UI/UX',
    location: 'Abidjan, Côte d\'Ivoire',
    badge: BadgeType.verified,
    skills: skills,
    profileCompletion: 0.85,
    testsCompleted: 12,
    applicationsCount: 5,
    bio: 'Passionate graphic designer with 4 years of experience in branding, '
        'UI/UX design, and video editing. Based in Abidjan, available for '
        'freelance and full-time opportunities.',
  );

  static final talentProfiles = [
    currentTalent,
    TalentProfile(
      id: 'talent_002',
      name: 'Moussa Diallo',
      title: 'Développeur Web Full-Stack',
      location: 'Dakar, Sénégal',
      badge: BadgeType.verified,
      skills: [skills[5], skills[1]],
      profileCompletion: 0.92,
      testsCompleted: 18,
      applicationsCount: 3,
    ),
    TalentProfile(
      id: 'talent_003',
      name: 'Fatoumata Bamba',
      title: 'Community Manager',
      location: 'Abidjan, Côte d\'Ivoire',
      badge: BadgeType.expert,
      skills: [skills[4], skills[0]],
      profileCompletion: 0.78,
      testsCompleted: 8,
      applicationsCount: 7,
    ),
    TalentProfile(
      id: 'talent_004',
      name: 'Kofi Mensah',
      title: 'Électricien Bâtiment',
      location: 'Accra, Ghana',
      badge: BadgeType.verified,
      profileCompletion: 0.65,
      testsCompleted: 5,
      applicationsCount: 2,
    ),
    TalentProfile(
      id: 'talent_005',
      name: 'Aminata Traoré',
      title: 'Monteur Vidéo Professionnel',
      location: 'Bamako, Mali',
      badge: BadgeType.none,
      skills: [skills[3]],
      profileCompletion: 0.45,
      testsCompleted: 2,
      applicationsCount: 1,
      // Edge case: short bio
      bio: 'Video editor.',
    ),
    TalentProfile(
      id: 'talent_006',
      name: 'Oumar Sow',
      title: 'Plombier Certifié',
      location: 'Dakar, Sénégal',
      badge: BadgeType.verified,
      profileCompletion: 0.70,
      testsCompleted: 6,
      applicationsCount: 4,
    ),
    TalentProfile(
      id: 'talent_007',
      name: 'Aïcha Diop',
      title: 'Graphiste Freelance - Spécialiste en Identité Visuelle et Communication Digitale',
      location: 'Dakar, Sénégal',
      badge: BadgeType.verified,
      skills: [skills[0], skills[1], skills[4]],
      profileCompletion: 0.88,
      testsCompleted: 15,
      applicationsCount: 9,
      // Edge case: maximum-length title for overflow testing
    ),
    TalentProfile(
      id: 'talent_008',
      name: 'Ibrahim Keita',
      title: 'Menuisier',
      location: 'Conakry, Guinée',
      badge: BadgeType.none,
      profileCompletion: 0.30,
      testsCompleted: 0,
      applicationsCount: 0,
      // Edge case: minimal profile, no skills, no tests
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // RECRUITER PROFILES
  // ════════════════════════════════════════════════════════════════════

  static const currentRecruiter = RecruiterProfile(
    id: 'recruiter_001',
    name: 'Jean-Marc Kouassi',
    companyName: 'Cabinet RH Connect',
    location: 'Abidjan, Côte d\'Ivoire',
    badge: BadgeType.premium,
    recommendedTalents: 228,
    activeCandidatures: 45,
    scheduledInterviews: 12,
    publishedListings: 8,
    companyDescription: 'Leading HR consulting firm specializing in talent '
        'acquisition across West Africa. 10+ years of experience connecting '
        'top talent with the right opportunities.',
  );

  // ════════════════════════════════════════════════════════════════════
  // JOBS
  // ════════════════════════════════════════════════════════════════════

  static final jobs = [
    Job(
      id: 'job_001',
      title: 'UI Designer',
      company: 'TechVibe Studios',
      location: 'Abidjan',
      country: 'Côte d\'Ivoire',
      countryFlag: '🇨🇮',
      category: 'Design',
      contractType: 'Freelance',
      description: 'Looking for a talented UI designer to redesign our mobile '
          'application. Experience with Figma and mobile-first design required.',
      requirements: ['3+ years UI design experience', 'Figma proficiency', 'Portfolio required'],
      requiredSkills: ['UI/UX Design', 'Design Graphique'],
      salaryRange: '500,000 - 800,000 XOF/month',
      postedDate: DateTime(2026, 4, 10),
      applicantCount: 12,
    ),
    Job(
      id: 'job_002',
      title: 'Graphiste Freelance',
      company: 'Start-Up Tech',
      location: 'Abidjan',
      country: 'Côte d\'Ivoire',
      countryFlag: '🇨🇮',
      category: 'Design',
      contractType: 'Freelance',
      description: 'Startup seeking graphic designer for brand identity project.',
      requirements: ['Branding experience', 'Adobe Creative Suite'],
      requiredSkills: ['Design Graphique'],
      postedDate: DateTime(2026, 4, 8),
      applicantCount: 7,
    ),
    Job(
      id: 'job_003',
      title: 'Graphiste Freelance',
      company: 'Agence Digitale',
      location: 'Dakar',
      country: 'Sénégal',
      countryFlag: '🇸🇳',
      category: 'Design',
      contractType: 'Contract',
      description: 'Digital agency in Dakar looking for graphic designers '
          'for multiple client projects.',
      requirements: ['2+ years experience', 'Available immediately'],
      requiredSkills: ['Design Graphique', 'Montage Vidéo'],
      postedDate: DateTime(2026, 4, 5),
      applicantCount: 23,
    ),
    Job(
      id: 'job_004',
      title: 'Développeur Web Full-Stack',
      company: 'AfriTech Solutions',
      location: 'Abidjan',
      country: 'Côte d\'Ivoire',
      countryFlag: '🇨🇮',
      category: 'Tech',
      contractType: 'Full-time',
      description: 'Join our growing team building fintech solutions for West Africa.',
      requirements: ['Laravel/PHP', 'React or Vue.js', '3+ years experience'],
      requiredSkills: ['Développement Web'],
      salaryRange: '800,000 - 1,200,000 XOF/month',
      postedDate: DateTime(2026, 4, 11),
      applicantCount: 18,
    ),
    Job(
      id: 'job_005',
      title: 'Électricien Bâtiment',
      company: 'BuildRight Construction',
      location: 'Accra',
      country: 'Ghana',
      countryFlag: '🇬🇭',
      category: 'Construction',
      contractType: 'Contract',
      description: 'Experienced electrician needed for commercial building project.',
      requirements: ['Certification required', '5+ years experience'],
      requiredSkills: [],
      postedDate: DateTime(2026, 4, 3),
      applicantCount: 5,
    ),
    Job(
      id: 'job_006',
      title: 'Community Manager',
      company: 'MediaPlus Agency',
      location: 'Abidjan',
      country: 'Côte d\'Ivoire',
      countryFlag: '🇨🇮',
      category: 'Marketing',
      contractType: 'Full-time',
      description: 'Manage social media presence for multiple brands.',
      requirements: ['Social media expertise', 'Content creation skills'],
      requiredSkills: ['Community Management'],
      salaryRange: '400,000 - 600,000 XOF/month',
      postedDate: DateTime(2026, 4, 12),
      applicantCount: 31,
    ),
    Job(
      id: 'job_007',
      title: 'UI/UX Designer Senior',
      company: 'Cabinet RH Connect',
      location: 'Abidjan',
      country: 'Côte d\'Ivoire',
      countryFlag: '🇨🇮',
      category: 'Design',
      contractType: 'Full-time',
      status: ListingStatus.active,
      description: 'Senior UX designer for enterprise HR platform redesign.',
      requirements: ['5+ years UX', 'User research experience', 'Figma expert'],
      requiredSkills: ['UI/UX Design', 'Design Graphique'],
      salaryRange: '1,000,000 - 1,500,000 XOF/month',
      postedDate: DateTime(2026, 4, 6),
      applicantCount: 9,
    ),
    Job(
      id: 'job_008',
      title: 'Monteur Vidéo',
      company: 'CinéAfrique Production',
      location: 'Dakar',
      country: 'Sénégal',
      countryFlag: '🇸🇳',
      category: 'Media',
      contractType: 'Freelance',
      description: 'Video editor needed for documentary series on West African culture.',
      requirements: ['Premiere Pro / DaVinci', 'Documentary experience preferred'],
      requiredSkills: ['Montage Vidéo'],
      postedDate: DateTime(2026, 4, 9),
      applicantCount: 14,
    ),
    Job(
      id: 'job_009',
      title: 'Plombier Certifié — Projet Résidentiel de Grande Envergure à Abidjan',
      company: 'HabitatPlus',
      location: 'Abidjan',
      country: 'Côte d\'Ivoire',
      countryFlag: '🇨🇮',
      category: 'Construction',
      contractType: 'Contract',
      description: 'Large residential plumbing project. Certified plumber required.',
      requirements: ['Certification', 'Team management skills'],
      requiredSkills: [],
      postedDate: DateTime(2026, 4, 1),
      applicantCount: 3,
      // Edge case: very long title for overflow testing
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // JOB APPLICATIONS (Talent's submitted applications)
  // ════════════════════════════════════════════════════════════════════

  static final talentApplications = [
    JobApplication(
      id: 'app_001',
      jobId: 'job_001',
      talentId: 'talent_001',
      status: ApplicationStatus.entretien,
      appliedDate: DateTime(2026, 4, 10),
    ),
    JobApplication(
      id: 'app_002',
      jobId: 'job_002',
      talentId: 'talent_001',
      status: ApplicationStatus.vue,
      appliedDate: DateTime(2026, 4, 9),
    ),
    JobApplication(
      id: 'app_003',
      jobId: 'job_006',
      talentId: 'talent_001',
      status: ApplicationStatus.envoyee,
      appliedDate: DateTime(2026, 4, 12),
    ),
    JobApplication(
      id: 'app_004',
      jobId: 'job_003',
      talentId: 'talent_001',
      status: ApplicationStatus.rejetee,
      appliedDate: DateTime(2026, 4, 5),
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // TESTS
  // ════════════════════════════════════════════════════════════════════

  static const testCategories = [
    TestCategory(id: 'cat_001', name: 'Design Graphique', iconName: 'palette', testCount: 5),
    TestCategory(id: 'cat_002', name: 'Développement Web', iconName: 'code', testCount: 4),
    TestCategory(id: 'cat_003', name: 'Community Management', iconName: 'people', testCount: 3),
    TestCategory(id: 'cat_004', name: 'Montage Vidéo', iconName: 'videocam', testCount: 2),
    TestCategory(id: 'cat_005', name: 'Électricité', iconName: 'bolt', testCount: 3),
    TestCategory(id: 'cat_006', name: 'Plomberie', iconName: 'plumbing', testCount: 2),
  ];

  static const tests = [
    PsychometryTest(
      id: 'test_001',
      title: 'Design Graphique — Fundamentals',
      description: 'Test your knowledge of color theory, typography, and layout principles.',
      categoryId: 'cat_001',
      difficulty: 'Easy',
      questionCount: 15,
      durationMinutes: 20,
      isPremium: false,
    ),
    PsychometryTest(
      id: 'test_002',
      title: 'Design Graphique — Advanced',
      description: 'Advanced assessment covering branding, visual identity, and print design.',
      categoryId: 'cat_001',
      difficulty: 'Hard',
      questionCount: 25,
      durationMinutes: 40,
      isPremium: true,
    ),
    PsychometryTest(
      id: 'test_003',
      title: 'UI/UX Design — User Research',
      description: 'Evaluate your understanding of user research methods and usability principles.',
      categoryId: 'cat_001',
      difficulty: 'Medium',
      questionCount: 20,
      durationMinutes: 30,
      isPremium: false,
    ),
    PsychometryTest(
      id: 'test_004',
      title: 'Web Development — HTML/CSS',
      description: 'Test your web development fundamentals.',
      categoryId: 'cat_002',
      difficulty: 'Easy',
      questionCount: 20,
      durationMinutes: 25,
      isPremium: false,
    ),
    PsychometryTest(
      id: 'test_005',
      title: 'Web Development — Laravel & PHP',
      description: 'Advanced PHP and Laravel framework assessment.',
      categoryId: 'cat_002',
      difficulty: 'Hard',
      questionCount: 30,
      durationMinutes: 45,
      isPremium: true,
    ),
  ];

  /// Sample questions for the test-taking screen demo.
  static const sampleQuestions = [
    TestQuestion(
      id: 'q_001',
      questionText: 'Which color model is primarily used for digital screen display?',
      options: ['CMYK', 'RGB', 'Pantone', 'HSL'],
      correctOptionIndex: 1,
    ),
    TestQuestion(
      id: 'q_002',
      questionText: 'What is the recommended minimum font size for body text on mobile?',
      options: ['10px', '12px', '14px', '16px'],
      correctOptionIndex: 3,
    ),
    TestQuestion(
      id: 'q_003',
      questionText: 'Which principle describes the visual weight distribution in a layout?',
      options: ['Contrast', 'Balance', 'Proximity', 'Repetition'],
      correctOptionIndex: 1,
    ),
  ];

  static final testResults = [
    TestResult(
      id: 'result_001',
      testId: 'test_001',
      testTitle: 'Design Graphique — Fundamentals',
      score: 0.93,
      levelEarned: ProficiencyLevel.maitrise,
      completedDate: DateTime(2026, 4, 1),
      correctAnswers: 14,
      totalQuestions: 15,
    ),
    TestResult(
      id: 'result_002',
      testId: 'test_003',
      testTitle: 'UI/UX Design — User Research',
      score: 0.60,
      levelEarned: ProficiencyLevel.confirme,
      completedDate: DateTime(2026, 3, 20),
      correctAnswers: 12,
      totalQuestions: 20,
    ),
    TestResult(
      id: 'result_003',
      testId: 'test_004',
      testTitle: 'Web Development — HTML/CSS',
      score: 0.45,
      levelEarned: ProficiencyLevel.debutant,
      completedDate: DateTime(2026, 3, 15),
      correctAnswers: 9,
      totalQuestions: 20,
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // CONVERSATIONS & MESSAGES
  // ════════════════════════════════════════════════════════════════════

  static final conversations = [
    Conversation(
      id: 'conv_001',
      participantName: 'Jean-Marc Kouassi',
      lastMessage: 'We would like to schedule an interview with you this week.',
      lastMessageTime: DateTime(2026, 4, 13, 10, 30),
      isUnread: true,
      unreadCount: 2,
    ),
    Conversation(
      id: 'conv_002',
      participantName: 'AfriTech Solutions',
      lastMessage: 'Thank you for your application. We will review it shortly.',
      lastMessageTime: DateTime(2026, 4, 12, 16, 0),
      isUnread: false,
    ),
    Conversation(
      id: 'conv_003',
      participantName: 'MediaPlus Agency',
      lastMessage: 'Can you share your portfolio?',
      lastMessageTime: DateTime(2026, 4, 11, 9, 15),
      isUnread: true,
      unreadCount: 1,
    ),
    Conversation(
      id: 'conv_004',
      participantName: 'CinéAfrique Production',
      lastMessage: 'The project timeline has been updated.',
      lastMessageTime: DateTime(2026, 4, 8, 14, 45),
      isUnread: false,
    ),
  ];

  static final sampleMessages = [
    Message(
      id: 'msg_001',
      conversationId: 'conv_001',
      senderId: 'recruiter_001',
      text: 'Hello Aya, we reviewed your profile and we are impressed with your design skills.',
      sentAt: DateTime(2026, 4, 13, 10, 0),
      isMe: false,
    ),
    Message(
      id: 'msg_002',
      conversationId: 'conv_001',
      senderId: 'talent_001',
      text: 'Thank you! I am very interested in this opportunity.',
      sentAt: DateTime(2026, 4, 13, 10, 15),
      isMe: true,
    ),
    Message(
      id: 'msg_003',
      conversationId: 'conv_001',
      senderId: 'recruiter_001',
      text: 'We would like to schedule an interview with you this week.',
      sentAt: DateTime(2026, 4, 13, 10, 30),
      isMe: false,
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // NOTIFICATIONS
  // ════════════════════════════════════════════════════════════════════

  static final notifications = [
    NotificationItem(
      id: 'notif_001',
      type: NotificationType.jobMatch,
      title: 'New Job Match',
      body: 'A new UI Designer position in Abidjan matches your skills.',
      createdAt: DateTime(2026, 4, 13, 8, 0),
      targetRoute: '/jobs/job_001',
    ),
    NotificationItem(
      id: 'notif_002',
      type: NotificationType.testResult,
      title: 'Test Results Ready',
      body: 'Your Design Graphique fundamentals test results are available.',
      createdAt: DateTime(2026, 4, 12, 14, 30),
      isRead: true,
      targetRoute: '/tests/test_001/results',
    ),
    NotificationItem(
      id: 'notif_003',
      type: NotificationType.messageReceived,
      title: 'New Message',
      body: 'Jean-Marc Kouassi sent you a message.',
      createdAt: DateTime(2026, 4, 13, 10, 30),
      targetRoute: '/messages/conv_001',
    ),
    NotificationItem(
      id: 'notif_004',
      type: NotificationType.applicationUpdate,
      title: 'Application Update',
      body: 'Your application for UI Designer at TechVibe Studios has been moved to interview stage.',
      createdAt: DateTime(2026, 4, 11, 9, 0),
      isRead: true,
      targetRoute: '/applications',
    ),
    NotificationItem(
      id: 'notif_005',
      type: NotificationType.systemAlert,
      title: 'Complete Your Profile',
      body: 'Your profile is 85% complete. Add a bio to improve visibility.',
      createdAt: DateTime(2026, 4, 10, 12, 0),
      isRead: true,
      targetRoute: '/profile/edit',
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // TRANSACTIONS / WALLET
  // ════════════════════════════════════════════════════════════════════

  static final wallet = Wallet(
    balance: 15000,
    currency: 'XOF',
    recentTransactions: transactions,
  );

  static final transactions = [
    Transaction(
      id: 'txn_001',
      description: 'Premium Test — Design Graphique Advanced',
      amount: 2500,
      status: TransactionStatus.completed,
      date: DateTime(2026, 4, 10),
      paymentMethod: 'Orange Money',
    ),
    Transaction(
      id: 'txn_002',
      description: 'Premium Test — Laravel & PHP',
      amount: 3000,
      status: TransactionStatus.completed,
      date: DateTime(2026, 4, 5),
      paymentMethod: 'MTN Mobile Money',
    ),
    Transaction(
      id: 'txn_003',
      description: 'Profile Boost — 7 days',
      amount: 5000,
      status: TransactionStatus.pending,
      date: DateTime(2026, 4, 13),
      paymentMethod: 'Orange Money',
    ),
  ];

  // ════════════════════════════════════════════════════════════════════
  // COMMUNITY / WHATSAPP GROUPS
  // ════════════════════════════════════════════════════════════════════

  static const whatsappGroups = [
    {'name': 'BigUp Designers Community', 'members': 342, 'link': 'https://chat.whatsapp.com/example1'},
    {'name': 'BigUp Tech Talent', 'members': 518, 'link': 'https://chat.whatsapp.com/example2'},
    {'name': 'BigUp Artisans Abidjan', 'members': 156, 'link': 'https://chat.whatsapp.com/example3'},
    {'name': 'BigUp Career Tips', 'members': 891, 'link': 'https://chat.whatsapp.com/example4'},
  ];
}
