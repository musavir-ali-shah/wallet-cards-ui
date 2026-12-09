import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/demo_action.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// "Manage cards" and "Add new card" under the deck. Adding a card is the
/// screen's one primary action, so only it is lime.
class CardActions extends StatelessWidget {
  const CardActions({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final textStyle = context.textStyles.labelLarge;
    const shape = StadiumBorder();
    const padding = EdgeInsets.symmetric(
      horizontal: Spacing.md,
      vertical: Spacing.sm,
    );

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => showDemoActionMessage(context, l10n.manageCards),
            icon: const Icon(LucideIcons.slidersHorizontal, size: 18),
            label: Text(
              l10n.manageCards,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.textPrimary,
              side: BorderSide(color: colors.stroke),
              shape: shape,
              padding: padding,
              minimumSize: const Size(0, 48),
              textStyle: textStyle,
            ),
          ),
        ),
        const SizedBox(width: Spacing.sm),
        Expanded(
          child: FilledButton.icon(
            onPressed: () => showDemoActionMessage(context, l10n.addNewCard),
            icon: const Icon(LucideIcons.plus, size: 18),
            label: Text(
              l10n.addNewCard,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            style: FilledButton.styleFrom(
              backgroundColor: colors.accent,
              foregroundColor: colors.onAccent,
              shape: shape,
              padding: padding,
              minimumSize: const Size(0, 48),
              textStyle: textStyle,
            ),
          ),
        ),
      ],
    );
  }
}
