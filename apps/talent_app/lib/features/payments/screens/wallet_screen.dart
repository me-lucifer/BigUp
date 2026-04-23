/// BigUp V3 Talent App — Wallet Screen (T23)
/// Shows balance, recent transactions, and a top-up CTA.
/// All payment flows are mock — no real money movement.
///
/// Mock data source: MockData.wallet, MockData.transactions
/// TODO(backend): Replace with paymentRepository.getWallet(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from paymentRepository.getWallet(userId)
    final wallet = MockData.wallet;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Wallet', style: AppTypography.titleMedium), // l10n: wallet_title
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.push(TalentRoutes.walletHistory),
            tooltip: 'Transaction History', // l10n: transaction_history
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Balance card ─────────────────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding.copyWith(top: AppSpacing.md),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  gradient: AppGradients.headerGradient,
                  borderRadius: AppSpacing.borderRadiusCard,
                ),
                child: Column(
                  children: [
                    Text(
                      'Available Balance', // l10n: wallet_balance
                      style: AppTypography.bodyMedium.copyWith(color: AppColors.textOnDark70),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      wallet.balanceDisplay,
                      style: AppTypography.displayLarge.copyWith(
                        color: AppColors.textOnDark,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    // Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _WalletAction(
                          icon: Icons.add,
                          label: 'Top Up', // l10n: btn_top_up
                          onTap: () => context.push(TalentRoutes.walletCheckout),
                        ),
                        _WalletAction(
                          icon: Icons.send,
                          label: 'Pay', // l10n: btn_pay
                          onTap: () => context.push(TalentRoutes.walletCheckout),
                        ),
                        _WalletAction(
                          icon: Icons.history,
                          label: 'History', // l10n: btn_history
                          onTap: () => context.push(TalentRoutes.walletHistory),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Quick buy — Premium Test ─────────────────────────────
            Padding(
              padding: AppSpacing.screenPadding,
              child: Container(
                padding: AppSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withValues(alpha: 0.08),
                  borderRadius: AppSpacing.borderRadiusCard,
                  border: Border.all(color: AppColors.accentGold.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.accentGold, size: 28),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Unlock Premium Tests', style: AppTypography.titleSmall), // l10n: unlock_premium
                          Text('Access all advanced assessments', style: AppTypography.bodySmall), // l10n: unlock_premium_sub
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.push(TalentRoutes.walletCheckout),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: AppColors.accentGold,
                          borderRadius: AppSpacing.borderRadiusButton,
                        ),
                        child: Text('Buy', style: AppTypography.labelLarge), // l10n: btn_buy
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // ── Recent transactions ──────────────────────────────────
            SectionHeader(
              title: 'Recent Transactions', // l10n: recent_transactions
              actionText: 'See All', // l10n: see_all
              onAction: () => context.push(TalentRoutes.walletHistory),
            ),
            const SizedBox(height: AppSpacing.sm),
            ...wallet.recentTransactions.take(3).map((txn) => Padding(
              padding: AppSpacing.screenPadding.copyWith(bottom: AppSpacing.sm),
              child: _TransactionTile(transaction: txn),
            )),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _WalletAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _WalletAction({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.textOnDark.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.textOnDark, size: 24),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.textOnDark70)),
        ],
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final Transaction transaction;
  const _TransactionTile({required this.transaction});

  Color get _statusColor {
    switch (transaction.status) {
      case TransactionStatus.completed: return AppColors.accentGreen;
      case TransactionStatus.pending: return AppColors.accentGold;
      case TransactionStatus.failed: return AppColors.accentRed;
    }
  }

  String get _statusLabel {
    switch (transaction.status) {
      case TransactionStatus.completed: return 'Completed'; // l10n: status_completed
      case TransactionStatus.pending: return 'Pending'; // l10n: status_pending
      case TransactionStatus.failed: return 'Failed'; // l10n: status_failed
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppSpacing.borderRadiusCard,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.receipt_long, color: AppColors.primaryLight, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.description, style: AppTypography.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(transaction.paymentMethod, style: AppTypography.bodySmall),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '-${transaction.amountDisplay}',
                style: AppTypography.titleSmall.copyWith(color: AppColors.textPrimary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 2),
                decoration: BoxDecoration(
                  color: _statusColor.withValues(alpha: 0.1),
                  borderRadius: AppSpacing.borderRadiusBadge,
                ),
                child: Text(_statusLabel, style: AppTypography.labelSmall.copyWith(color: _statusColor)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
