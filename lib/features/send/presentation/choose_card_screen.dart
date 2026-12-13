import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/widgets/primary_button.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/card_option_tile.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/send_scaffold.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Step 1 of Send money: which card the money comes from.
class ChooseCardScreen extends ConsumerWidget {
  const ChooseCardScreen({this.initialContactId, super.key});

  /// Set when the flow starts from a Quick send avatar on Home.
  final String? initialContactId;

  void _continue(BuildContext context, WidgetRef ref, String cardId) {
    final controller = ref.read(sendMoneyControllerProvider.notifier)
      ..chooseCard(cardId);
    final contactId = initialContactId;
    if (contactId != null &&
        ref.read(sendMoneyControllerProvider).contactId == null) {
      controller.chooseContact(contactId);
    }
    unawaited(context.push(AppRoutes.sendDetails));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final cards = ref.watch(cardsProvider);
    final selected = ref.watch(sendCardProvider).value;
    final canContinue = selected != null && !selected.controls.frozen;

    return SendScaffold(
      title: l10n.chooseWallet,
      onBack: () =>
          context.canPop() ? context.pop() : context.go(AppRoutes.home),
      // `when` keeps showing the old list while the cards reload in the
      // background, instead of flashing the skeleton.
      body: cards.when(
        data: (list) => list.isEmpty
            ? SectionSurface(
                child: StateMessage(
                  icon: LucideIcons.creditCard,
                  title: l10n.noCardsTitle,
                  message: l10n.noCardsMessage,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final card in list) ...[
                    CardOptionTile(card: card),
                    const SizedBox(height: Spacing.sm),
                  ],
                ],
              ),
        error: (_, _) => SectionSurface(
          child: StateMessage.error(
            context,
            onRetry: () => ref.invalidate(cardsProvider),
          ),
        ),
        loading: () => const _CardOptionsSkeleton(),
      ),
      bottomAction: PrimaryButton(
        label: l10n.continueAction,
        icon: Directionality.of(context) == TextDirection.rtl
            ? LucideIcons.arrowLeft
            : LucideIcons.arrowRight,
        onPressed: canContinue
            ? () => _continue(context, ref, selected.id)
            : null,
      ),
    );
  }
}

class _CardOptionsSkeleton extends StatelessWidget {
  const _CardOptionsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < 3; i++) ...[
            const SkeletonBox(height: 92, radius: Radii.tile),
            const SizedBox(height: Spacing.sm),
          ],
        ],
      ),
    );
  }
}
