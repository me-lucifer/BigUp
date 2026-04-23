/// BigUp V3 Recruiter App — Schedule Interview Screen (R13)
/// Form to schedule an interview: type (video/phone/in-person), date,
/// time, duration, location/link, and optional notes.
///
/// Mock data source: MockData.talentProfiles.first (mock candidate preview)
/// TODO(backend): POST to interviewsRepository.scheduleInterview()
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class ScheduleInterviewScreen extends StatefulWidget {
  const ScheduleInterviewScreen({super.key});

  @override
  State<ScheduleInterviewScreen> createState() => _ScheduleInterviewScreenState();
}

class _ScheduleInterviewScreenState extends State<ScheduleInterviewScreen> {
  String _selectedType = 'Video Call';
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _selectedDuration = '30 min';
  late final TextEditingController _locationController;
  late final TextEditingController _notesController;
  bool _isScheduling = false;

  static const _interviewTypes = ['Video Call', 'Phone', 'In Person'];
  static const _durations = ['15 min', '30 min', '45 min', '1 hour'];

  @override
  void initState() {
    super.initState();
    _locationController = TextEditingController();
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _onSchedule() async {
    setState(() => _isScheduling = true);
    await Future.delayed(const Duration(seconds: 1)); // TODO(backend): POST to interviewsRepository.scheduleInterview()
    if (!mounted) return;
    setState(() => _isScheduling = false);
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 56),
            const SizedBox(height: AppSpacing.md),
            Text('Interview Scheduled!', style: AppTypography.titleMedium, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: interview_confirmed
            const SizedBox(height: AppSpacing.sm),
            Text(
              'The candidate will receive a notification with the details.', // l10n: interview_confirmed_body
              style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.pop();
            },
            child: const Text('Done'), // l10n: btn_done
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 0),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  String _formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
  String _formatTime(TimeOfDay t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Receive candidate context from navigation arguments
    final candidate = MockData.talentProfiles.first;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text('Schedule Interview', style: AppTypography.titleMedium), // l10n: schedule_title
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Candidate preview card
              Container(
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: AppSpacing.borderRadiusCard,
                  boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 1))],
                ),
                child: Row(
                  children: [
                    UserAvatar(name: candidate.name, photoUrl: candidate.photoUrl, radius: 20),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(candidate.name, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text('for UI Designer position', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis), // l10n: for_position — mock job title
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),
              Text('Interview Details', style: AppTypography.titleMedium), // l10n: interview_details
              const SizedBox(height: AppSpacing.md),

              // Interview type selector
              Text('Interview Type', style: AppTypography.labelLarge), // l10n: field_type
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: _interviewTypes.map((type) {
                  final selected = _selectedType == type;
                  IconData icon;
                  switch (type) {
                    case 'Video Call': icon = Icons.videocam_outlined; break;
                    case 'Phone': icon = Icons.phone_outlined; break;
                    default: icon = Icons.place_outlined;
                  }
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedType = type),
                      child: Container(
                        margin: EdgeInsets.only(right: type != _interviewTypes.last ? AppSpacing.xs : 0),
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.primaryLight.withValues(alpha: 0.1) : AppColors.surfaceWhite,
                          borderRadius: AppSpacing.borderRadiusCard,
                          border: Border.all(color: selected ? AppColors.primaryLight : AppColors.divider, width: selected ? 2 : 1),
                        ),
                        child: Column(
                          children: [
                            Icon(icon, size: 20, color: selected ? AppColors.primaryLight : AppColors.textSecondary),
                            const SizedBox(height: AppSpacing.xs),
                            Text(type, style: AppTypography.bodySmall.copyWith(color: selected ? AppColors.primaryLight : AppColors.textPrimary, fontWeight: selected ? FontWeight.w600 : FontWeight.w400), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSpacing.md),

              // Date picker
              Text('Date', style: AppTypography.labelLarge), // l10n: field_date
              const SizedBox(height: AppSpacing.xs),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  width: double.infinity,
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: AppSpacing.borderRadiusInput,
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 18, color: AppColors.textSecondary),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        _selectedDate != null ? _formatDate(_selectedDate!) : 'Select date', // l10n: select_date
                        style: AppTypography.bodyMedium.copyWith(
                          color: _selectedDate != null ? AppColors.textPrimary : AppColors.textHint,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Time picker
              Text('Time', style: AppTypography.labelLarge), // l10n: field_time
              const SizedBox(height: AppSpacing.xs),
              GestureDetector(
                onTap: _pickTime,
                child: Container(
                  width: double.infinity,
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: AppSpacing.borderRadiusInput,
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, size: 18, color: AppColors.textSecondary),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        _selectedTime != null ? _formatTime(_selectedTime!) : 'Select time', // l10n: select_time
                        style: AppTypography.bodyMedium.copyWith(
                          color: _selectedTime != null ? AppColors.textPrimary : AppColors.textHint,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Duration dropdown
              Text('Duration', style: AppTypography.labelLarge), // l10n: field_duration
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                value: _selectedDuration,
                items: _durations.map((d) => DropdownMenuItem(value: d, child: Text(d, maxLines: 1, overflow: TextOverflow.ellipsis))).toList(),
                onChanged: (v) => setState(() => _selectedDuration = v ?? _selectedDuration),
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                  enabledBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                  focusedBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.primaryLight, width: 2)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  isDense: true,
                ),
                style: AppTypography.bodyMedium,
              ),

              const SizedBox(height: AppSpacing.md),

              // Location / Link
              Text('Location / Link', style: AppTypography.labelLarge), // l10n: field_location_link
              const SizedBox(height: AppSpacing.xs),
              TextField(
                controller: _locationController,
                decoration: InputDecoration(
                  hintText: 'e.g. Google Meet link or office address', // l10n: hint_location_link
                  hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
                  border: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                  enabledBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                  focusedBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.primaryLight, width: 2)),
                  contentPadding: AppSpacing.cardPadding,
                  isDense: true,
                ),
                style: AppTypography.bodyMedium,
                maxLines: 1,
              ),

              const SizedBox(height: AppSpacing.md),

              // Notes
              Text('Notes (optional)', style: AppTypography.labelLarge), // l10n: field_notes
              const SizedBox(height: AppSpacing.xs),
              TextField(
                controller: _notesController,
                decoration: InputDecoration(
                  hintText: 'Any details for the candidate...', // l10n: hint_notes
                  hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
                  border: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                  enabledBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.divider)),
                  focusedBorder: OutlineInputBorder(borderRadius: AppSpacing.borderRadiusInput, borderSide: const BorderSide(color: AppColors.primaryLight, width: 2)),
                  contentPadding: AppSpacing.cardPadding,
                  isDense: true,
                ),
                style: AppTypography.bodyMedium,
                maxLines: 3,
              ),

              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: 'Send Invitation', // l10n: btn_send_invitation
                isLoading: _isScheduling,
                onTap: _isScheduling ? null : _onSchedule,
              ),
              const SizedBox(height: AppSpacing.sm),
              Center(
                child: TextButton(
                  onPressed: () => context.pop(),
                  child: Text('Cancel', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)), // l10n: btn_cancel
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
