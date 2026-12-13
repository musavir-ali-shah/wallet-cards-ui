import 'package:flutter/foundation.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';

enum CardNetwork { visa, mastercard }

/// Visual variant of the card face, one per currency in the mock data.
enum CardSkin { olive, teal, graphite }

@immutable
class PaymentCard {
  const PaymentCard({
    required this.id,
    required this.bankName,
    required this.network,
    required this.number,
    required this.holderName,
    required this.expiry,
    required this.cvv,
    required this.balance,
    required this.skin,
    required this.monthlyLimit,
    required this.spentThisMonth,
    this.controls = const CardControls(),
  });

  final String id;
  final String bankName;
  final CardNetwork network;

  /// 16 digits, no spaces.
  final String number;
  final String holderName;

  /// "MM/YY".
  final String expiry;
  final String cvv;
  final Money balance;
  final CardSkin skin;

  /// Most the card may spend in one calendar month.
  final Money monthlyLimit;
  final Money spentThisMonth;
  final CardControls controls;

  /// 0.0–1.0: how much of the monthly limit is already spent.
  double get limitUsed {
    if (monthlyLimit.minorUnits <= 0) return 0;
    return (spentThisMonth.minorUnits / monthlyLimit.minorUnits).clamp(0, 1);
  }

  /// What can still be spent this month; never below zero.
  Money get remainingLimit {
    final remaining = monthlyLimit - spentThisMonth;
    return remaining.isNegative ? Money(0, monthlyLimit.currency) : remaining;
  }

  PaymentCard copyWith({
    Money? balance,
    Money? spentThisMonth,
    CardControls? controls,
  }) {
    return PaymentCard(
      id: id,
      bankName: bankName,
      network: network,
      number: number,
      holderName: holderName,
      expiry: expiry,
      cvv: cvv,
      balance: balance ?? this.balance,
      skin: skin,
      monthlyLimit: monthlyLimit,
      spentThisMonth: spentThisMonth ?? this.spentThisMonth,
      controls: controls ?? this.controls,
    );
  }

  String get last4 => number.substring(number.length - 4);

  /// "1234 5678 9012 3456".
  String get groupedNumber =>
      [for (var i = 0; i < number.length; i += 4) number.substring(i, i + 4)]
          .join(' ');

  /// "•••• •••• •••• 3456".
  String get maskedNumber => '•••• •••• •••• $last4';
}
