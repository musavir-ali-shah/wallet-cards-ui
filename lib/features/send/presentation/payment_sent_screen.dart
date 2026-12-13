import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/demo_action.dart';
import 'package:wallet_cards_ui/core/widgets/primary_button.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/receipt_overview.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/send_scaffold.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/success_badge.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Step 3 of Send money: the receipt. Going back from here returns Home
/// instead of to the finished form, so the same transfer can't be sent twice
/// by accident.
class PaymentSentScreen extends ConsumerWidget {
  const PaymentSentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final receipt = ref.watch(
      sendMoneyControllerProvider.select((draft) => draft.receipt),
    );
    void goHome() => context.go(AppRoutes.home);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) goHome();
      },
      child: SendScaffold(
        title: l10n.navSend,
        onBack: goHome,
        body: receipt == null
            ? const SizedBox.shrink()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: SuccessBadge()),
                  Text(
                    l10n.paymentSentTitle,
                    textAlign: TextAlign.center,
                    style: context.textStyles.headlineSmall,
                  ),
                  const SizedBox(height: Spacing.xs),
                  Text(
                    l10n.paymentSentMessage(
                      receipt.amount.format(),
                      receipt.recipient.firstName,
                    ),
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: Spacing.xl),
                  ReceiptOverview(receipt: receipt),
                  const SizedBox(height: Spacing.md),
                  const _ReceiptActions(),
                ],
              ),
        bottomAction: PrimaryButton(
          label: l10n.backToHome,
          icon: LucideIcons.house,
          onPressed: goHome,
        ),
      ),
    );
  }
}

class _ReceiptActions extends StatelessWidget {
  const _ReceiptActions();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final style = OutlinedButton.styleFrom(
      foregroundColor: colors.textPrimary,
      side: BorderSide(color: colors.stroke),
      shape: const StadiumBorder(),
      minimumSize: const Size(0, 48),
      textStyle: context.textStyles.labelMedium,
    );
    Widget action(IconData icon, String label) => Expanded(
      child: OutlinedButton.icon(
        onPressed: () => showDemoActionMessage(context, label),
        icon: Icon(icon, size: 18),
        label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        style: style,
      ),
    );
    return Row(
      children: [
        action(LucideIcons.share2, l10n.shareReceipt),
        const SizedBox(width: Spacing.sm),
        action(LucideIcons.fileDown, l10n.downloadPdf),
      ],
    );
  }
}
