import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_transaction.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Display text and icons for domain values, kept out of the domain layer
/// because they depend on Flutter and the current language.
extension SpendingCategoryPresentation on SpendingCategory {
  IconData get icon => switch (this) {
    SpendingCategory.transfer => LucideIcons.arrowUpRight,
    SpendingCategory.food => LucideIcons.utensils,
    SpendingCategory.transport => LucideIcons.car,
    SpendingCategory.shopping => LucideIcons.shoppingBag,
    SpendingCategory.bills => LucideIcons.zap,
    SpendingCategory.entertainment => LucideIcons.music,
    SpendingCategory.income => LucideIcons.arrowDownLeft,
  };

  String label(AppLocalizations l10n) => switch (this) {
    SpendingCategory.transfer => l10n.categoryTransfer,
    SpendingCategory.food => l10n.categoryFood,
    SpendingCategory.transport => l10n.categoryTransport,
    SpendingCategory.shopping => l10n.categoryShopping,
    SpendingCategory.bills => l10n.categoryBills,
    SpendingCategory.entertainment => l10n.categoryEntertainment,
    SpendingCategory.income => l10n.categoryIncome,
  };
}

extension WalletTransactionPresentation on WalletTransaction {
  String title(AppLocalizations l10n) => switch (kind) {
    TransactionKind.transferOut => l10n.transferTo(counterparty),
    TransactionKind.transferIn => l10n.receivedFrom(counterparty),
    TransactionKind.topUp => l10n.topUpFrom(counterparty),
    TransactionKind.payment => counterparty,
  };
}
