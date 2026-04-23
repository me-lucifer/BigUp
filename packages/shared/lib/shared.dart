/// BigUp V3 — Shared Package Barrel Export
/// Import this single file to access all shared code:
///   import 'package:shared/shared.dart';
library shared;

// ── Theme / Design System ───────────────────────────────────────────
export 'theme/app_colors.dart';
export 'theme/app_typography.dart';
export 'theme/app_spacing.dart';
export 'theme/app_gradients.dart';
export 'theme/app_theme.dart';

// ── Constants ───────────────────────────────────────────────────────
export 'constants/enums.dart';
export 'constants/routes.dart';
export 'constants/asset_paths.dart';

// ── Models ──────────────────────────────────────────────────────────
export 'models/skill.dart';
export 'models/talent_profile.dart';
export 'models/recruiter_profile.dart';
export 'models/job.dart';
export 'models/test_model.dart';
export 'models/message.dart';
export 'models/notification_item.dart';
export 'models/transaction.dart';

// ── Repository Interfaces ───────────────────────────────────────────
export 'repositories/profile_repository.dart';
export 'repositories/job_repository.dart';
export 'repositories/test_repository.dart';
export 'repositories/message_repository.dart';

// ── Mock Data & Implementations ─────────────────────────────────────
export 'mock/mock_data.dart';
export 'mock/mock_repositories.dart';

// ── Shared Widgets ──────────────────────────────────────────────────
export 'widgets/gradient_header.dart';
export 'widgets/bottom_nav_bar.dart';
export 'widgets/skill_card.dart';
export 'widgets/opportunity_card.dart';
export 'widgets/section_header.dart';
export 'widgets/user_avatar.dart';
export 'widgets/verified_badge.dart';
export 'widgets/primary_button.dart';
export 'widgets/secondary_button.dart';
export 'widgets/stat_card.dart';
export 'widgets/search_bar_custom.dart';
export 'widgets/empty_state.dart';
export 'widgets/loading_skeleton.dart';
