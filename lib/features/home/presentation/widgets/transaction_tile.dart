import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/core/widgets/initials_avatar.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/features/wallet/domain/wallet_transaction.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/transaction_presentation.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

const _leadingSize = 44.0;

class TransactionTile extends StatelessWidget {
  const TransactionTile({required this.transaction, super.key});

  final WalletTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.MMMd(locale).add_jm().format(transaction.date);

    return _TileFrame(
      leading: transaction.involvesPerson
          ? InitialsAvatar(name: transaction.counterparty)
          : _CategoryIcon(icon: transaction.category.icon),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            transaction.title(l10n),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.titleSmall,
          ),
          const SizedBox(height: Spacing.xxs),
          Text(date, maxLines: 1, style: context.textStyles.bodySmall),
        ],
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          AmountText(
            transaction.amount,
            showPlus: true,
            style: context.textStyles.titleSmall!,
            color: transaction.isIncoming ? colors.positive : null,
            fractionColor: transaction.isIncoming
                ? colors.positive.withValues(alpha: 0.6)
                : null,
          ),
          const SizedBox(height: Spacing.xxs),
          Text(
            transaction.category.label(l10n),
            style: context.textStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}

class TransactionTileSkeleton extends StatelessWidget {
  const TransactionTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TileFrame(
      leading: SkeletonBox(height: _leadingSize, circle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(width: 140),
          SizedBox(height: Spacing.xs),
          SkeletonBox(width: 90, height: 10),
        ],
      ),
      trailing: SkeletonBox(width: 64),
    );
  }
}

class _TileFrame extends StatelessWidget {
  const _TileFrame({
    required this.leading,
    required this.body,
    required this.trailing,
  });

  final Widget leading;
  final Widget body;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(Spacing.sm),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(Radii.tile),
        border: Border.all(color: colors.stroke),
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: Spacing.sm),
          Expanded(child: body),
          const SizedBox(width: Spacing.xs),
          Flexible(child: trailing),
        ],
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: _leadingSize,
      height: _leadingSize,
      decoration: BoxDecoration(
        color: colors.surfaceRaised,
        shape: BoxShape.circle,
        border: Border.all(color: colors.stroke),
      ),
      child: Icon(icon, size: 20, color: colors.textPrimary),
    );
  }
}
