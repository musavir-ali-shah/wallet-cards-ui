import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';

/// Loads the cards and saves changes to their controls.
class CardsController extends AsyncNotifier<List<PaymentCard>> {
  @override
  Future<List<PaymentCard>> build() =>
      ref.watch(walletRepositoryProvider).fetchCards();

  /// Optimistic update: the switch moves at once, then the change is saved.
  /// If saving fails the old value comes back and this returns false, so the
  /// UI can tell the user.
  Future<bool> updateControls(String cardId, CardControls controls) async {
    final cards = state.value;
    if (cards == null) return false;
    final previous = cards.firstWhere((card) => card.id == cardId).controls;
    _replaceControls(cardId, controls);

    try {
      final saved = await ref
          .read(walletRepositoryProvider)
          .updateCardControls(cardId, controls);
      if (ref.mounted) _replaceControls(cardId, saved.controls);
      return true;
    } on Object {
      // Roll back only if nothing newer was set while this save was running.
      if (ref.mounted && _controlsOf(cardId) == controls) {
        _replaceControls(cardId, previous);
      }
      return false;
    }
  }

  CardControls? _controlsOf(String cardId) {
    for (final card in state.value ?? const <PaymentCard>[]) {
      if (card.id == cardId) return card.controls;
    }
    return null;
  }

  void _replaceControls(String cardId, CardControls controls) {
    final cards = state.value;
    if (cards == null) return;
    state = AsyncData([
      for (final card in cards)
        if (card.id == cardId) card.copyWith(controls: controls) else card,
    ]);
  }
}

/// Which card is at the front of the deck. Null means "the first card".
class SelectedCardController extends Notifier<String?> {
  @override
  String? build() => null;

  // A method, not a setter, so the deck can take it as a callback
  // (`onSelect: controller.select`).
  // ignore: use_setters_to_change_properties
  void select(String cardId) => state = cardId;

  /// Moves [delta] cards forward (or back, if negative), wrapping around.
  void cycle(int delta) {
    final cards = ref.read(cardsProvider).value;
    if (cards == null || cards.length < 2) return;
    final current = cards.indexWhere((card) => card.id == state);
    final from = current == -1 ? 0 : current;
    state = cards[(from + delta) % cards.length].id;
  }
}

final selectedCardIdProvider =
    NotifierProvider<SelectedCardController, String?>(
      SelectedCardController.new,
    );

/// The cards in deck order: the selected card first, then the ones after it,
/// wrapping around. So the card right behind the front one is always "next".
final cardDeckProvider = Provider<AsyncValue<List<PaymentCard>>>((ref) {
  final selectedId = ref.watch(selectedCardIdProvider);
  return ref.watch(cardsProvider).whenData((cards) {
    final start = cards.indexWhere((card) => card.id == selectedId);
    if (start <= 0) return cards;
    return [...cards.sublist(start), ...cards.sublist(0, start)];
  });
});

/// The card at the front of the deck, or null when there are no cards.
final selectedCardProvider = Provider<AsyncValue<PaymentCard?>>(
  (ref) => ref
      .watch(cardDeckProvider)
      .whenData((deck) => deck.isEmpty ? null : deck.first),
);
