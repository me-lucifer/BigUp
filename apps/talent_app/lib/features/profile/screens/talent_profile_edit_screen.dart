/// BigUp V3 Talent App — Profile Edit Screen (T03)
/// Editable form pre-filled from mock data.
/// Save shows a SnackBar and pops back to T02.
/// All form actions are mock — no real persistence.
///
/// Mock data source: MockData.currentTalent
/// TODO(backend): Replace save with profileRepository.updateTalentProfile()
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TalentProfileEditScreen extends StatefulWidget {
  const TalentProfileEditScreen({super.key});

  @override
  State<TalentProfileEditScreen> createState() => _TalentProfileEditScreenState();
}

class _TalentProfileEditScreenState extends State<TalentProfileEditScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _titleController;
  late final TextEditingController _locationController;
  late final TextEditingController _bioController;

  // Local copy of skills for chip display
  late List<Skill> _skills;

  @override
  void initState() {
    super.initState();
    // TODO(backend): Fetch latest profile before pre-filling
    final talent = MockData.currentTalent;
    _nameController = TextEditingController(text: talent.name);
    _titleController = TextEditingController(text: talent.title);
    _locationController = TextEditingController(text: talent.location);
    _bioController = TextEditingController(text: talent.bio ?? '');
    _skills = List.from(talent.skills);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _titleController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _onSave() {
    // TODO(backend): Build updated TalentProfile and call profileRepository.updateTalentProfile()
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')), // l10n: profile_saved
    );
    context.pop();
  }

  void _onPhotoTap() {
    // TODO(backend): Launch image picker and upload to storage
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Photo upload coming soon')), // l10n: photo_coming_soon
    );
  }

  void _onAddSkill() {
    // TODO(backend): Show skill selector bottom sheet connected to skills catalog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Skill management coming soon')), // l10n: skill_coming_soon
    );
  }

  void _onRemoveSkill(Skill skill) {
    setState(() => _skills.remove(skill));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${skill.name} removed')), // l10n: skill_removed
    );
  }

  void _showDeleteDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account'), // l10n: delete_account_title
        content: const Text('This action cannot be undone. All your data will be permanently deleted.'), // l10n: delete_account_body
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'), // l10n: btn_cancel
          ),
          TextButton(
            onPressed: () {
              // TODO(backend): Call delete account API, then clear session
              Navigator.of(ctx).pop();
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.accentRed),
            child: const Text('Delete'), // l10n: btn_delete
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Edit Profile', style: AppTypography.titleMedium), // l10n: edit_profile_title
        actions: [
          TextButton(
            onPressed: _onSave,
            child: Text(
              'Save', // l10n: btn_save
              style: AppTypography.labelLarge.copyWith(color: AppColors.primaryLight),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md, bottom: AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Avatar with camera overlay ───────────────────────────
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  UserAvatar(
                    name: _nameController.text.isNotEmpty
                        ? _nameController.text
                        : MockData.currentTalent.name,
                    photoUrl: MockData.currentTalent.photoUrl,
                    radius: 48,
                  ),
                  GestureDetector(
                    onTap: _onPhotoTap,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surfaceWhite, width: 2),
                      ),
                      child: const Icon(Icons.camera_alt, color: AppColors.textOnDark, size: 16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Name ─────────────────────────────────────────────────
            Text('Full Name', style: AppTypography.titleSmall), // l10n: label_name
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(hintText: 'Your full name'), // l10n: hint_name
            ),

            const SizedBox(height: AppSpacing.md),

            // ── Professional Title ────────────────────────────────────
            Text('Professional Title', style: AppTypography.titleSmall), // l10n: label_title
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(hintText: 'e.g. Graphiste UI/UX'), // l10n: hint_title
            ),

            const SizedBox(height: AppSpacing.md),

            // ── Location ─────────────────────────────────────────────
            Text('Location', style: AppTypography.titleSmall), // l10n: label_location
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                hintText: "e.g. Abidjan, Côte d'Ivoire", // l10n: hint_location
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            // ── Bio ───────────────────────────────────────────────────
            Text('About Me', style: AppTypography.titleSmall), // l10n: label_bio
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _bioController,
              maxLines: 4,
              maxLength: 300,
              decoration: const InputDecoration(
                hintText: 'Tell recruiters about yourself...', // l10n: hint_bio
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Skills ────────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Skills', style: AppTypography.titleMedium), // l10n: profile_skills
                GestureDetector(
                  onTap: _onAddSkill,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add, color: AppColors.primaryLight, size: 18),
                      Text(
                        'Add', // l10n: btn_add
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.primaryLight),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            _skills.isEmpty
                ? Text('No skills added yet.', style: AppTypography.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis) // l10n: no_skills_yet
                : Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: _skills.map((skill) {
                      return Chip(
                        label: Text(skill.name, style: AppTypography.bodySmall),
                        backgroundColor: skill.color.withValues(alpha: 0.1),
                        deleteIconColor: AppColors.textSecondary,
                        onDeleted: () => _onRemoveSkill(skill),
                        side: BorderSide.none,
                      );
                    }).toList(),
                  ),

            const SizedBox(height: AppSpacing.xxl),

            // ── Save Button ───────────────────────────────────────────
            PrimaryButton(
              label: 'Save Changes', // l10n: btn_save_changes
              onTap: _onSave,
            ),

            const SizedBox(height: AppSpacing.md),

            // ── Danger Zone ───────────────────────────────────────────
            Center(
              child: GestureDetector(
                onTap: _showDeleteDialog,
                child: Text(
                  'Delete Account', // l10n: btn_delete_account
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.accentRed),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
