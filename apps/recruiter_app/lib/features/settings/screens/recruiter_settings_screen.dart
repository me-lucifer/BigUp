/// BigUp V3 Recruiter App — Settings Screen (R18)
/// Profile card, Company Profile, Subscription, preferences, support,
/// and logout. Supports embedded: true for bottom nav tab.
///
/// Mock data source: MockData.currentRecruiter
/// TODO(backend): Replace MockData with recruiterRepository.getCurrentRecruiter()
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class RecruiterSettingsScreen extends StatefulWidget {
  /// When true, renders without its own Scaffold (for embedding in bottom nav tabs).
  final bool embedded;

  const RecruiterSettingsScreen({super.key, this.embedded = false});

  @override
  State<RecruiterSettingsScreen> createState() => _RecruiterSettingsScreenState();
}

class _RecruiterSettingsScreenState extends State<RecruiterSettingsScreen> {
  bool _notificationsEnabled = true;
  bool _isFrench = false;

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from recruiterRepository.getCurrentRecruiter()
    final recruiter = MockData.currentRecruiter;

    if (widget.embedded) {
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.lg, bottom: AppSpacing.sm),
                child: Text('Settings', style: AppTypography.titleMedium), // l10n: settings_title
              ),
            ),
            ..._buildContent(recruiter),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Settings', style: AppTypography.titleMedium), // l10n: settings_title
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _buildContent(recruiter),
        ),
      ),
    );
  }

  List<Widget> _buildContent(RecruiterProfile recruiter) {
    return [
      // Profile card
      GestureDetector(
        onTap: () => context.push(RecruiterRoutes.companyProfile),
        child: Container(
          margin: AppSpacing.screenPadding.copyWith(top: AppSpacing.md),
          padding: AppSpacing.cardPadding,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: AppSpacing.borderRadiusCard,
            boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Row(
            children: [
              UserAvatar(name: recruiter.name, photoUrl: recruiter.photoUrl, radius: 28),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recruiter.name, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(recruiter.companyName, style: AppTypography.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: AppSpacing.xs),
                    VerifiedBadge(type: recruiter.badge),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),

      const SizedBox(height: AppSpacing.lg),

      // Account section
      _SectionLabel('Account'), // l10n: settings_account
      _SettingsTile(
        icon: Icons.business_outlined,
        title: 'Company Profile', // l10n: settings_company
        onTap: () => context.push(RecruiterRoutes.companyProfile),
      ),
      _SettingsTile(
        icon: Icons.workspace_premium_outlined,
        title: 'Subscription', // l10n: settings_subscription
        onTap: () => context.push(RecruiterRoutes.subscription),
        trailingBadge: 'PRO',
      ),

      const SizedBox(height: AppSpacing.lg),

      // Preferences section
      _SectionLabel('Preferences'), // l10n: settings_preferences
      _SettingsToggle(
        icon: Icons.notifications_outlined,
        title: 'Push Notifications', // l10n: settings_notifications
        value: _notificationsEnabled,
        onChanged: (val) => setState(() => _notificationsEnabled = val),
      ),
      // Language toggle
      Container(
        color: AppColors.surfaceWhite,
        child: Padding(
          padding: AppSpacing.cardPadding,
          child: Row(
            children: [
              const Icon(Icons.language, color: AppColors.primaryLight, size: 24),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Language', style: AppTypography.titleSmall), // l10n: settings_language
                    Text(_isFrench ? 'Français' : 'English', style: AppTypography.bodySmall),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() => _isFrench = !_isFrench);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(_isFrench
                          ? 'Langue changée en Français' // l10n: lang_changed_fr
                          : 'Language changed to English'), // l10n: lang_changed_en
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withValues(alpha: 0.1),
                    borderRadius: AppSpacing.borderRadiusBadge,
                    border: Border.all(color: AppColors.primaryLight),
                  ),
                  child: Text(
                    _isFrench ? 'EN' : 'FR',
                    style: AppTypography.labelLarge.copyWith(color: AppColors.primaryLight, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const Divider(height: 1, color: AppColors.divider),

      const SizedBox(height: AppSpacing.lg),

      // Support section
      _SectionLabel('Support'), // l10n: settings_support
      _SettingsTile(
        icon: Icons.help_outline,
        title: 'Help & FAQ', // l10n: settings_help
        onTap: () => context.push(RecruiterRoutes.helpFaq),
      ),
      _SettingsTile(
        icon: Icons.privacy_tip_outlined,
        title: 'Privacy Policy', // l10n: settings_privacy
        onTap: () => context.push(RecruiterRoutes.privacyPolicy),
      ),
      _SettingsTile(
        icon: Icons.description_outlined,
        title: 'Terms of Service', // l10n: settings_terms
        onTap: () => context.push(RecruiterRoutes.termsOfService),
      ),

      const SizedBox(height: AppSpacing.lg),

      Padding(
        padding: AppSpacing.screenPadding,
        child: SecondaryButton(
          label: 'Log Out', // l10n: btn_logout
          onTap: () => _showLogoutDialog(context),
        ),
      ),
      const SizedBox(height: AppSpacing.sm),
      Center(
        child: Text('BigUp V3 · Prototype Build', style: AppTypography.bodySmall), // l10n: app_version
      ),
      const SizedBox(height: AppSpacing.xl),
    ];
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Out?'), // l10n: logout_title
        content: const Text('You will be returned to the login screen.'), // l10n: logout_body
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')), // l10n: btn_cancel
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.accentRed),
            onPressed: () {
              Navigator.of(ctx).pop();
              // TODO(backend): Call auth.signOut() and clear session
              context.go(SharedRoutes.login);
            },
            child: const Text('Log Out'), // l10n: btn_logout
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPadding.copyWith(bottom: AppSpacing.xs),
      child: Text(
        label.toUpperCase(),
        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary, letterSpacing: 0.8, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final String? trailingBadge;
  const _SettingsTile({required this.icon, required this.title, this.onTap, this.trailingBadge});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: AppColors.surfaceWhite,
        padding: AppSpacing.cardPadding,
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryLight, size: 24),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(title, style: AppTypography.bodyLarge, maxLines: 1, overflow: TextOverflow.ellipsis)),
            if (trailingBadge != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusBadge,
                ),
                child: Text(trailingBadge!, style: AppTypography.labelSmall.copyWith(color: AppColors.accentGold)),
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            const Icon(Icons.chevron_right, color: AppColors.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}

class _SettingsToggle extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _SettingsToggle({required this.icon, required this.title, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceWhite,
      padding: AppSpacing.cardPadding,
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryLight, size: 24),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(title, style: AppTypography.bodyLarge, maxLines: 1, overflow: TextOverflow.ellipsis)),
          Switch(value: value, onChanged: onChanged, activeColor: AppColors.primaryLight),
        ],
      ),
    );
  }
}
