import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/features/wallet/domain/payment_card.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Front face of a payment card. Uses the ISO card ratio (85.6 × 54 mm) so it
/// scales with the available width, and stays dark in light mode like a
/// physical card would.
class PaymentCardView extends StatefulWidget {
  const PaymentCardView({required this.card, super.key});

  static const aspectRatio = 1.586;

  final PaymentCard card;

  @override
  State<PaymentCardView> createState() => _PaymentCardViewState();
}

class _PaymentCardViewState extends State<PaymentCardView> {
  // Only this card cares whether its number is visible, so plain local state
  // is enough; no provider needed.
  bool _numberVisible = false;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: PaymentCardView.aspectRatio,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = (constraints.maxWidth / 340).clamp(0.7, 1.4);
          return _CardSurface(
            skin: widget.card.skin,
            scale: scale,
            child: _CardFace(
              card: widget.card,
              scale: scale,
              numberVisible: _numberVisible,
              onToggleNumber: () =>
                  setState(() => _numberVisible = !_numberVisible),
            ),
          );
        },
      ),
    );
  }
}

class _SkinColors {
  const _SkinColors(this.base, this.glow);

  factory _SkinColors.of(CardSkin skin) => switch (skin) {
    CardSkin.olive => const _SkinColors(Color(0xFF0F100C), Color(0xFF55691A)),
    CardSkin.teal => const _SkinColors(Color(0xFF0B100F), Color(0xFF17594C)),
    CardSkin.graphite => const _SkinColors(
      Color(0xFF101010),
      Color(0xFF45454A),
    ),
  };

  final Color base;
  final Color glow;
}

const _cardInk = Color(0xFFF5F5F2);
const _cardLabel = Color(0xFF9A9A95);

class _CardSurface extends StatelessWidget {
  const _CardSurface({
    required this.skin,
    required this.scale,
    required this.child,
  });

  final CardSkin skin;
  final double scale;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final skinColors = _SkinColors.of(skin);
    final radius = BorderRadius.circular(22 * scale);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: skinColors.base,
        borderRadius: radius,
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(1.1, 1.25),
                  radius: 1.1,
                  colors: [
                    skinColors.glow,
                    skinColors.glow.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: const Alignment(0.2, 0.2),
                  colors: [
                    Colors.white.withValues(alpha: 0.06),
                    Colors.white.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}

class _CardFace extends StatelessWidget {
  const _CardFace({
    required this.card,
    required this.scale,
    required this.numberVisible,
    required this.onToggleNumber,
  });

  final PaymentCard card;
  final double scale;
  final bool numberVisible;
  final VoidCallback onToggleNumber;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final styles = context.textStyles;
    final label = styles.labelSmall?.copyWith(
      color: _cardLabel,
      fontSize: 11 * scale,
    );
    final value = AppTypography.tabular(
      styles.titleMedium!.copyWith(color: _cardInk, fontSize: 17 * scale),
    );

    // A card is a physical object: its layout stays left-to-right in Arabic.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: EdgeInsets.all(20 * scale),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _NetworkMark(network: card.network, scale: scale),
                  const Spacer(),
                  Icon(LucideIcons.nfc, color: _cardInk, size: 22 * scale),
                ],
              ),
              const Spacer(),
              Text(l10n.cardNumber, style: label),
              Row(
                children: [
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      layoutBuilder: (current, previous) => Stack(
                        alignment: AlignmentDirectional.centerStart,
                        children: [...previous, ?current],
                      ),
                      child: Text(
                        numberVisible ? card.groupedNumber : card.maskedNumber,
                        key: ValueKey(numberVisible),
                        style: value.copyWith(letterSpacing: 1.2),
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                        softWrap: false,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: onToggleNumber,
                    visualDensity: VisualDensity.compact,
                    tooltip: numberVisible
                        ? l10n.hideCardNumber
                        : l10n.showCardNumber,
                    icon: Icon(
                      numberVisible ? LucideIcons.eyeOff : LucideIcons.eye,
                      color: _cardLabel,
                      size: 20 * scale,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8 * scale),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: _LabeledValue(
                      label: l10n.cardholderName,
                      value: card.holderName,
                      labelStyle: label,
                      valueStyle: value,
                    ),
                  ),
                  _LabeledValue(
                    label: l10n.cardExpiry,
                    value: card.expiry,
                    labelStyle: label,
                    valueStyle: value,
                    alignEnd: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LabeledValue extends StatelessWidget {
  const _LabeledValue({
    required this.label,
    required this.value,
    required this.labelStyle,
    required this.valueStyle,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final TextStyle? labelStyle;
  final TextStyle valueStyle;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: labelStyle, maxLines: 1),
        Text(
          value,
          style: valueStyle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

/// Network marks drawn in monochrome instead of using brand logo assets.
class _NetworkMark extends StatelessWidget {
  const _NetworkMark({required this.network, required this.scale});

  final CardNetwork network;
  final double scale;

  @override
  Widget build(BuildContext context) {
    switch (network) {
      case CardNetwork.visa:
        return Text(
          'VISA',
          style: context.textStyles.titleLarge?.copyWith(
            color: _cardInk,
            fontSize: 22 * scale,
            fontWeight: FontWeight.w800,
            fontStyle: FontStyle.italic,
            letterSpacing: 0.5,
          ),
        );
      case CardNetwork.mastercard:
        final size = 24 * scale;
        return SizedBox(
          width: size * 1.6,
          height: size,
          child: Stack(
            children: [
              _Circle(size: size, color: _cardInk.withValues(alpha: 0.9)),
              PositionedDirectional(
                start: size * 0.6,
                child: _Circle(
                  size: size,
                  color: _cardInk.withValues(alpha: 0.45),
                ),
              ),
            ],
          ),
        );
    }
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
