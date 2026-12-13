import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/features/send/domain/send_money_state.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Round amounts that make sense for each currency.
extension QuickAmounts on Currency {
  List<int> get quickAmountsMajor => switch (this) {
    Currency.pkr => const [1000, 5000, 10000, 25000],
    Currency.aed || Currency.usd => const [50, 100, 250, 500],
  };
}

/// "Sending amount": the typed amount, quick-pick chips, the card's
/// available balance and an inline error.
class AmountSection extends ConsumerStatefulWidget {
  const AmountSection({required this.card, super.key});

  final PaymentCard card;

  @override
  ConsumerState<AmountSection> createState() => _AmountSectionState();
}

class _AmountSectionState extends ConsumerState<AmountSection> {
  late final TextEditingController _controller = TextEditingController(
    text: _toInputText(ref.read(sendMoneyControllerProvider).amountMinorUnits),
  );

  /// Digits with an optional dot and at most two decimals.
  static final _amountInput = FilteringTextInputFormatter.allow(
    RegExp(r'^\d{0,9}(\.\d{0,2})?'),
  );

  static String _toInputText(int minorUnits) {
    if (minorUnits <= 0) return '';
    final whole = minorUnits ~/ 100;
    final fraction = minorUnits % 100;
    return fraction == 0
        ? '$whole'
        : '$whole.${fraction.toString().padLeft(2, '0')}';
  }

  Currency get _currency => widget.card.balance.currency;

  void _onTyped(String text) {
    final money = Money.tryParse(text, _currency);
    ref
        .read(sendMoneyControllerProvider.notifier)
        .setAmount(money?.minorUnits ?? 0);
  }

  void _onQuickAmount(int major) {
    final text = '$major';
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _onTyped(text);
    unawaited(HapticFeedback.selectionClick());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;
    final amountMinor = ref.watch(
      sendMoneyControllerProvider.select((draft) => draft.amountMinorUnits),
    );
    final issue = ref.watch(sendAmountIssueProvider);
    final errorText = switch (issue) {
      AmountIssue.exceedsBalance => l10n.amountExceedsBalance,
      AmountIssue.cardFrozen => l10n.amountCardFrozen,
      AmountIssue.empty || null => null,
    };
    final symbol = _currency.symbol;

    return SectionSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.sendingAmount, style: styles.titleSmall),
          const SizedBox(height: Spacing.sm),
          // The section title is the visible label; screen readers also
          // hear the currency.
          Semantics(
            label: l10n.amountFieldLabel(_currency.code),
            // Amounts are always written left-to-right, also in Arabic.
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: TextField(
                controller: _controller,
                onChanged: _onTyped,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [_amountInput],
                style: AppTypography.tabular(styles.headlineSmall!),
                cursorColor: colors.accent,
                decoration: InputDecoration(
                  hintText: '0.00',
                  hintStyle: styles.headlineSmall?.copyWith(
                    color: colors.textTertiary,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: Spacing.md,
                      end: Spacing.xs,
                    ),
                    child: Text(
                      symbol,
                      style: styles.titleLarge?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  prefixIconConstraints: const BoxConstraints(),
                  filled: true,
                  fillColor: colors.surfaceRaised,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: Spacing.md,
                    vertical: Spacing.md,
                  ),
                  border: _border(colors.stroke),
                  enabledBorder: _border(
                    errorText == null ? colors.stroke : colors.negative,
                  ),
                  focusedBorder: _border(
                    errorText == null ? colors.accent : colors.negative,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: Spacing.sm),
          Wrap(
            spacing: Spacing.xs,
            runSpacing: Spacing.xs,
            children: [
              for (final major in _currency.quickAmountsMajor)
                _QuickAmountChip(
                  label: Money.major(major, _currency).parts().leading,
                  selected: amountMinor == major * 100,
                  onTap: () => _onQuickAmount(major),
                ),
            ],
          ),
          const SizedBox(height: Spacing.sm),
          Row(
            children: [
              Text('${l10n.availableBalance}: ', style: styles.bodySmall),
              Flexible(
                child: AmountText(
                  widget.card.balance,
                  style: styles.labelMedium!,
                  color: colors.accentText,
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: AlignmentDirectional.topStart,
            child: errorText == null
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: Spacing.xs),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        errorText,
                        style: styles.bodySmall?.copyWith(
                          color: colors.negative,
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(Radii.tile),
    borderSide: BorderSide(color: color),
  );
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(Radii.pill),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.md,
              vertical: Spacing.xs,
            ),
            decoration: BoxDecoration(
              color: selected ? colors.accent : colors.surfaceRaised,
              borderRadius: BorderRadius.circular(Radii.pill),
              border: Border.all(
                color: selected ? colors.accent : colors.stroke,
              ),
            ),
            child: Text(
              label,
              textDirection: TextDirection.ltr,
              style: AppTypography.tabular(
                context.textStyles.labelMedium!.copyWith(
                  color: selected ? colors.onAccent : colors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
