import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/amount_text.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// "Check balance" pill. Tapping it swaps the label for the primary card's
/// balance, which counts up from zero.
class CheckBalanceBar extends ConsumerStatefulWidget {
  const CheckBalanceBar({super.key});

  @override
  ConsumerState<CheckBalanceBar> createState() => _CheckBalanceBarState();
}

class _CheckBalanceBarState extends ConsumerState<CheckBalanceBar> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    // select: rebuild only when the balance itself changes.
    final balance = ref.watch(
      cardsProvider.select((cards) => cards.value?.firstOrNull?.balance),
    );
    final showBalance = _revealed && balance != null;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.tile),
        side: BorderSide(color: colors.stroke),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: balance == null
            ? null
            : () => setState(() => _revealed = !_revealed),
        child: Padding(
          padding: const EdgeInsets.all(Spacing.sm),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(Spacing.xs),
                decoration: BoxDecoration(
                  color: colors.surfaceRaised,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  LucideIcons.wallet,
                  size: 18,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(width: Spacing.sm),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  layoutBuilder: (current, previous) => Stack(
                    alignment: AlignmentDirectional.centerStart,
                    children: [...previous, ?current],
                  ),
                  child: showBalance
                      ? _CountUpBalance(
                          key: const ValueKey('balance'),
                          balance: balance,
                        )
                      : Text(
                          l10n.checkBalance,
                          key: const ValueKey('label'),
                          style: context.textStyles.labelMedium,
                        ),
                ),
              ),
              Icon(
                showBalance ? LucideIcons.eyeOff : LucideIcons.chevronsRightDir,
                size: 20,
                color: colors.textSecondary,
                semanticLabel: showBalance ? l10n.hideBalance : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountUpBalance extends StatelessWidget {
  const _CountUpBalance({required this.balance, super.key});

  final Money balance;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: balance.minorUnits.toDouble()),
      duration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => AmountText(
        Money(value.round(), balance.currency),
        style: context.textStyles.titleMedium!,
      ),
    );
  }
}
