import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/transaction_tile.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_transaction.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

class RecentTransactionsSection extends ConsumerWidget {
  const RecentTransactionsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final transactions = ref.watch(recentTransactionsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.recentTransactions,
          actionLabel: l10n.seeAll,
          onAction: () => context.go(AppRoutes.statistics),
        ),
        const SizedBox(height: Spacing.xs),
        transactions.when(
          data: (list) => list.isEmpty
              ? SectionSurface(
                  child: StateMessage(
                    icon: LucideIcons.inbox,
                    title: l10n.noTransactionsTitle,
                    message: l10n.noTransactionsMessage,
                  ),
                )
              : _TransactionList(transactions: list),
          loading: () => Skeleton(
            child: Column(
              children: [
                for (var i = 0; i < 4; i++) ...const [
                  TransactionTileSkeleton(),
                  SizedBox(height: Spacing.xs),
                ],
              ],
            ),
          ),
          error: (_, _) => SectionSurface(
            child: StateMessage.error(
              context,
              onRetry: () => ref.invalidate(recentTransactionsProvider),
            ),
          ),
        ),
      ],
    );
  }
}

class _TransactionList extends StatelessWidget {
  const _TransactionList({required this.transactions});

  final List<WalletTransaction> transactions;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, transaction) in transactions.indexed) ...[
          if (index > 0) const SizedBox(height: Spacing.xs),
          TransactionTile(transaction: transaction),
        ],
      ],
    );
  }
}
