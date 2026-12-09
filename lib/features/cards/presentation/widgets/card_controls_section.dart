import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/features/wallet/domain/card_controls.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/cards_controller.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Freeze, online payments and contactless switches for the front card.
class CardControlsSection extends ConsumerWidget {
  const CardControlsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      selectedCardProvider.select((selected) {
        final card = selected.value;
        return card == null ? null : (id: card.id, controls: card.controls);
      }),
    );
    if (selected == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final controls = selected.controls;

    Future<void> save(CardControls next) async {
      unawaited(HapticFeedback.selectionClick());
      final saved = await ref
          .read(cardsProvider.notifier)
          .updateControls(selected.id, next);
      if (!saved && context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.controlsSaveFailed)));
      }
    }

    return SectionSurface(
      padding: const EdgeInsets.fromLTRB(
        Spacing.lg,
        Spacing.lg,
        Spacing.lg,
        Spacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.cardControls, style: context.textStyles.titleSmall),
          const SizedBox(height: Spacing.xs),
          _ControlRow(
            icon: LucideIcons.snowflake,
            title: l10n.freezeCard,
            subtitle: l10n.freezeCardHint,
            value: controls.frozen,
            onChanged: (value) => save(controls.copyWith(frozen: value)),
          ),
          // A frozen card blocks everything, so the other switches are
          // disabled until it is unfrozen.
          _ControlRow(
            icon: LucideIcons.globe,
            title: l10n.onlinePayments,
            subtitle: l10n.onlinePaymentsHint,
            value: controls.onlinePayments,
            onChanged: controls.frozen
                ? null
                : (value) => save(controls.copyWith(onlinePayments: value)),
          ),
          _ControlRow(
            icon: LucideIcons.nfc,
            title: l10n.contactlessPayments,
            subtitle: l10n.contactlessHint,
            value: controls.contactless,
            onChanged: controls.frozen
                ? null
                : (value) => save(controls.copyWith(contactless: value)),
          ),
        ],
      ),
    );
  }
}

class _ControlRow extends StatelessWidget {
  const _ControlRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onChanged != null;
    // MergeSemantics reads the row as one switch: "Freeze card, off".
    return MergeSemantics(
      child: InkWell(
        onTap: enabled ? () => onChanged!(!value) : null,
        borderRadius: BorderRadius.circular(Radii.tile),
        child: AnimatedOpacity(
          opacity: enabled ? 1 : 0.45,
          duration: const Duration(milliseconds: 200),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colors.surfaceRaised,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.stroke),
                  ),
                  child: Icon(icon, size: 18, color: colors.textPrimary),
                ),
                const SizedBox(width: Spacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.textStyles.labelLarge),
                      Text(subtitle, style: context.textStyles.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: Spacing.xs),
                Switch(value: value, onChanged: onChanged),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
