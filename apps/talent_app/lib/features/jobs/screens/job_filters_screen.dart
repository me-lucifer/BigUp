/// BigUp V3 Talent App — Job Filters Screen (T12)
/// Full filter panel with Location, Category, and Contract Type.
/// Multi-select chips. Apply pops back to T11.
/// For prototype, filters are UI-only — no real filtering is wired back to T11.
/// TODO(backend): Pass selected filters back via Provider or route parameters.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class JobFiltersScreen extends StatefulWidget {
  const JobFiltersScreen({super.key});

  @override
  State<JobFiltersScreen> createState() => _JobFiltersScreenState();
}

class _JobFiltersScreenState extends State<JobFiltersScreen> {
  final Set<String> _locations = {};
  final Set<String> _categories = {};
  final Set<String> _contractTypes = {};

  static const _availableLocations = ['Abidjan', 'Dakar', 'Accra', 'Bamako', 'Conakry'];
  static const _availableCategories = ['Design', 'Tech', 'Marketing', 'Construction', 'Media'];
  static const _availableContracts = ['Full-time', 'Freelance', 'Contract'];

  void _resetFilters() {
    setState(() {
      _locations.clear();
      _categories.clear();
      _contractTypes.clear();
    });
  }

  void _applyFilters() {
    // TODO(backend): Pass filter state back to JobSearchScreen via Provider
    context.pop();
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
        title: Text('Filters', style: AppTypography.titleMedium), // l10n: filters_title
        actions: [
          TextButton(
            onPressed: _resetFilters,
            child: Text(
              'Reset', // l10n: btn_reset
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
            // ── Location ─────────────────────────────────────────────
            Text('Location', style: AppTypography.titleMedium), // l10n: filter_location
            const SizedBox(height: AppSpacing.sm),
            _buildChipGroup(
              options: _availableLocations,
              selected: _locations,
              onToggle: (val) => setState(() {
                _locations.contains(val) ? _locations.remove(val) : _locations.add(val);
              }),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Category ─────────────────────────────────────────────
            Text('Category', style: AppTypography.titleMedium), // l10n: filter_category
            const SizedBox(height: AppSpacing.sm),
            _buildChipGroup(
              options: _availableCategories,
              selected: _categories,
              onToggle: (val) => setState(() {
                _categories.contains(val) ? _categories.remove(val) : _categories.add(val);
              }),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Contract Type ─────────────────────────────────────────
            Text('Contract Type', style: AppTypography.titleMedium), // l10n: filter_contract
            const SizedBox(height: AppSpacing.sm),
            _buildChipGroup(
              options: _availableContracts,
              selected: _contractTypes,
              onToggle: (val) => setState(() {
                _contractTypes.contains(val) ? _contractTypes.remove(val) : _contractTypes.add(val);
              }),
            ),

            const SizedBox(height: AppSpacing.xxl),

            // ── Apply ─────────────────────────────────────────────────
            PrimaryButton(
              label: 'Apply Filters', // l10n: btn_apply_filters
              onTap: _applyFilters,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChipGroup({
    required List<String> options,
    required Set<String> selected,
    required ValueChanged<String> onToggle,
  }) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: options.map((opt) {
        final isSelected = selected.contains(opt);
        return GestureDetector(
          onTap: () => onToggle(opt),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primaryLight : AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSelected ? AppColors.primaryLight : AppColors.divider),
            ),
            child: Text(
              opt,
              style: AppTypography.bodyMedium.copyWith(
                color: isSelected ? AppColors.textOnDark : AppColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
