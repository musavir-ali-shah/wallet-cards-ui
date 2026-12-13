import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/data/mock_wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';

void main() {
  final now = DateTime(2026, 12, 9, 18);
  late MockWalletRepository repository;

  setUp(() {
    repository = MockWalletRepository(latency: Duration.zero, clock: () => now);
  });

  test('returns one card per supported currency', () async {
    final cards = await repository.fetchCards();
    expect(
      cards.map((card) => card.balance.currency),
      unorderedEquals(Currency.values),
    );
  });

  test('card numbers are 16 digits and mask all but the last four', () async {
    final card = (await repository.fetchCards()).first;
    expect(card.number, matches(RegExp(r'^\d{16}$')));
    expect(card.maskedNumber, '•••• •••• •••• ${card.last4}');
    expect(card.groupedNumber.split(' '), hasLength(4));
  });

  test('recent transactions are newest first and respect the limit', () async {
    final transactions = await repository.fetchRecentTransactions(limit: 5);
    expect(transactions, hasLength(5));
    for (var i = 1; i < transactions.length; i++) {
      expect(transactions[i - 1].date.isAfter(transactions[i].date), isTrue);
    }
    expect(transactions.every((t) => !t.date.isAfter(now)), isTrue);
  });

  test('outgoing transfers are negative, incoming positive', () async {
    final transactions = await repository.fetchRecentTransactions(limit: 20);
    for (final transaction in transactions) {
      expect(transaction.isIncoming, !transaction.amount.isNegative);
    }
  });

  group('sendMoney', () {
    const recipient = Contact(
      id: 'c-test',
      name: 'Test Person',
      accountNumber: '0000 0000 0000 0000',
    );

    test('takes the amount off the card and records the transfer', () async {
      final receipt = await repository.sendMoney(
        cardId: 'card-usd',
        recipient: recipient,
        amount: Money.major(100, Currency.usd),
        note: '  Lunch  ',
      );

      expect(receipt.newBalance, Money.major(3320.18, Currency.usd));
      expect(receipt.note, 'Lunch');
      expect(receipt.transactionId, matches(RegExp(r'^TX-[0-9A-Z]{8}$')));

      final card = (await repository.fetchCards()).firstWhere(
        (card) => card.id == 'card-usd',
      );
      expect(card.balance, receipt.newBalance);
      expect(card.spentThisMonth, Money.major(4410.75, Currency.usd));

      final latest = (await repository.fetchRecentTransactions()).first;
      expect(latest.id, receipt.transactionId);
      expect(latest.counterparty, 'Test Person');
      expect(latest.amount, Money.major(-100, Currency.usd));
    });

    test('refuses more than the balance and changes nothing', () async {
      await expectLater(
        repository.sendMoney(
          cardId: 'card-usd',
          recipient: recipient,
          amount: Money.major(5000, Currency.usd),
        ),
        throwsA(
          isA<TransferException>().having(
            (error) => error.reason,
            'reason',
            TransferFailure.insufficientFunds,
          ),
        ),
      );
      final card = (await repository.fetchCards()).firstWhere(
        (card) => card.id == 'card-usd',
      );
      expect(card.balance, Money.major(3420.18, Currency.usd));
    });

    test('refuses a frozen card and a wrong currency', () async {
      await repository.updateCardControls(
        'card-aed',
        const CardControls(frozen: true),
      );
      expect(
        () => repository.sendMoney(
          cardId: 'card-aed',
          recipient: recipient,
          amount: Money.major(10, Currency.aed),
        ),
        throwsA(isA<TransferException>()),
      );
      expect(
        () => repository.sendMoney(
          cardId: 'card-pkr',
          recipient: recipient,
          amount: Money.major(10, Currency.usd),
        ),
        throwsA(isA<TransferException>()),
      );
    });
  });
}
