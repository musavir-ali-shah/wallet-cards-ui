import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/layout/breakpoints.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/widgets/demo_action.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/card_actions.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/card_controls_section.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/card_deck_section.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/card_summary_section.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/cards_header.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/cards_skeleton.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/spending_limit_section.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

enum _CardsStatus { loading, error, empty, ready }

/// "My cards": the card deck, then the front card's balance, monthly limit
/// and controls. One column on phones; deck left and details right on wider
/// screens.
class CardsScreen extends ConsumerWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only the status is watched here, so toggling a switch rebuilds the
    // sections that use it, not the whole screen.
    final status = ref.watch(
      cardsProvider.select((cards) {
        if (cards.hasValue) {
          return cards.requireValue.isEmpty
              ? _CardsStatus.empty
              : _CardsStatus.ready;
        }
        return cards.hasError ? _CardsStatus.error : _CardsStatus.loading;
      }),
    );
    final pagePadding = Breakpoints.pagePadding(context);
    // With the floating nav, Scaffold.extendBody reports the nav's height as
    // bottom padding; adding it keeps the last section above the pill.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final twoPane = constraints.maxWidth >= Breakpoints.twoPane;
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                pagePadding,
                Spacing.md,
                pagePadding,
                Spacing.xl + bottomInset,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const CardsHeader(),
                  const SizedBox(height: Spacing.xl),
                  switch (status) {
                    _CardsStatus.loading => CardsSkeleton(twoPane: twoPane),
                    _CardsStatus.error => SectionSurface(
                      child: StateMessage.error(
                        context,
                        onRetry: () => ref.invalidate(cardsProvider),
                      ),
                    ),
                    _CardsStatus.empty => const _NoCards(),
                    _CardsStatus.ready =>
                      twoPane ? const _TwoPaneLayout() : const _SingleColumn(),
                  },
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DeckColumn extends StatelessWidget {
  const _DeckColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CardDeckSection(),
        SizedBox(height: Spacing.lg),
        CardActions(),
      ],
    );
  }
}

class _DetailsColumn extends StatelessWidget {
  const _DetailsColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CardSummarySection(),
        SizedBox(height: Spacing.md),
        SpendingLimitSection(),
        SizedBox(height: Spacing.md),
        CardControlsSection(),
      ],
    );
  }
}

class _SingleColumn extends StatelessWidget {
  const _SingleColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Very wide phones in landscape would make the card huge.
        Center(child: DeckWidth(child: _DeckColumn())),
        SizedBox(height: Spacing.xl),
        _DetailsColumn(),
      ],
    );
  }
}

class _TwoPaneLayout extends StatelessWidget {
  const _TwoPaneLayout();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Align(
            alignment: AlignmentDirectional.topStart,
            child: DeckWidth(child: _DeckColumn()),
          ),
        ),
        SizedBox(width: Spacing.xl),
        Expanded(flex: 6, child: _DetailsColumn()),
      ],
    );
  }
}

class _NoCards extends StatelessWidget {
  const _NoCards();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SectionSurface(
      child: StateMessage(
        icon: LucideIcons.creditCard,
        title: l10n.noCardsTitle,
        message: l10n.noCardsMessage,
        actionLabel: l10n.addNewCard,
        onAction: () => showDemoActionMessage(context, l10n.addNewCard),
      ),
    );
  }
}
