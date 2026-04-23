/// BigUp V3 Talent App — Payment Checkout Screen (T24)
/// 2-tap mobile money checkout flow — select amount/service, confirm, done.
/// All mock — no real payment processing.
/// TODO(backend): Integrate mobile money API (Orange Money, MTN MoMo)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class PaymentCheckoutScreen extends StatefulWidget {
  const PaymentCheckoutScreen({super.key});

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  int _selectedMethodIndex = 0;
  int _selectedAmountIndex = 1; // Default 5,000 XOF
  bool _isProcessing = false;

  static const _methods = [
    {'name': 'Orange Money', 'icon': Icons.circle, 'color': AppColors.accentGold},
    {'name': 'MTN Mobile Money', 'icon': Icons.circle, 'color': AppColors.accentGold},
    {'name': 'Moov Money', 'icon': Icons.circle, 'color': AppColors.accentBlue},
  ];

  static const _amounts = ['1,000 XOF', '5,000 XOF', '10,000 XOF', '25,000 XOF', '50,000 XOF'];

  void _onConfirm() async {
    setState(() => _isProcessing = true);
    // Simulate processing delay
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isProcessing = false);
    // TODO(backend): Call payment API here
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
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.accentGreen.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle, color: AppColors.accentGreen, size: 40),
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Payment Successful!', style: AppTypography.titleMedium, textAlign: TextAlign.center), // l10n: payment_success
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${_amounts[_selectedAmountIndex]} added to your wallet.',
              style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.go(TalentRoutes.wallet);
            },
            child: const Text('Back to Wallet'), // l10n: btn_back_wallet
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
        title: Text('Add Funds', style: AppTypography.titleMedium), // l10n: checkout_title
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md, bottom: AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Select amount ────────────────────────────────────────
            Text('Select Amount', style: AppTypography.titleMedium), // l10n: select_amount
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: List.generate(_amounts.length, (i) {
                final isSelected = i == _selectedAmountIndex;
                return GestureDetector(
                  onTap: () => setState(() => _selectedAmountIndex = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primaryLight : AppColors.surfaceWhite,
                      borderRadius: AppSpacing.borderRadiusButton,
                      border: Border.all(color: isSelected ? AppColors.primaryLight : AppColors.divider),
                    ),
                    child: Text(
                      _amounts[i],
                      style: AppTypography.bodyMedium.copyWith(
                        color: isSelected ? AppColors.textOnDark : AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Payment method ───────────────────────────────────────
            Text('Payment Method', style: AppTypography.titleMedium), // l10n: payment_method
            const SizedBox(height: AppSpacing.md),
            ...List.generate(_methods.length, (i) {
              final method = _methods[i];
              final isSelected = i == _selectedMethodIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedMethodIndex = i),
                child: Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  padding: AppSpacing.cardPadding,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: AppSpacing.borderRadiusCard,
                    border: Border.all(
                      color: isSelected ? AppColors.primaryLight : AppColors.divider,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.accentGold.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.phone_android, color: AppColors.accentGold, size: 20),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: Text(method['name'] as String, style: AppTypography.bodyLarge, maxLines: 1)),
                      if (isSelected)
                        const Icon(Icons.check_circle, color: AppColors.primaryLight, size: 22),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: AppSpacing.lg),

            // ── Summary ──────────────────────────────────────────────
            Container(
              padding: AppSpacing.cardPadding,
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: AppSpacing.borderRadiusCard,
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Amount', style: AppTypography.bodyMedium), // l10n: summary_amount
                      Text(_amounts[_selectedAmountIndex], style: AppTypography.titleSmall),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Payment via', style: AppTypography.bodyMedium), // l10n: summary_via
                      Text(_methods[_selectedMethodIndex]['name'] as String, style: AppTypography.bodyMedium),
                    ],
                  ),
                  const Divider(color: AppColors.divider, height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total', style: AppTypography.titleSmall), // l10n: summary_total
                      Text(_amounts[_selectedAmountIndex], style: AppTypography.titleSmall.copyWith(color: AppColors.primaryLight)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Confirm button ───────────────────────────────────────
            PrimaryButton(
              label: 'Confirm Payment', // l10n: btn_confirm_payment
              isLoading: _isProcessing,
              onTap: _isProcessing ? null : _onConfirm,
            ),

            const SizedBox(height: AppSpacing.md),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock, size: 14, color: AppColors.textSecondary),
                  const SizedBox(width: AppSpacing.xs),
                  Text('Secured by Big-Up Pay', style: AppTypography.bodySmall), // l10n: secure_payment
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
