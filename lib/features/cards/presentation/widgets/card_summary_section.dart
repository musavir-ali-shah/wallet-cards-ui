import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/cards_controller.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Bank, last four digits, status and balance of the front card.
class CardSummarySection extends ConsumerWidget {
  const CardSummarySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A record compares by value, so this rebuilds only when one of these
    // fields changes, not when e.g. the contactless switch moves.
    final summary = ref.watch(
      selectedCardProvider.select((selected) {
        final card = selected.value;
        if (card == null) return null;
        return (
          bank: card.bankName,
          last4: card.last4,
          balance: card.balance,
          frozen: card.controls.frozen,
        );
      }),
    );
    if (summary == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;

    return SectionSurface(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.bank,
                      style: styles.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '•••• ${summary.last4}',
                      style: styles.bodySmall,
                      textDirection: TextDirection.ltr,
                    ),
                  ],
                ),
              ),
              _StatusChip(frozen: summary.frozen),
            ],
          ),
          const SizedBox(height: Spacing.md),
          Text(l10n.availableBalance, style: styles.bodySmall),
          const SizedBox(height: Spacing.xxs),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Align(
              key: ValueKey(summary.balance),
              alignment: AlignmentDirectional.centerStart,
              child: AmountText(
                summary.balance,
                style: styles.headlineSmall!,
                color: colors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.frozen});

  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final tint = frozen ? colors.textSecondary : colors.positive;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.sm,
        vertical: Spacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            frozen ? LucideIcons.snowflake : LucideIcons.circleCheck,
            size: 14,
            color: tint,
          ),
          const SizedBox(width: Spacing.xxs),
          Text(
            frozen ? l10n.cardFrozen : l10n.cardActive,
            style: context.textStyles.labelSmall?.copyWith(color: tint),
          ),
        ],
      ),
    );
  }
}
