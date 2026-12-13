import 'package:flutter/foundation.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';

/// Why the backend refused a transfer.
enum TransferFailure { insufficientFunds, cardFrozen, invalidAmount }

class TransferException implements Exception {
  const TransferException(this.reason);

  final TransferFailure reason;

  @override
  String toString() => 'TransferException(${reason.name})';
}

/// What the backend returns after a successful transfer.
@immutable
class TransferReceipt {
  const TransferReceipt({
    required this.transactionId,
    required this.cardId,
    required this.recipient,
    required this.amount,
    required this.newBalance,
    required this.date,
    this.note = '',
  });

  final String transactionId;
  final String cardId;
  final Contact recipient;
  final Money amount;

  /// The card's balance after the money left it.
  final Money newBalance;
  final DateTime date;
  final String note;
}
