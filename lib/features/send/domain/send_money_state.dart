import 'package:flutter/foundation.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';

enum SendStatus { editing, sending, failed, sent }

/// Why an amount cannot be sent from a card. [empty] is not shown as an
/// error; it only keeps the Continue button disabled.
enum AmountIssue { empty, cardFrozen, exceedsBalance }

/// Pure rule, no Flutter or Riverpod, so it is easy to unit test and the
/// screen, the controller and the summary panel all agree on it.
AmountIssue? checkAmount(Money? amount, PaymentCard card) {
  if (amount == null || amount.minorUnits <= 0) return AmountIssue.empty;
  if (card.controls.frozen) return AmountIssue.cardFrozen;
  if (amount.compareTo(card.balance) > 0) return AmountIssue.exceedsBalance;
  return null;
}

/// The card the money comes from: the one the user picked, or else the
/// first card that isn't frozen.
PaymentCard? resolveSendCard(List<PaymentCard> cards, String? cardId) {
  if (cards.isEmpty) return null;
  for (final card in cards) {
    if (card.id == cardId) return card;
  }
  return cards.firstWhere(
    (card) => !card.controls.frozen,
    orElse: () => cards.first,
  );
}

/// Everything the user has chosen so far in the Send money flow.
@immutable
class SendMoneyState {
  const SendMoneyState({
    this.cardId,
    this.contactId,
    this.amountMinorUnits = 0,
    this.note = '',
    this.status = SendStatus.editing,
    this.failure,
    this.receipt,
  });

  /// Null until the user picks a card; the screens then show a default.
  final String? cardId;
  final String? contactId;

  /// All supported currencies have 100 minor units, so the amount can be
  /// kept as minor units and stays correct if the user switches card.
  final int amountMinorUnits;
  final String note;
  final SendStatus status;

  /// Set only when [status] is [SendStatus.failed]; null there means an
  /// unexpected error (e.g. no connection).
  final TransferFailure? failure;
  final TransferReceipt? receipt;

  bool get isSending => status == SendStatus.sending;

  /// [failure] is not carried over on purpose: any change clears the last
  /// error.
  SendMoneyState copyWith({
    String? cardId,
    String? contactId,
    int? amountMinorUnits,
    String? note,
    SendStatus? status,
    TransferFailure? failure,
    TransferReceipt? receipt,
  }) {
    return SendMoneyState(
      cardId: cardId ?? this.cardId,
      contactId: contactId ?? this.contactId,
      amountMinorUnits: amountMinorUnits ?? this.amountMinorUnits,
      note: note ?? this.note,
      status: status ?? this.status,
      failure: failure,
      receipt: receipt ?? this.receipt,
    );
  }
}
