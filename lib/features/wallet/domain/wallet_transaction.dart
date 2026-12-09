import 'package:flutter/foundation.dart';
import 'package:wallet_cards_ui/core/money/money.dart';

enum TransactionKind { transferOut, transferIn, payment, topUp }

enum SpendingCategory {
  transfer,
  food,
  transport,
  shopping,
  bills,
  entertainment,
  income,
}

@immutable
class WalletTransaction {
  const WalletTransaction({
    required this.id,
    required this.kind,
    required this.counterparty,
    required this.category,
    required this.amount,
    required this.date,
  });

  final String id;
  final TransactionKind kind;

  /// Person or merchant on the other side.
  final String counterparty;
  final SpendingCategory category;

  /// Negative for money going out.
  final Money amount;
  final DateTime date;

  bool get isIncoming => !amount.isNegative;

  /// Transfers show a person avatar, everything else a category icon.
  bool get involvesPerson =>
      kind == TransactionKind.transferOut || kind == TransactionKind.transferIn;
}
