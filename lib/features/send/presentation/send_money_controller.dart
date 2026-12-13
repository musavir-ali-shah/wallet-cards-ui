import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/send/domain/send_money_state.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';

/// Holds the transfer while the user moves through the Send money screens.
/// Auto-dispose: when the flow is closed the draft is thrown away, so the
/// next transfer always starts clean.
class SendMoneyController extends Notifier<SendMoneyState> {
  @override
  SendMoneyState build() => const SendMoneyState();

  void chooseCard(String cardId) =>
      state = state.copyWith(cardId: cardId, status: SendStatus.editing);

  void chooseContact(String contactId) =>
      state = state.copyWith(contactId: contactId, status: SendStatus.editing);

  void setAmount(int minorUnits) => state = state.copyWith(
    amountMinorUnits: minorUnits,
    status: SendStatus.editing,
  );

  void setNote(String note) =>
      state = state.copyWith(note: note, status: SendStatus.editing);

  /// Sends the transfer. Returns true when the money left the card, so the
  /// screen can move on to the receipt.
  Future<bool> send() async {
    if (state.isSending) return false;
    // Read from the base providers: the send* providers below depend on
    // this controller, so reading them here would be a circular dependency.
    final card = resolveSendCard(
      ref.read(cardsProvider).value ?? const [],
      state.cardId,
    );
    final recipient = _findContact(
      ref.read(contactsProvider).value ?? const [],
      state.contactId,
    );
    if (card == null || recipient == null) return false;
    final amount = Money(state.amountMinorUnits, card.balance.currency);
    if (checkAmount(amount, card) != null) return false;

    state = state.copyWith(cardId: card.id, status: SendStatus.sending);
    try {
      final receipt = await ref
          .read(walletRepositoryProvider)
          .sendMoney(
            cardId: card.id,
            recipient: recipient,
            amount: amount,
            note: state.note,
          );
      if (!ref.mounted) return false;
      state = state.copyWith(status: SendStatus.sent, receipt: receipt);
      // Balances and the recent list changed. Both keep showing their old
      // data while they reload, so Home doesn't flash a skeleton.
      ref
        ..invalidate(cardsProvider)
        ..invalidate(recentTransactionsProvider);
      return true;
    } on TransferException catch (error) {
      if (ref.mounted) {
        state = state.copyWith(
          status: SendStatus.failed,
          failure: error.reason,
        );
      }
      return false;
    } on Object {
      if (ref.mounted) state = state.copyWith(status: SendStatus.failed);
      return false;
    }
  }
}

Contact? _findContact(List<Contact> contacts, String? contactId) {
  for (final contact in contacts) {
    if (contact.id == contactId) return contact;
  }
  return null;
}

final NotifierProvider<SendMoneyController, SendMoneyState>
sendMoneyControllerProvider =
    NotifierProvider.autoDispose<SendMoneyController, SendMoneyState>(
      SendMoneyController.new,
    );

/// The card the money comes from: the one the user picked, or else the first
/// card that isn't frozen.
final Provider<AsyncValue<PaymentCard?>> sendCardProvider =
    Provider.autoDispose<AsyncValue<PaymentCard?>>((ref) {
      final cardId = ref.watch(
        sendMoneyControllerProvider.select((draft) => draft.cardId),
      );
      return ref
          .watch(cardsProvider)
          .whenData((cards) => resolveSendCard(cards, cardId));
    });

/// Null until a recipient is picked.
final Provider<AsyncValue<Contact?>> sendRecipientProvider =
    Provider.autoDispose<AsyncValue<Contact?>>((ref) {
      final contactId = ref.watch(
        sendMoneyControllerProvider.select((draft) => draft.contactId),
      );
      return ref
          .watch(contactsProvider)
          .whenData((contacts) => _findContact(contacts, contactId));
    });

/// The typed amount in the chosen card's currency; null when nothing valid
/// is typed yet.
final Provider<Money?> sendAmountProvider = Provider.autoDispose<Money?>((ref) {
  final minorUnits = ref.watch(
    sendMoneyControllerProvider.select((draft) => draft.amountMinorUnits),
  );
  final currency = ref.watch(
    sendCardProvider.select((card) => card.value?.balance.currency),
  );
  if (minorUnits <= 0 || currency == null) return null;
  return Money(minorUnits, currency);
});

/// Null when the amount can be sent.
final Provider<AmountIssue?> sendAmountIssueProvider =
    Provider.autoDispose<AmountIssue?>((ref) {
      final card = ref.watch(sendCardProvider).value;
      if (card == null) return AmountIssue.empty;
      return checkAmount(ref.watch(sendAmountProvider), card);
    });

/// True when every step is filled in and the amount is valid.
final Provider<bool> canReviewTransferProvider = Provider.autoDispose<bool>((
  ref,
) {
  final hasRecipient = ref.watch(
    sendRecipientProvider.select((contact) => contact.value != null),
  );
  return hasRecipient && ref.watch(sendAmountIssueProvider) == null;
});
