import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/widgets/payment_card_view.dart';
import 'package:wallet_cards_ui/features/cards/presentation/widgets/flippable_card.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Cards stacked like a real wallet: the front card is full size and the
/// next ones peek out above it, a little narrower and darker.
///
/// Tap the front card to flip it, tap a card behind to bring it forward, or
/// swipe the front card sideways to move through the deck.
class CardDeck extends StatelessWidget {
  const CardDeck({
    required this.deck,
    required this.onSelect,
    required this.onCycle,
    super.key,
  });

  /// Front card first.
  final List<PaymentCard> deck;
  final ValueChanged<String> onSelect;

  /// +1 for the next card, -1 for the previous one.
  final ValueChanged<int> onCycle;

  /// How many cards show behind the front one.
  static const maxVisibleBehind = 2;

  static const _moveDuration = Duration(milliseconds: 380);

  /// Height the deck needs at a given width, for skeletons and layout.
  static double heightFor(double width, int cardCount) {
    final behind = math.min(cardCount - 1, maxVisibleBehind);
    return width / PaymentCardView.aspectRatio + _peekFor(width) * behind;
  }

  static double _peekFor(double width) => (width * 0.06).clamp(14, 26);

  void _onSwipe(BuildContext context, DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    if (velocity.abs() < 200) return;
    // Swiping towards the reading start goes forward, in both LTR and RTL.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final forward = rtl ? velocity > 0 : velocity < 0;
    unawaited(HapticFeedback.selectionClick());
    onCycle(forward ? 1 : -1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _moveDuration;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final peek = _peekFor(width);
        final behind = math.min(deck.length - 1, maxVisibleBehind);

        Widget positioned(int depth) {
          final card = deck[depth];
          final visibleDepth = math.min(depth, behind);
          final inset = width * 0.045 * visibleDepth;
          final isFront = depth == 0;
          final cardWidth = width - inset * 2;

          final face = AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            foregroundDecoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.28 * visibleDepth),
              borderRadius: BorderRadius.circular(
                PaymentCardView.radiusFor(cardWidth),
              ),
            ),
            child: FlippableCard(card: card, enabled: isFront),
          );

          return AnimatedPositioned(
            // The key lets each card keep its state (and animate) while the
            // deck order changes.
            key: ValueKey(card.id),
            duration: duration,
            curve: Curves.easeOutCubic,
            top: (behind - visibleDepth) * peek,
            left: inset,
            right: inset,
            child: isFront
                ? GestureDetector(
                    onHorizontalDragEnd: (details) =>
                        _onSwipe(context, details),
                    child: face,
                  )
                : Semantics(
                    button: true,
                    label: l10n.showCardFromBank(card.bankName),
                    excludeSemantics: true,
                    child: GestureDetector(
                      // The card face ignores pointers, so the detector
                      // must catch taps itself instead of deferring to it.
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        unawaited(HapticFeedback.selectionClick());
                        onSelect(card.id);
                      },
                      child: IgnorePointer(child: face),
                    ),
                  ),
          );
        }

        return SizedBox(
          height: heightFor(width, deck.length),
          child: Stack(
            clipBehavior: Clip.none,
            // Painted back to front, so the front card is drawn last.
            children: [
              for (var depth = deck.length - 1; depth >= 0; depth--)
                positioned(depth),
            ],
          ),
        );
      },
    );
  }
}
