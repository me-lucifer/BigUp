/// BigUp V3 — Transaction / Payment Model
/// Used in: Wallet, Payment Checkout, Transaction History screens.
/// All payment flows are mocked — no real money movement.
library;

import '../constants/enums.dart';

class Transaction {
  final String id;
  final String description; // e.g. "Premium Test — Design Graphique"
  final double amount; // In local currency (XOF)
  final String currency; // "XOF"
  final TransactionStatus status;
  final DateTime date;
  final String paymentMethod; // e.g. "Mobile Money", "Orange Money"

  const Transaction({
    required this.id,
    required this.description,
    required this.amount,
    this.currency = 'XOF',
    required this.status,
    required this.date,
    required this.paymentMethod,
  });

  String get amountDisplay => '${amount.toStringAsFixed(0)} $currency';
}

class Wallet {
  final double balance;
  final String currency;
  final List<Transaction> recentTransactions;

  const Wallet({
    this.balance = 0.0,
    this.currency = 'XOF',
    this.recentTransactions = const [],
  });

  String get balanceDisplay => '${balance.toStringAsFixed(0)} $currency';
}
