import 'package:flutter/foundation.dart';
import 'package:wallet_cards_ui/core/money/money.dart';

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

  String get last4 => number.substring(number.length - 4);

  /// "1234 5678 9012 3456".
  String get groupedNumber =>
      [for (var i = 0; i < number.length; i += 4) number.substring(i, i + 4)]
          .join(' ');

  /// "•••• •••• •••• 3456".
  String get maskedNumber => '•••• •••• •••• $last4';
}
