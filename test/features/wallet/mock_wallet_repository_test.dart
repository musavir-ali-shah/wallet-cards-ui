import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/data/mock_wallet_repository.dart';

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
}
