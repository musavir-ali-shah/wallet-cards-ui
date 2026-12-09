import 'package:flutter/foundation.dart';

/// Security switches the owner can change for one card.
@immutable
class CardControls {
  const CardControls({
    this.frozen = false,
    this.onlinePayments = true,
    this.contactless = true,
  });

  /// A frozen card declines every payment until it is unfrozen.
  final bool frozen;
  final bool onlinePayments;
  final bool contactless;

  CardControls copyWith({
    bool? frozen,
    bool? onlinePayments,
    bool? contactless,
  }) {
    return CardControls(
      frozen: frozen ?? this.frozen,
      onlinePayments: onlinePayments ?? this.onlinePayments,
      contactless: contactless ?? this.contactless,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is CardControls &&
      other.frozen == frozen &&
      other.onlinePayments == onlinePayments &&
      other.contactless == contactless;

  @override
  int get hashCode => Object.hash(frozen, onlinePayments, contactless);
}
