import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wallet_cards_ui/features/wallet/data/mock_wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/user_profile.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_transaction.dart';

/// Swap this override in tests (or for a real API) without touching the UI.
final walletRepositoryProvider = Provider<WalletRepository>(
  (ref) => MockWalletRepository(),
);

// One provider per section, so each section loads, fails and rebuilds
// on its own.
final profileProvider = FutureProvider<UserProfile>(
  (ref) => ref.watch(walletRepositoryProvider).fetchProfile(),
);

final cardsProvider = FutureProvider<List<PaymentCard>>(
  (ref) => ref.watch(walletRepositoryProvider).fetchCards(),
);

final contactsProvider = FutureProvider<List<Contact>>(
  (ref) => ref.watch(walletRepositoryProvider).fetchContacts(),
);

final recentTransactionsProvider = FutureProvider<List<WalletTransaction>>(
  (ref) => ref.watch(walletRepositoryProvider).fetchRecentTransactions(),
);
