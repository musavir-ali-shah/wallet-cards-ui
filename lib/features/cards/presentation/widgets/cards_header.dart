import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// "My cards" title in lime, as in the reference, with the card count.
class CardsHeader extends ConsumerWidget {
  const CardsHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final count = ref.watch(
      cardsProvider.select((cards) => cards.value?.length),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.myCardsTitle,
          style: context.textStyles.headlineSmall?.copyWith(
            color: context.colors.accentText,
          ),
        ),
        const SizedBox(height: Spacing.xxs),
        AnimatedOpacity(
          opacity: count == null ? 0 : 1,
          duration: const Duration(milliseconds: 200),
          child: Text(
            l10n.cardCount(count ?? 0),
            style: context.textStyles.bodySmall,
          ),
        ),
      ],
    );
  }
}
