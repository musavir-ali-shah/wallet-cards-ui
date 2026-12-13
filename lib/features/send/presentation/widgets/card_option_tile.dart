import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// One row of "Choose wallet": radio, bank, masked number and balance.
/// Frozen cards are shown but can't be picked.
class CardOptionTile extends ConsumerWidget {
  const CardOptionTile({required this.card, super.key});

  final PaymentCard card;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only this tile's own "selected" flag is watched, so picking a card
    // rebuilds two tiles, not the whole list.
    final selected = ref.watch(
      sendCardProvider.select((value) => value.value?.id == card.id),
    );
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;
    final frozen = card.controls.frozen;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: !frozen,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(Radii.tile),
          border: Border.all(
            color: selected ? colors.accent : colors.stroke,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.tile),
            onTap: frozen
                ? null
                : () => ref
                      .read(sendMoneyControllerProvider.notifier)
                      .chooseCard(card.id),
            child: Opacity(
              opacity: frozen ? 0.55 : 1,
              child: Padding(
                padding: const EdgeInsets.all(Spacing.md),
                child: Row(
                  children: [
                    _RadioDot(selected: selected),
                    const SizedBox(width: Spacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            card.bankName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: styles.titleSmall,
                          ),
                          const SizedBox(height: Spacing.xxs),
                          Text(
                            card.maskedNumber,
                            textDirection: TextDirection.ltr,
                            style: AppTypography.tabular(styles.bodySmall!),
                          ),
                          const SizedBox(height: Spacing.xxs),
                          Text(
                            l10n.cardBalance(card.balance.format()),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.tabular(
                              styles.labelMedium!.copyWith(
                                color: colors.accentText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (frozen) ...[
                      const SizedBox(width: Spacing.xs),
                      _FrozenPill(label: l10n.cardFrozen),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? colors.accent : colors.textTertiary,
          width: 1.5,
        ),
      ),
      alignment: Alignment.center,
      child: AnimatedScale(
        scale: selected ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        child: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: colors.accent,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _FrozenPill extends StatelessWidget {
  const _FrozenPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.sm,
        vertical: Spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceRaised,
        borderRadius: BorderRadius.circular(Radii.pill),
        border: Border.all(color: colors.stroke),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.snowflake, size: 14, color: colors.textSecondary),
          const SizedBox(width: Spacing.xxs),
          Text(label, style: context.textStyles.labelSmall),
        ],
      ),
    );
  }
}
