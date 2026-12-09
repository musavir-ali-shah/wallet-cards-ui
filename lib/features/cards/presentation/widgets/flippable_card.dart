import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/widgets/payment_card_view.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// A payment card that turns over in 3D when tapped, to show the CVV.
/// When [enabled] becomes false (the card moved to the back of the deck) it
/// turns back to its front.
class FlippableCard extends StatefulWidget {
  const FlippableCard({required this.card, this.enabled = true, super.key});

  final PaymentCard card;
  final bool enabled;

  @override
  State<FlippableCard> createState() => _FlippableCardState();
}

class _FlippableCardState extends State<FlippableCard>
    with SingleTickerProviderStateMixin {
  static const _flipDuration = Duration(milliseconds: 450);

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _flipDuration,
  );
  late final Animation<double> _turn = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeInOutCubic,
  );

  bool get _showingBack =>
      _controller.status == AnimationStatus.forward ||
      _controller.status == AnimationStatus.completed;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _flipDuration;
  }

  @override
  void didUpdateWidget(FlippableCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled && _showingBack) _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    if (_showingBack) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    // Rebuild so the semantics label matches the side being shown.
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final front = PaymentCardView(card: widget.card);
    final back = PaymentCardBackView(card: widget.card);

    return Semantics(
      button: widget.enabled,
      label: _showingBack ? l10n.flipCardToFront : l10n.flipCardToBack,
      child: GestureDetector(
        onTap: widget.enabled ? _flip : null,
        child: AnimatedBuilder(
          animation: _turn,
          builder: (context, _) {
            final angle = _turn.value * math.pi;
            final pastHalf = angle > math.pi / 2;
            return Transform(
              alignment: Alignment.center,
              // The small perspective entry makes the near edge look bigger.
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateY(angle),
              child: pastHalf
                  ? Transform(
                      alignment: Alignment.center,
                      // Un-mirror the back face once it is facing the user.
                      transform: Matrix4.rotationY(math.pi),
                      child: back,
                    )
                  : front,
            );
          },
        ),
      ),
    );
  }
}
