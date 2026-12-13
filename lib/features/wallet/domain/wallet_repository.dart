import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';
import 'package:wallet_cards_ui/features/wallet/domain/user_profile.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_transaction.dart';

/// What the UI needs from a wallet backend. The app ships with a mock
/// implementation; a real API client would implement the same interface.
abstract interface class WalletRepository {
  Future<UserProfile> fetchProfile();

  Future<List<PaymentCard>> fetchCards();

  /// Saves new controls for one card and returns the updated card.
  Future<PaymentCard> updateCardControls(String cardId, CardControls controls);

  Future<List<Contact>> fetchContacts();

  /// Newest first.
  Future<List<WalletTransaction>> fetchRecentTransactions({int limit = 6});

  /// Moves [amount] from a card to a contact. Throws [TransferException]
  /// when the backend refuses it; nothing changes in that case.
  Future<TransferReceipt> sendMoney({
    required String cardId,
    required Contact recipient,
    required Money amount,
    String note = '',
  });
}
