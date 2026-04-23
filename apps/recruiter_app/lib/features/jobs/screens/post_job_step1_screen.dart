/// BigUp V3 Recruiter App — Post Job Step 1: Basic Info (R05)
/// First step of 3-step job posting wizard. Collects title, company,
/// category, contract type, location, and salary range.
///
/// Mock data source: MockData.currentRecruiter (pre-fills company name)
/// TODO(backend): No backend call here — data passed to review step
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PostJobStep1Screen extends StatefulWidget {
  const PostJobStep1Screen({super.key});

  @override
  State<PostJobStep1Screen> createState() => _PostJobStep1ScreenState();
}

class _PostJobStep1ScreenState extends State<PostJobStep1Screen> {
  late final TextEditingController _titleController;
  late final TextEditingController _companyController;
  late final TextEditingController _locationController;
  late final TextEditingController _salaryController;
  String? _selectedCategory;
  String? _selectedContract;

  static const _categories = ['Design', 'Tech', 'Construction', 'Marketing', 'Media', 'Other'];
  static const _contracts = ['Full-time', 'Part-time', 'Freelance', 'Contract', 'Internship'];

  @override
  void initState() {
    super.initState();
    // TODO(backend): Pre-fill from recruiterRepository.getCurrentRecruiter()
    _titleController = TextEditingController();
    _companyController = TextEditingController(text: MockData.currentRecruiter.companyName);
    _locationController = TextEditingController();
    _salaryController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  bool get _canContinue =>
      _titleController.text.isNotEmpty &&
      _selectedCategory != null &&
      _selectedContract != null;

  void _onContinue() {
    if (_canContinue) {
      context.push(RecruiterRoutes.postJobStep2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('Post a Job', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: post_job_title
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Center(
              child: Text(
                '1/3', // l10n: step_indicator
                style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StepProgressBar(currentStep: 1),
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Basic Information', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: step1_title
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Tell us about the position...', // l10n: step1_subtitle
                    style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  _FormField(label: 'Job Title', hint: 'e.g. UI Designer', controller: _titleController, // l10n: field_job_title, hint_job_title
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _FormField(label: 'Company Name', hint: 'e.g. TechCorp Abidjan', controller: _companyController), // l10n: field_company
                  const SizedBox(height: AppSpacing.md),
                  _DropdownField(
                    label: 'Category', // l10n: field_category
                    items: _categories,
                    value: _selectedCategory,
                    onChanged: (v) => setState(() => _selectedCategory = v),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DropdownField(
                    label: 'Contract Type', // l10n: field_contract
                    items: _contracts,
                    value: _selectedContract,
                    onChanged: (v) => setState(() => _selectedContract = v),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _FormField(label: 'Location', hint: 'e.g. Abidjan, Côte d\'Ivoire', controller: _locationController), // l10n: field_location
                  const SizedBox(height: AppSpacing.md),
                  _FormField(label: 'Salary Range (optional)', hint: 'e.g. 200,000 - 400,000 XOF', controller: _salaryController), // l10n: field_salary
                  const SizedBox(height: AppSpacing.xl),
                  PrimaryButton(
                    label: 'Continue', // l10n: btn_continue
                    onTap: _canContinue ? _onContinue : null,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared sub-widgets (used across R05, R06, R07) ────────────────────────────

class _StepProgressBar extends StatelessWidget {
  final int currentStep;
  static const _totalSteps = 3;

  const _StepProgressBar({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md, bottom: 0),
      child: Row(
        children: List.generate(_totalSteps * 2 - 1, (i) {
          if (i.isOdd) {
            final stepBefore = i ~/ 2 + 1;
            return Expanded(
              child: Container(
                height: 2,
                color: stepBefore < currentStep ? AppColors.primaryLight : AppColors.divider,
              ),
            );
          }
          final step = i ~/ 2 + 1;
          final isFilled = step <= currentStep;
          return Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isFilled ? AppColors.primaryLight : Colors.transparent,
              border: Border.all(
                color: isFilled ? AppColors.primaryLight : AppColors.divider,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                '$step',
                style: AppTypography.labelSmall.copyWith(
                  color: isFilled ? AppColors.textOnDark : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  const _FormField({
    required this.label,
    this.hint,
    required this.controller,
    this.maxLines = 1,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: AppSpacing.xs),
        TextField(
          controller: controller,
          maxLines: maxLines,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
            border: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadiusInput,
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadiusInput,
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadiusInput,
              borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
            ),
            contentPadding: AppSpacing.cardPadding,
            isDense: true,
          ),
          style: AppTypography.bodyMedium,
        ),
      ],
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String label;
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;

  const _DropdownField({
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: AppSpacing.xs),
        DropdownButtonFormField<String>(
          value: value,
          hint: Text('Select $label', style: AppTypography.bodyMedium.copyWith(color: AppColors.textHint), maxLines: 1, overflow: TextOverflow.ellipsis),
          items: items.map((item) => DropdownMenuItem(value: item, child: Text(item, maxLines: 1, overflow: TextOverflow.ellipsis))).toList(),
          onChanged: onChanged,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadiusInput,
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadiusInput,
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppSpacing.borderRadiusInput,
              borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            isDense: true,
          ),
          style: AppTypography.bodyMedium,
        ),
      ],
    );
  }
}
