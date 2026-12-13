import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';
import 'package:wallet_cards_ui/features/wallet/domain/user_profile.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_transaction.dart';

/// In-memory data with a small fake delay, so loading skeletons are visible
/// the same way they would be with a real network call.
class MockWalletRepository implements WalletRepository {
  MockWalletRepository({
    this.latency = const Duration(milliseconds: 600),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final Duration latency;
  final DateTime Function() _clock;

  static const _profile = UserProfile(fullName: 'Zara Ahmed');

  static final _seedCards = <PaymentCard>[
    PaymentCard(
      id: 'card-pkr',
      bankName: 'Meezan Bank',
      network: CardNetwork.visa,
      number: '4532781290123456',
      holderName: 'ZARA AHMED',
      expiry: '11/29',
      cvv: '482',
      balance: Money.major(248560.40, Currency.pkr),
      skin: CardSkin.olive,
      monthlyLimit: Money.major(300000, Currency.pkr),
      spentThisMonth: Money.major(112400, Currency.pkr),
    ),
    PaymentCard(
      id: 'card-aed',
      bankName: 'Emirates NBD',
      network: CardNetwork.mastercard,
      number: '5412750034568821',
      holderName: 'ZARA AHMED',
      expiry: '04/28',
      cvv: '915',
      balance: Money.major(12840.75, Currency.aed),
      skin: CardSkin.teal,
      monthlyLimit: Money.major(20000, Currency.aed),
      spentThisMonth: Money.major(6215.40, Currency.aed),
    ),
    PaymentCard(
      id: 'card-usd',
      bankName: 'Payoneer',
      network: CardNetwork.mastercard,
      number: '5168440012907714',
      holderName: 'ZARA AHMED',
      expiry: '08/30',
      cvv: '207',
      balance: Money.major(3420.18, Currency.usd),
      skin: CardSkin.graphite,
      monthlyLimit: Money.major(5000, Currency.usd),
      spentThisMonth: Money.major(4310.75, Currency.usd),
      controls: const CardControls(contactless: false),
    ),
  ];

  /// A copy per instance, so control changes last for one app run (or one
  /// test) and never leak into the next.
  late final List<PaymentCard> _cards = [..._seedCards];

  static const _contacts = <Contact>[
    Contact(
      id: 'c-hamza',
      name: 'Hamza Siddiqui',
      accountNumber: '4141 2905 3939 0912',
    ),
    Contact(
      id: 'c-ayesha',
      name: 'Ayesha Khan',
      accountNumber: '3728 1727 8923 6728',
    ),
    Contact(
      id: 'c-omar',
      name: 'Omar Farooq',
      accountNumber: '4000 2345 6789 1020',
    ),
    Contact(
      id: 'c-fatima',
      name: 'Fatima Noor',
      accountNumber: '5299 2910 8475 2389',
    ),
    Contact(
      id: 'c-bilal',
      name: 'Bilal Rehman',
      accountNumber: '6034 7777 8888 9999',
    ),
    Contact(
      id: 'c-sara',
      name: 'Sara Yousuf',
      accountNumber: '4111 2020 3030 4545',
    ),
  ];

  /// Transfers made during this app run, newest last.
  final List<WalletTransaction> _sentTransfers = [];

  List<WalletTransaction> _transactions() {
    final now = _clock();
    DateTime ago({int days = 0, int hours = 0}) =>
        now.subtract(Duration(days: days, hours: hours));
    return [
      WalletTransaction(
        id: 't1',
        kind: TransactionKind.transferOut,
        counterparty: 'Hamza Siddiqui',
        category: SpendingCategory.transfer,
        amount: Money.major(-15000, Currency.pkr),
        date: ago(hours: 2),
      ),
      WalletTransaction(
        id: 't2',
        kind: TransactionKind.payment,
        counterparty: 'Careem',
        category: SpendingCategory.transport,
        amount: Money.major(-38.50, Currency.aed),
        date: ago(hours: 7),
      ),
      WalletTransaction(
        id: 't3',
        kind: TransactionKind.transferIn,
        counterparty: 'Ayesha Khan',
        category: SpendingCategory.income,
        amount: Money.major(250, Currency.usd),
        date: ago(days: 1, hours: 3),
      ),
      WalletTransaction(
        id: 't4',
        kind: TransactionKind.payment,
        counterparty: 'K-Electric',
        category: SpendingCategory.bills,
        amount: Money.major(-8420, Currency.pkr),
        date: ago(days: 2),
      ),
      WalletTransaction(
        id: 't5',
        kind: TransactionKind.payment,
        counterparty: 'Noon',
        category: SpendingCategory.shopping,
        amount: Money.major(-214.90, Currency.aed),
        date: ago(days: 3, hours: 5),
      ),
      WalletTransaction(
        id: 't6',
        kind: TransactionKind.payment,
        counterparty: 'Spotify',
        category: SpendingCategory.entertainment,
        amount: Money.major(-5.99, Currency.usd),
        date: ago(days: 4),
      ),
      WalletTransaction(
        id: 't7',
        kind: TransactionKind.topUp,
        counterparty: 'Payoneer',
        category: SpendingCategory.income,
        amount: Money.major(1200, Currency.usd),
        date: ago(days: 6),
      ),
      WalletTransaction(
        id: 't8',
        kind: TransactionKind.payment,
        counterparty: 'Kolachi',
        category: SpendingCategory.food,
        amount: Money.major(-6750, Currency.pkr),
        date: ago(days: 7, hours: 2),
      ),
    ];
  }

  @override
  Future<UserProfile> fetchProfile() async {
    await Future<void>.delayed(latency);
    return _profile;
  }

  @override
  Future<List<PaymentCard>> fetchCards() async {
    await Future<void>.delayed(latency);
    return List.unmodifiable(_cards);
  }

  @override
  Future<PaymentCard> updateCardControls(
    String cardId,
    CardControls controls,
  ) async {
    await Future<void>.delayed(latency);
    final index = _cards.indexWhere((card) => card.id == cardId);
    if (index == -1) {
      throw ArgumentError.value(cardId, 'cardId', 'No card with this id');
    }
    final updated = _cards[index].copyWith(controls: controls);
    _cards[index] = updated;
    return updated;
  }

  @override
  Future<List<Contact>> fetchContacts() async {
    await Future<void>.delayed(latency);
    return List.unmodifiable(_contacts);
  }

  @override
  Future<List<WalletTransaction>> fetchRecentTransactions({
    int limit = 6,
  }) async {
    await Future<void>.delayed(latency);
    final sorted = [..._transactions(), ..._sentTransfers]
      ..sort((a, b) => b.date.compareTo(a.date));
    return List.unmodifiable(sorted.take(limit));
  }

  @override
  Future<TransferReceipt> sendMoney({
    required String cardId,
    required Contact recipient,
    required Money amount,
    String note = '',
  }) async {
    await Future<void>.delayed(latency);
    final index = _cards.indexWhere((card) => card.id == cardId);
    if (index == -1) {
      throw ArgumentError.value(cardId, 'cardId', 'No card with this id');
    }
    final card = _cards[index];
    // The same checks a real backend would make; the UI checks first, but
    // the server must never trust the client.
    if (amount.minorUnits <= 0 || amount.currency != card.balance.currency) {
      throw const TransferException(TransferFailure.invalidAmount);
    }
    if (card.controls.frozen) {
      throw const TransferException(TransferFailure.cardFrozen);
    }
    if (amount.compareTo(card.balance) > 0) {
      throw const TransferException(TransferFailure.insufficientFunds);
    }

    final now = _clock();
    final updated = card.copyWith(
      balance: card.balance - amount,
      spentThisMonth: card.spentThisMonth + amount,
    );
    _cards[index] = updated;

    final transactionId = _nextTransactionId(now);
    _sentTransfers.add(
      WalletTransaction(
        id: transactionId,
        kind: TransactionKind.transferOut,
        counterparty: recipient.name,
        category: SpendingCategory.transfer,
        amount: -amount,
        date: now,
      ),
    );
    return TransferReceipt(
      transactionId: transactionId,
      cardId: cardId,
      recipient: recipient,
      amount: amount,
      newBalance: updated.balance,
      date: now,
      note: note.trim(),
    );
  }

  /// "TX-" plus 8 characters, unique within one app run.
  String _nextTransactionId(DateTime now) {
    final seed = now.millisecondsSinceEpoch + _sentTransfers.length;
    final code = seed.toRadixString(36).toUpperCase().padLeft(8, '0');
    return 'TX-${code.substring(code.length - 8)}';
  }
}
