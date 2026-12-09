import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

enum Currency {
  pkr(code: 'PKR', symbol: 'Rs', symbolHasSpace: true),
  aed(code: 'AED', symbol: 'AED', symbolHasSpace: true),
  usd(code: 'USD', symbol: r'$', symbolHasSpace: false);

  Currency({
    required this.code,
    required this.symbol,
    required this.symbolHasSpace,
  });

  final String code;
  final String symbol;
  final bool symbolHasSpace;

  /// All three currencies use 2 decimal places (paisa, fils, cents).
  int get minorUnitsPerMajor => 100;
}

/// The pieces of a formatted amount, so the UI can dim the decimals
/// (e.g. "Rs 248,560" + ".40").
@immutable
class MoneyParts {
  const MoneyParts({required this.leading, required this.fraction});

  /// Sign, symbol and whole part: "-$1,230".
  final String leading;

  /// Decimal separator and fraction: ".40".
  final String fraction;

  @override
  String toString() => '$leading$fraction';
}

/// An amount stored as integer minor units, never as a double, so values like
/// 0.1 + 0.2 don't produce rounding errors.
@immutable
class Money implements Comparable<Money> {
  const Money(this.minorUnits, this.currency);

  factory Money.major(num amount, Currency currency) =>
      Money((amount * currency.minorUnitsPerMajor).round(), currency);

  final int minorUnits;
  final Currency currency;

  static final _grouping = NumberFormat('#,##0', 'en_US');

  bool get isNegative => minorUnits < 0;

  double get majorValue => minorUnits / currency.minorUnitsPerMajor;

  Money operator +(Money other) {
    _assertSameCurrency(other);
    return Money(minorUnits + other.minorUnits, currency);
  }

  Money operator -(Money other) {
    _assertSameCurrency(other);
    return Money(minorUnits - other.minorUnits, currency);
  }

  Money operator -() => Money(-minorUnits, currency);

  Money abs() => Money(minorUnits.abs(), currency);

  /// Latin digits are used in every locale, as most banking apps in Pakistan
  /// and the UAE do.
  MoneyParts parts({bool showPlus = false}) {
    final absolute = minorUnits.abs();
    final whole = absolute ~/ currency.minorUnitsPerMajor;
    final fraction = absolute % currency.minorUnitsPerMajor;
    final sign = isNegative ? '-' : (showPlus && minorUnits > 0 ? '+' : '');
    final space = currency.symbolHasSpace ? ' ' : '';
    return MoneyParts(
      leading: '$sign${currency.symbol}$space${_grouping.format(whole)}',
      fraction: '.${fraction.toString().padLeft(2, '0')}',
    );
  }

  String format({bool showPlus = false}) =>
      parts(showPlus: showPlus).toString();

  void _assertSameCurrency(Money other) {
    if (other.currency != currency) {
      throw ArgumentError(
        'Cannot combine ${currency.code} with ${other.currency.code}',
      );
    }
  }

  @override
  int compareTo(Money other) {
    _assertSameCurrency(other);
    return minorUnits.compareTo(other.minorUnits);
  }

  @override
  bool operator ==(Object other) =>
      other is Money &&
      other.minorUnits == minorUnits &&
      other.currency == currency;

  @override
  int get hashCode => Object.hash(minorUnits, currency);

  @override
  String toString() => '${currency.code} ${format()}';
}
