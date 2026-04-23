/// BigUp V3 Recruiter App — Company Profile Edit Screen (R19)
/// Edit recruiter's contact info, company details, description,
/// website, phone, and email. Read-only stats at the bottom.
///
/// Mock data source: MockData.currentRecruiter (pre-fills fields)
/// TODO(backend): PUT to recruiterRepository.updateProfile(data)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class CompanyProfileScreen extends StatefulWidget {
  const CompanyProfileScreen({super.key});

  @override
  State<CompanyProfileScreen> createState() => _CompanyProfileScreenState();
}

class _CompanyProfileScreenState extends State<CompanyProfileScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _companyCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _websiteCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    // TODO(backend): Pre-fill from recruiterRepository.getCurrentRecruiter()
    final recruiter = MockData.currentRecruiter;
    _nameCtrl = TextEditingController(text: recruiter.name);
    _companyCtrl = TextEditingController(text: recruiter.companyName);
    _locationCtrl = TextEditingController(text: recruiter.location);
    _descCtrl = TextEditingController(text: recruiter.companyDescription ?? '');
    _websiteCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _companyCtrl.dispose();
    _locationCtrl.dispose();
    _descCtrl.dispose();
    _websiteCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _onSave() {
    // TODO(backend): Call recruiterRepository.updateProfile(...)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved!')), // l10n: profile_saved
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final recruiter = MockData.currentRecruiter;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text('Company Profile', style: AppTypography.titleMedium), // l10n: company_profile_title
        actions: [
          TextButton(
            onPressed: _onSave,
            child: Text('Save', style: AppTypography.bodyMedium.copyWith(color: AppColors.primaryLight)), // l10n: btn_save
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar + badge
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        UserAvatar(name: recruiter.name, photoUrl: recruiter.photoUrl, radius: 48),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Photo upload coming soon')), // l10n: photo_upload_soon
                            ),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryLight,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.camera_alt, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    VerifiedBadge(type: recruiter.badge),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              _FormField(label: 'Contact Name', controller: _nameCtrl), // l10n: field_contact_name
              const SizedBox(height: AppSpacing.md),
              _FormField(label: 'Company Name', controller: _companyCtrl), // l10n: field_company_name
              const SizedBox(height: AppSpacing.md),
              _FormField(label: 'Location', controller: _locationCtrl), // l10n: field_location
              const SizedBox(height: AppSpacing.md),
              _FormField(label: 'Company Description', controller: _descCtrl, maxLines: 5), // l10n: field_company_desc
              const SizedBox(height: AppSpacing.md),
              _FormField(label: 'Website (optional)', hint: 'e.g. https://yourcompany.com', controller: _websiteCtrl), // l10n: field_website
              const SizedBox(height: AppSpacing.md),
              _FormField(label: 'Phone', hint: 'e.g. +225 07 XX XX XX XX', controller: _phoneCtrl), // l10n: field_phone
              const SizedBox(height: AppSpacing.md),
              _FormField(label: 'Email', hint: 'e.g. hr@company.com', controller: _emailCtrl), // l10n: field_email

              const SizedBox(height: AppSpacing.lg),

              // Read-only stats
              const SectionHeader(title: 'Company Stats'), // l10n: section_stats
              Container(
                width: double.infinity,
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 6, offset: const Offset(0, 2))],
                ),
                child: Column(
                  children: [
                    _StatRow(label: 'Published Listings', value: '${recruiter.publishedListings}'), // l10n: stat_listings
                    const Divider(height: AppSpacing.lg),
                    _StatRow(label: 'Active Candidatures', value: '${recruiter.activeCandidatures}'), // l10n: stat_candidatures
                    const Divider(height: AppSpacing.lg),
                    _StatRow(label: 'Interviews Scheduled', value: '${recruiter.scheduledInterviews}'), // l10n: stat_interviews
                    const Divider(height: AppSpacing.lg),
                    const _StatRow(label: 'Member Since', value: 'March 2025'), // l10n: stat_member_since — hardcoded mock
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(label: 'Save Changes', onTap: _onSave), // l10n: btn_save_changes
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _FormField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final int maxLines;

  const _FormField({required this.label, this.hint, required this.controller, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelLarge),
        const SizedBox(height: AppSpacing.xs),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
            border: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
            enabledBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
            focusedBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.primaryLight, width: 2)),
            contentPadding: AppSpacing.cardPadding,
            isDense: true,
          ),
          style: AppTypography.bodyMedium,
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis)),
        Text(value, style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight), maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}
