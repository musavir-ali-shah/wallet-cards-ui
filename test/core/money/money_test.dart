import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_cards_ui/core/money/money.dart';

void main() {
  group('Money', () {
    test('stores major amounts as integer minor units', () {
      expect(Money.major(248560.40, Currency.pkr).minorUnits, 24856040);
      expect(Money.major(0.1, Currency.usd).minorUnits, 10);
    });

    test('adds without floating point drift', () {
      final sum =
          Money.major(0.1, Currency.usd) + Money.major(0.2, Currency.usd);
      expect(sum, Money.major(0.3, Currency.usd));
    });

    test('splits into leading part and dimmable fraction', () {
      final parts = Money.major(98230.02, Currency.usd).parts();
      expect(parts.leading, r'$98,230');
      expect(parts.fraction, '.02');
    });

    test('puts a space after word-like symbols', () {
      expect(Money.major(1500, Currency.pkr).format(), 'Rs 1,500.00');
      expect(Money.major(38.5, Currency.aed).format(), 'AED 38.50');
    });

    test('shows minus for negatives and plus only when asked', () {
      expect(Money.major(-230, Currency.usd).format(), r'-$230.00');
      expect(Money.major(230, Currency.usd).format(), r'$230.00');
      expect(
        Money.major(230, Currency.usd).format(showPlus: true),
        r'+$230.00',
      );
    });

    test('refuses to combine different currencies', () {
      expect(
        () => Money.major(1, Currency.usd) + Money.major(1, Currency.aed),
        throwsArgumentError,
      );
    });
  });

  group('Money.tryParse', () {
    test('reads whole and decimal amounts exactly', () {
      expect(
        Money.tryParse('1,250', Currency.pkr),
        const Money(125000, Currency.pkr),
      );
      expect(
        Money.tryParse('0.29', Currency.usd),
        const Money(29, Currency.usd),
      );
      expect(
        Money.tryParse('12.5', Currency.aed),
        const Money(1250, Currency.aed),
      );
      expect(
        Money.tryParse('7.', Currency.usd),
        const Money(700, Currency.usd),
      );
    });

    test('rejects empty, negative and over-precise input', () {
      for (final input in ['', '-5', '1.234', 'abc', '.5', '1.2.3']) {
        expect(Money.tryParse(input, Currency.usd), isNull, reason: input);
      }
    });
  });
}
