import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/card_deck.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/cards_controller.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// The deck plus a position indicator ("card 2 of 3") under it.
/// Only shown once the cards have loaded; the screen handles the other states.
class CardDeckSection extends ConsumerWidget {
  const CardDeckSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deck = ref.watch(cardDeckProvider).value ?? const [];
    final cards = ref.watch(cardsProvider).value ?? const [];
    if (deck.isEmpty) return const SizedBox.shrink();

    final selection = ref.read(selectedCardIdProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CardDeck(
          deck: deck,
          onSelect: selection.select,
          onCycle: selection.cycle,
        ),
        const SizedBox(height: Spacing.sm),
        _DeckIndicator(
          index: cards.indexWhere((card) => card.id == deck.first.id),
          total: cards.length,
        ),
      ],
    );
  }
}

class _DeckIndicator extends StatelessWidget {
  const _DeckIndicator({required this.index, required this.total});

  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Semantics(
          label: l10n.cardPosition(index + 1, total),
          excludeSemantics: true,
          child: Row(
            children: [
              for (var i = 0; i < total; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsetsDirectional.only(end: Spacing.xxs),
                  width: i == index ? 18 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == index ? colors.accent : colors.stroke,
                    borderRadius: BorderRadius.circular(Radii.pill),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: Spacing.sm),
        Expanded(
          child: Text(
            l10n.deckHint,
            style: context.textStyles.bodySmall?.copyWith(
              color: colors.textTertiary,
            ),
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
