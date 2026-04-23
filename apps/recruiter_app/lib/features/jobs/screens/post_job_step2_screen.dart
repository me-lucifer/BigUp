/// BigUp V3 Recruiter App — Post Job Step 2: Details & Requirements (R06)
/// Second step of 3-step job posting wizard. Collects description,
/// requirements list, and required skill chips.
///
/// Mock data source: None — collects user input
/// TODO(backend): Pass form data to review step via extra/state
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PostJobStep2Screen extends StatefulWidget {
  const PostJobStep2Screen({super.key});

  @override
  State<PostJobStep2Screen> createState() => _PostJobStep2ScreenState();
}

class _PostJobStep2ScreenState extends State<PostJobStep2Screen> {
  late final TextEditingController _descriptionController;
  late List<TextEditingController> _requirements;
  final Set<String> _selectedSkills = {};

  static const _availableSkills = [
    'Design Graphique', 'UI/UX Design', 'JavaScript', 'Python',
    'Construction', 'Marketing Digital', 'Soudure', 'Photographie',
  ];

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController();
    _requirements = [TextEditingController(), TextEditingController()];
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    for (final c in _requirements) {
      c.dispose();
    }
    super.dispose();
  }

  void _addRequirement() {
    setState(() => _requirements.add(TextEditingController()));
  }

  void _removeRequirement(int index) {
    setState(() {
      _requirements[index].dispose();
      _requirements.removeAt(index);
    });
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
              child: Text('2/3', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: step_indicator
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StepProgressBar(currentStep: 2),
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Details & Requirements', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: step2_title
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Describe what you\'re looking for...', // l10n: step2_subtitle
                    style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  _FormField(
                    label: 'Job Description', // l10n: field_description
                    hint: 'Describe the role, responsibilities...',
                    controller: _descriptionController,
                    maxLines: 5,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Requirements
                  const SectionHeader(title: 'Requirements'), // l10n: section_requirements
                  ..._requirements.asMap().entries.map((entry) {
                    final i = entry.key;
                    final ctrl = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: ctrl,
                              decoration: InputDecoration(
                                hintText: 'e.g. 3+ years experience', // l10n: hint_requirement
                                hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
                                border: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                                enabledBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                                focusedBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.primaryLight, width: 2)),
                                contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                                isDense: true,
                              ),
                              style: AppTypography.bodyMedium,
                              maxLines: 1,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline, color: AppColors.accentRed),
                            onPressed: _requirements.length > 1 ? () => _removeRequirement(i) : null,
                          ),
                        ],
                      ),
                    );
                  }),
                  TextButton.icon(
                    onPressed: _addRequirement,
                    icon: const Icon(Icons.add_circle_outline, size: 18),
                    label: Text('Add Requirement', style: AppTypography.bodySmall), // l10n: btn_add_requirement
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Required Skills
                  const SectionHeader(title: 'Required Skills'), // l10n: section_skills
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: _availableSkills.map((skill) {
                      final selected = _selectedSkills.contains(skill);
                      return FilterChip(
                        label: Text(skill, maxLines: 1, overflow: TextOverflow.ellipsis),
                        selected: selected,
                        onSelected: (val) {
                          setState(() {
                            if (val) {
                              _selectedSkills.add(skill);
                            } else {
                              _selectedSkills.remove(skill);
                            }
                          });
                        },
                        selectedColor: AppColors.primaryLight.withValues(alpha: 0.15),
                        checkmarkColor: AppColors.primaryLight,
                        labelStyle: AppTypography.bodySmall.copyWith(
                          color: selected ? AppColors.primaryLight : AppColors.textPrimary,
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    children: [
                      Expanded(
                        child: SecondaryButton(
                          label: 'Back', // l10n: btn_back
                          onTap: () => context.pop(),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: PrimaryButton(
                          label: 'Review', // l10n: btn_review
                          onTap: () => context.push(RecruiterRoutes.postJobReview),
                        ),
                      ),
                    ],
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

// ── Shared sub-widgets (duplicated from R05 — private classes can't be imported) ──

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
              border: Border.all(color: isFilled ? AppColors.primaryLight : AppColors.divider, width: 2),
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
