import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/widgets/payment_card_view.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/card_deck.dart';

/// Loading placeholder with the same shape as the loaded screen, so nothing
/// jumps when the cards arrive.
class CardsSkeleton extends StatelessWidget {
  const CardsSkeleton({required this.twoPane, super.key});

  final bool twoPane;

  @override
  Widget build(BuildContext context) {
    const deck = DeckWidth(child: _DeckSkeleton());
    const details = _DetailsSkeleton();

    return Skeleton(
      child: twoPane
          ? const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Align(
                    alignment: AlignmentDirectional.topStart,
                    child: deck,
                  ),
                ),
                SizedBox(width: Spacing.xl),
                Expanded(flex: 6, child: details),
              ],
            )
          : const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child: deck),
                SizedBox(height: Spacing.xl),
                details,
              ],
            ),
    );
  }
}

class _DeckSkeleton extends StatelessWidget {
  const _DeckSkeleton();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final deckHeight = CardDeck.heightFor(width, 3);
        final cardHeight = width / PaymentCardView.aspectRatio;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: deckHeight,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SkeletonBox(
                  height: cardHeight,
                  radius: PaymentCardView.radiusFor(width),
                ),
              ),
            ),
            const SizedBox(height: Spacing.sm + 6 + Spacing.lg),
            const Row(
              children: [
                Expanded(child: SkeletonBox(height: 48, radius: Radii.pill)),
                SizedBox(width: Spacing.sm),
                Expanded(child: SkeletonBox(height: 48, radius: Radii.pill)),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _DetailsSkeleton extends StatelessWidget {
  const _DetailsSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget panel(List<Widget> lines) => SectionSurface(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: lines,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        panel(const [
          SkeletonBox(width: 120),
          SizedBox(height: Spacing.xs),
          SkeletonBox(width: 60, height: 10),
          SizedBox(height: Spacing.lg),
          SkeletonBox(width: 180, height: 28),
        ]),
        const SizedBox(height: Spacing.md),
        panel(const [
          SkeletonBox(width: 100),
          SizedBox(height: Spacing.md),
          SkeletonBox(width: 160, height: 22),
          SizedBox(height: Spacing.md),
          SkeletonBox(height: 8, radius: Radii.pill),
        ]),
      ],
    );
  }
}

/// Caps the deck width so the card doesn't grow huge on wide screens.
/// Shared by the loaded layout and the skeleton so both match.
class DeckWidth extends StatelessWidget {
  const DeckWidth({required this.child, super.key});

  static const double max = 440;

  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: max),
    child: child,
  );
}
