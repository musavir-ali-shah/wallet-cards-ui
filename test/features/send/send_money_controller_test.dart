import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/send/domain/send_money_state.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/wallet/data/mock_wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';

/// Loads normally but every transfer fails, as if the network dropped.
class _OfflineRepository extends MockWalletRepository {
  _OfflineRepository() : super(latency: Duration.zero);

  @override
  Future<TransferReceipt> sendMoney({
    required String cardId,
    required Contact recipient,
    required Money amount,
    String note = '',
  }) async {
    throw Exception('offline');
  }
}

void main() {
  late ProviderContainer container;

  Future<void> setUpWith(MockWalletRepository repository) async {
    container = ProviderContainer(
      overrides: [walletRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    // The draft is auto-dispose: keep it alive the way an open screen would.
    container
      ..listen(sendMoneyControllerProvider, (_, _) {})
      ..listen(sendCardProvider, (_, _) {})
      ..listen(sendRecipientProvider, (_, _) {});
    await container.read(cardsProvider.future);
    await container.read(contactsProvider.future);
  }

  SendMoneyController controller() =>
      container.read(sendMoneyControllerProvider.notifier);

  test('defaults to the first card that is not frozen', () async {
    await setUpWith(MockWalletRepository(latency: Duration.zero));
    expect(container.read(sendCardProvider).value?.id, 'card-pkr');
  });

  test('can review only with a recipient and a valid amount', () async {
    await setUpWith(MockWalletRepository(latency: Duration.zero));
    controller()
      ..chooseCard('card-usd')
      ..setAmount(10000);
    expect(container.read(canReviewTransferProvider), isFalse);

    controller().chooseContact('c-hamza');
    expect(container.read(canReviewTransferProvider), isTrue);

    controller().setAmount(999999999);
    expect(container.read(sendAmountIssueProvider), AmountIssue.exceedsBalance);
    expect(container.read(canReviewTransferProvider), isFalse);
  });

  test('a successful send stores the receipt and refreshes balances', () async {
    await setUpWith(MockWalletRepository(latency: Duration.zero));
    controller()
      ..chooseCard('card-usd')
      ..chooseContact('c-hamza')
      ..setAmount(10000)
      ..setNote('Rent share');

    expect(await controller().send(), isTrue);

    final draft = container.read(sendMoneyControllerProvider);
    expect(draft.status, SendStatus.sent);
    expect(draft.receipt?.amount, Money.major(100, Currency.usd));
    expect(draft.receipt?.recipient.id, 'c-hamza');
    expect(draft.receipt?.note, 'Rent share');

    final cards = await container.read(cardsProvider.future);
    final usd = cards.firstWhere((card) => card.id == 'card-usd');
    expect(usd.balance, Money.major(3320.18, Currency.usd));
  });

  test('a failed send keeps the draft and nothing moves', () async {
    await setUpWith(_OfflineRepository());
    controller()
      ..chooseCard('card-usd')
      ..chooseContact('c-hamza')
      ..setAmount(10000);

    expect(await controller().send(), isFalse);

    final draft = container.read(sendMoneyControllerProvider);
    expect(draft.status, SendStatus.failed);
    expect(draft.failure, isNull);
    expect(draft.amountMinorUnits, 10000);
    expect(draft.receipt, isNull);

    // Editing after a failure clears it.
    controller().setAmount(5000);
    expect(
      container.read(sendMoneyControllerProvider).status,
      SendStatus.editing,
    );
  });

  test('does not send without a recipient', () async {
    await setUpWith(MockWalletRepository(latency: Duration.zero));
    controller()
      ..chooseCard('card-usd')
      ..setAmount(10000);
    expect(await controller().send(), isFalse);
    expect(
      container.read(sendMoneyControllerProvider).status,
      SendStatus.editing,
    );
  });
}
