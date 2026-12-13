import 'package:intl/intl.dart' show DateFormat;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/detail_row.dart';
import 'package:wallet_cards_ui/features/wallet/domain/transfer.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// "Transaction overview" panel of the Payment sent screen.
class ReceiptOverview extends StatelessWidget {
  const ReceiptOverview({required this.receipt, super.key});

  final TransferReceipt receipt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.MMMd(locale).add_jm().format(receipt.date);

    return SectionSurface(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                LucideIcons.receiptText,
                size: 18,
                color: colors.textSecondary,
              ),
              const SizedBox(width: Spacing.xs),
              Expanded(
                child: Text(
                  l10n.transactionOverview,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: styles.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: Spacing.sm),
          const Divider(height: 1),
          const SizedBox(height: Spacing.xs),
          DetailRow(
            label: l10n.amountLabel,
            value: AmountText(
              receipt.amount,
              style: styles.titleMedium!,
              color: colors.accentText,
            ),
          ),
          DetailRow(
            label: l10n.newBalance,
            value: AmountText(receipt.newBalance, style: styles.labelMedium!),
          ),
          DetailRow.text(
            label: l10n.recipientLabel,
            value: receipt.recipient.name,
          ),
          DetailRow(
            label: l10n.transactionId,
            value: SelectableText(
              receipt.transactionId,
              textDirection: TextDirection.ltr,
              style: AppTypography.tabular(styles.labelMedium!),
            ),
          ),
          if (receipt.note.isNotEmpty)
            DetailRow.text(label: l10n.noteLabel, value: receipt.note),
          DetailRow(
            label: l10n.dateAndTime,
            value: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.sm,
                vertical: Spacing.xxs,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Radii.pill),
                border: Border.all(color: colors.accent.withValues(alpha: 0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.clock, size: 14, color: colors.accentText),
                  const SizedBox(width: Spacing.xxs),
                  Flexible(
                    child: Text(
                      date,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: styles.labelSmall?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
