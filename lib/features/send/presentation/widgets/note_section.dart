import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Optional message that travels with the transfer.
class NoteSection extends ConsumerWidget {
  const NoteSection({super.key});

  static const maxLength = 80;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(Radii.tile),
      borderSide: BorderSide(color: colors.stroke),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.addNote, style: context.textStyles.titleSmall),
        const SizedBox(height: Spacing.sm),
        TextFormField(
          // Read once: after that the field owns the text and reports
          // changes, so typing doesn't rebuild anything else.
          initialValue: ref.read(sendMoneyControllerProvider).note,
          onChanged: ref.read(sendMoneyControllerProvider.notifier).setNote,
          minLines: 3,
          maxLines: 4,
          maxLength: maxLength,
          textInputAction: TextInputAction.done,
          style: context.textStyles.bodyMedium,
          decoration: InputDecoration(
            hintText: l10n.noteHint,
            hintStyle: context.textStyles.bodyMedium?.copyWith(
              color: colors.textTertiary,
            ),
            filled: true,
            fillColor: colors.surface,
            counterStyle: context.textStyles.labelSmall,
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: BorderSide(color: colors.accent),
            ),
          ),
        ),
      ],
    );
  }
}
