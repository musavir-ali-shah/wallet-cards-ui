import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/cards_controller.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// How much of the monthly limit the front card has used.
class SpendingLimitSection extends ConsumerWidget {
  const SpendingLimitSection({super.key});

  /// From this share of the limit on, the bar turns red with a warning.
  static const warningLevel = 0.85;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final limit = ref.watch(
      selectedCardProvider.select((selected) {
        final card = selected.value;
        if (card == null) return null;
        return (
          spent: card.spentThisMonth,
          limit: card.monthlyLimit,
          remaining: card.remainingLimit,
          used: card.limitUsed,
        );
      }),
    );
    if (limit == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;
    final nearLimit = limit.used >= warningLevel;

    return SectionSurface(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.monthlyLimit, style: styles.titleSmall),
          const SizedBox(height: Spacing.sm),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: Spacing.xs,
            children: [
              AmountText(
                limit.spent,
                style: styles.titleLarge!,
                color: colors.textPrimary,
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  l10n.limitOf(_isolateLtr(limit.limit.format())),
                  style: styles.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: Spacing.md),
          _LimitBar(
            used: limit.used,
            color: nearLimit ? colors.negative : colors.accent,
          ),
          const SizedBox(height: Spacing.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.limitUsedPercent((limit.used * 100).round()),
                  style: styles.bodySmall,
                ),
              ),
              _RemainingText(remaining: limit.remaining),
            ],
          ),
          if (nearLimit) ...[
            const SizedBox(height: Spacing.sm),
            Row(
              children: [
                Icon(
                  LucideIcons.triangleAlert,
                  size: 16,
                  color: colors.negative,
                ),
                const SizedBox(width: Spacing.xs),
                Expanded(
                  child: Text(
                    l10n.limitAlmostReached,
                    style: styles.bodySmall?.copyWith(color: colors.negative),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RemainingText extends StatelessWidget {
  const _RemainingText({required this.remaining});

  final Money remaining;

  @override
  Widget build(BuildContext context) {
    return Text(
      AppLocalizations.of(context).limitLeft(_isolateLtr(remaining.format())),
      style: context.textStyles.bodySmall?.copyWith(
        color: context.colors.textPrimary,
      ),
    );
  }
}

/// Rounded progress bar that grows to its new value when the card changes.
class _LimitBar extends StatelessWidget {
  const _LimitBar({required this.used, required this.color});

  final double used;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(Radii.pill),
      child: SizedBox(
        height: 8,
        child: ColoredBox(
          color: colors.surfaceRaised,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: used),
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: value,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(Radii.pill),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Keeps an amount like "-Rs 1,200.00" in left-to-right order when it sits
/// inside an Arabic sentence (Unicode left-to-right isolate).
String _isolateLtr(String text) => '\u2066$text\u2069';
