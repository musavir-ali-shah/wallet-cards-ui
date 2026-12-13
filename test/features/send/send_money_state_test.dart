import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/send/domain/send_money_state.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';

void main() {
  final card = PaymentCard(
    id: 'card',
    bankName: 'Test Bank',
    network: CardNetwork.visa,
    number: '4000000000000002',
    holderName: 'TEST',
    expiry: '01/30',
    cvv: '123',
    balance: Money.major(500, Currency.usd),
    skin: CardSkin.olive,
    monthlyLimit: Money.major(1000, Currency.usd),
    spentThisMonth: Money.major(0, Currency.usd),
  );

  group('checkAmount', () {
    test('nothing or zero typed is empty, not an error', () {
      expect(checkAmount(null, card), AmountIssue.empty);
      expect(
        checkAmount(const Money(0, Currency.usd), card),
        AmountIssue.empty,
      );
    });

    test('accepts up to and including the whole balance', () {
      expect(checkAmount(Money.major(0.01, Currency.usd), card), isNull);
      expect(checkAmount(Money.major(500, Currency.usd), card), isNull);
    });

    test('one cent over the balance is refused', () {
      expect(
        checkAmount(Money.major(500.01, Currency.usd), card),
        AmountIssue.exceedsBalance,
      );
    });

    test('a frozen card cannot send anything', () {
      final frozen = card.copyWith(controls: const CardControls(frozen: true));
      expect(
        checkAmount(Money.major(10, Currency.usd), frozen),
        AmountIssue.cardFrozen,
      );
    });
  });

  test('any change clears the previous failure', () {
    const failed = SendMoneyState(
      status: SendStatus.failed,
      failure: TransferFailure.cardFrozen,
    );
    final edited = failed.copyWith(amountMinorUnits: 100);
    expect(edited.failure, isNull);
    expect(edited.amountMinorUnits, 100);
  });
}
