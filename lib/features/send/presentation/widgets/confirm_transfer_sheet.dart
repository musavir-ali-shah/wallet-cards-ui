import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/primary_button.dart';
import 'package:wallet_cards_ui/features/send/domain/send_money_state.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/transfer_summary.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Last check before money moves. Returns true when the transfer went
/// through.
Future<bool> showConfirmTransferSheet(BuildContext context) async {
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 560),
    builder: (context) => const ConfirmTransferSheet(),
  );
  return sent ?? false;
}

class ConfirmTransferSheet extends ConsumerWidget {
  const ConfirmTransferSheet({super.key});

  Future<void> _send(BuildContext context, WidgetRef ref) async {
    final sent = await ref.read(sendMoneyControllerProvider.notifier).send();
    if (sent && context.mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final sending = ref.watch(
      sendMoneyControllerProvider.select((draft) => draft.isSending),
    );
    final failed = ref.watch(
      sendMoneyControllerProvider.select(
        (draft) => draft.status == SendStatus.failed,
      ),
    );
    final failure = ref.watch(
      sendMoneyControllerProvider.select((draft) => draft.failure),
    );
    final amount = ref.watch(sendAmountProvider);
    final errorText = !failed
        ? null
        : switch (failure) {
            TransferFailure.insufficientFunds => l10n.sendFailedInsufficient,
            TransferFailure.cardFrozen => l10n.sendFailedFrozen,
            TransferFailure.invalidAmount => l10n.sendFailedInvalid,
            null => l10n.sendFailedGeneric,
          };

    // While the request runs the sheet can't be swiped away, so the user
    // always sees how it ended.
    return PopScope(
      canPop: !sending,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Spacing.lg,
          0,
          Spacing.lg,
          Spacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.confirmTransfer, style: context.textStyles.titleMedium),
            const SizedBox(height: Spacing.sm),
            const TransferSummary(),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              child: errorText == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(top: Spacing.sm),
                      child: Semantics(
                        liveRegion: true,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              LucideIcons.circleAlert,
                              size: 18,
                              color: colors.negative,
                            ),
                            const SizedBox(width: Spacing.xs),
                            Expanded(
                              child: Text(
                                errorText,
                                style: context.textStyles.bodySmall?.copyWith(
                                  color: colors.negative,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: Spacing.lg),
            PrimaryButton(
              label: l10n.sendAmountAction(amount?.format() ?? ''),
              loading: sending,
              loadingLabel: l10n.sendingInProgress,
              onPressed: amount == null ? null : () => _send(context, ref),
            ),
          ],
        ),
      ),
    );
  }
}
