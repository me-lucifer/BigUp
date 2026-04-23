/// BigUp V3 Recruiter App — Post Job Review & Confirm (R07)
/// Third step of 3-step job posting wizard. Shows preview of job
/// details before publishing. Supports Publish and Save as Draft.
///
/// Mock data source: MockData.currentRecruiter (company name), hardcoded preview
/// TODO(backend): Receive form data from previous steps, POST to jobsRepository.createJob()
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PostJobReviewScreen extends StatefulWidget {
  const PostJobReviewScreen({super.key});

  @override
  State<PostJobReviewScreen> createState() => _PostJobReviewScreenState();
}

class _PostJobReviewScreenState extends State<PostJobReviewScreen> {
  bool _isPublishing = false;

  void _onPublish() async {
    setState(() => _isPublishing = true);
    await Future.delayed(const Duration(seconds: 1)); // TODO(backend): POST to jobsRepository.createJob()
    if (!mounted) return;
    setState(() => _isPublishing = false);
    context.go(RecruiterRoutes.postJobSuccess);
  }

  void _onSaveDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Draft saved!')), // l10n: draft_saved
    );
    context.go(RecruiterRoutes.myListings);
  }

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Replace with real form data passed from previous steps
    final companyName = MockData.currentRecruiter.companyName;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('Review Listing', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: review_title
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Center(
              child: Text('3/3', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: step_indicator
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StepProgressBar(currentStep: 3),
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Review Your Listing', style: AppTypography.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: review_heading
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Make sure everything looks good before publishing.', // l10n: review_subtitle
                    style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Review Card
                  Container(
                    width: double.infinity,
                    padding: AppSpacing.cardPadding,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      borderRadius: AppSpacing.borderRadiusCard,
                      boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ReviewRow(label: 'Job Title', value: 'UI Designer'), // l10n: field_job_title
                        const Divider(height: AppSpacing.lg),
                        _ReviewRow(label: 'Company', value: companyName), // l10n: field_company
                        const Divider(height: AppSpacing.lg),
                        _ReviewRow(label: 'Category', value: 'Design'), // l10n: field_category
                        const Divider(height: AppSpacing.lg),
                        _ReviewRow(label: 'Contract', value: 'Full-time'), // l10n: field_contract
                        const Divider(height: AppSpacing.lg),
                        _ReviewRow(label: 'Location', value: 'Abidjan, Côte d\'Ivoire'), // l10n: field_location
                        const Divider(height: AppSpacing.lg),
                        _ReviewRow(label: 'Salary', value: '200,000 - 400,000 XOF'), // l10n: field_salary
                        const Divider(height: AppSpacing.lg),
                        _ReviewSection(
                          label: 'Description', // l10n: field_description
                          child: Text(
                            'We are looking for a talented UI Designer to join our team in Abidjan. You will work on mobile and web interfaces for our growing fintech platform.',
                            style: AppTypography.bodyMedium,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Divider(height: AppSpacing.lg),
                        _ReviewSection(
                          label: 'Requirements', // l10n: section_requirements
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('• 3+ years of UI/UX design experience', maxLines: 1, overflow: TextOverflow.ellipsis),
                              Text('• Proficiency in Figma and Adobe Suite', maxLines: 1, overflow: TextOverflow.ellipsis),
                              Text('• Portfolio with mobile app projects', maxLines: 1, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                        const Divider(height: AppSpacing.lg),
                        _ReviewSection(
                          label: 'Required Skills', // l10n: section_skills
                          child: Wrap(
                            spacing: AppSpacing.xs,
                            children: ['Design Graphique', 'UI/UX Design'].map((skill) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight.withValues(alpha: 0.1),
                                  borderRadius: AppSpacing.borderRadiusBadge,
                                ),
                                child: Text(
                                  skill,
                                  style: AppTypography.labelSmall.copyWith(color: AppColors.primaryLight),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Info banner
                  Container(
                    padding: AppSpacing.cardPadding,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.08),
                      borderRadius: AppSpacing.borderRadiusCard,
                      border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: AppColors.primaryLight, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Your listing will be visible to all talents on the platform.', // l10n: review_info
                            style: AppTypography.bodySmall.copyWith(color: AppColors.primaryLight),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),
                  PrimaryButton(
                    label: 'Publish Listing', // l10n: btn_publish
                    isLoading: _isPublishing,
                    onTap: _isPublishing ? null : _onPublish,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Center(
                    child: TextButton(
                      onPressed: _onSaveDraft,
                      child: Text('Save as Draft', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)), // l10n: btn_save_draft
                    ),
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

// ── Sub-widgets ───────────────────────────────────────────────────────────────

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

class _ReviewRow extends StatelessWidget {
  final String label;
  final String value;
  const _ReviewRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
        const Spacer(),
        Text(value, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}

class _ReviewSection extends StatelessWidget {
  final String label;
  final Widget child;
  const _ReviewSection({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: AppSpacing.xs),
        child,
      ],
    );
  }
}
