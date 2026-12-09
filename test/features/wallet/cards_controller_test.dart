import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_cards_ui/features/wallet/data/mock_wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/cards_controller.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';

/// Loads normally but cannot save, to test the rollback.
class _ReadOnlyRepository extends MockWalletRepository {
  _ReadOnlyRepository() : super(latency: Duration.zero);

  @override
  Future<PaymentCard> updateCardControls(
    String cardId,
    CardControls controls,
  ) async {
    throw Exception('offline');
  }
}

void main() {
  ProviderContainer containerWith(MockWalletRepository repository) {
    final container = ProviderContainer(
      overrides: [walletRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    return container;
  }

  CardControls controlsOf(ProviderContainer container, String cardId) =>
      container
          .read(cardsProvider)
          .requireValue
          .firstWhere((card) => card.id == cardId)
          .controls;

  group('CardsController.updateControls', () {
    test('shows the change at once, then keeps the saved value', () async {
      final repository = MockWalletRepository(
        latency: const Duration(milliseconds: 20),
      );
      final container = containerWith(repository);
      await container.read(cardsProvider.future);

      final saving = container
          .read(cardsProvider.notifier)
          .updateControls('card-pkr', const CardControls(frozen: true));

      // Optimistic: already frozen before the save has finished.
      expect(controlsOf(container, 'card-pkr').frozen, isTrue);
      expect(await saving, isTrue);
      expect(controlsOf(container, 'card-pkr').frozen, isTrue);

      final stored = await repository.fetchCards();
      expect(stored.first.controls.frozen, isTrue);
    });

    test('rolls back and reports failure when saving fails', () async {
      final container = containerWith(_ReadOnlyRepository());
      await container.read(cardsProvider.future);
      final before = controlsOf(container, 'card-aed');

      final saved = await container
          .read(cardsProvider.notifier)
          .updateControls('card-aed', before.copyWith(onlinePayments: false));

      expect(saved, isFalse);
      expect(controlsOf(container, 'card-aed'), before);
    });

    test('only the changed card is touched', () async {
      final container = containerWith(
        MockWalletRepository(latency: Duration.zero),
      );
      await container.read(cardsProvider.future);
      final usdBefore = controlsOf(container, 'card-usd');

      await container
          .read(cardsProvider.notifier)
          .updateControls('card-pkr', const CardControls(contactless: false));

      expect(controlsOf(container, 'card-usd'), usdBefore);
    });
  });

  group('card selection', () {
    late ProviderContainer container;

    List<String> deckIds() => [
      for (final card in container.read(cardDeckProvider).requireValue) card.id,
    ];

    setUp(() async {
      container = containerWith(MockWalletRepository(latency: Duration.zero));
      await container.read(cardsProvider.future);
    });

    test('starts with the first card in front', () {
      expect(container.read(selectedCardProvider).requireValue?.id, 'card-pkr');
      expect(deckIds(), ['card-pkr', 'card-aed', 'card-usd']);
    });

    test('selecting a card rotates the deck so it is in front', () {
      container.read(selectedCardIdProvider.notifier).select('card-usd');
      expect(deckIds(), ['card-usd', 'card-pkr', 'card-aed']);
      expect(container.read(selectedCardProvider).requireValue?.id, 'card-usd');
    });

    test('cycle wraps around in both directions', () {
      final selection = container.read(selectedCardIdProvider.notifier)
        ..cycle(-1);
      expect(container.read(selectedCardIdProvider), 'card-usd');

      selection.cycle(1);
      expect(container.read(selectedCardIdProvider), 'card-pkr');
    });
  });

  test('limitUsed and remainingLimit never go out of range', () async {
    final cards = await MockWalletRepository(latency: Duration.zero)
        .fetchCards();
    for (final card in cards) {
      expect(card.limitUsed, inInclusiveRange(0, 1));
      expect(card.remainingLimit.isNegative, isFalse);
    }
  });
}
