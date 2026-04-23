/// BigUp V3 Talent App — Transaction History Screen (T25)
/// Full list of past payments with status badges and dates.
///
/// Mock data source: MockData.transactions
/// TODO(backend): Replace with paymentRepository.getTransactions(userId)
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(backend): Fetch from paymentRepository.getTransactions(userId)
    final transactions = MockData.transactions;

    return Scaffold(
      backgroundColor: AppColors.surfacePage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Transaction History', style: AppTypography.titleMedium), // l10n: transaction_history_title
      ),
      body: transactions.isEmpty
          ? const EmptyState(
              icon: Icons.receipt_long,
              title: 'No Transactions', // l10n: empty_transactions_title
              subtitle: 'Your payment history will appear here.', // l10n: empty_transactions_subtitle
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _TransactionCard(transaction: transactions[index]),
                );
              },
            ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _TransactionCard extends StatelessWidget {
  final Transaction transaction;
  const _TransactionCard({required this.transaction});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                    Text(transaction.description, style: AppTypography.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: AppSpacing.xs),
                    Text(transaction.paymentMethod, style: AppTypography.bodySmall),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '-${transaction.amountDisplay}',
                    style: AppTypography.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.xs),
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
          const SizedBox(height: AppSpacing.sm),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
            style: AppTypography.bodySmall,
          ),
        ],
      ),
    );
  }
}
