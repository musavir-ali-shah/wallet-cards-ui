import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/detail_row.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// To / From / Amount / Note, read live from the draft. Used in the confirm
/// sheet and in the side panel on wide screens.
class TransferSummary extends ConsumerWidget {
  const TransferSummary({super.key});

  static const _placeholder = '—';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final recipientName = ref.watch(
      sendRecipientProvider.select((contact) => contact.value?.name),
    );
    final card = ref.watch(sendCardProvider).value;
    final amount = ref.watch(sendAmountProvider);
    final note = ref.watch(
      sendMoneyControllerProvider.select((draft) => draft.note.trim()),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DetailRow.text(
          label: l10n.sendTo,
          value: recipientName ?? _placeholder,
        ),
        DetailRow.text(
          label: l10n.sendFrom,
          value: card == null
              ? _placeholder
              : '${card.bankName} •••• ${card.last4}',
        ),
        DetailRow(
          label: l10n.amountLabel,
          value: amount == null
              ? Text(_placeholder, style: context.textStyles.labelMedium)
              : AmountText(
                  amount,
                  style: context.textStyles.titleMedium!,
                  color: context.colors.accentText,
                ),
        ),
        if (note.isNotEmpty) DetailRow.text(label: l10n.noteLabel, value: note),
      ],
    );
  }
}
