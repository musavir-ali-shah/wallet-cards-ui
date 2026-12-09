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

  /// Corner radius at a given card width, so other widgets (deck shading,
  /// skeletons) can match the card's corners exactly.
  static double radiusFor(double width) => 22 * _scaleFor(width);

  final PaymentCard card;

  @override
  State<PaymentCardView> createState() => _PaymentCardViewState();
}

double _scaleFor(double width) => (width / 340).clamp(0.7, 1.4);

class _PaymentCardViewState extends State<PaymentCardView> {
  // Only this card cares whether its number is visible, so plain local state
  // is enough; no provider needed.
  bool _numberVisible = false;

  @override
  Widget build(BuildContext context) {
    final frozen = widget.card.controls.frozen;
    return AspectRatio(
      aspectRatio: PaymentCardView.aspectRatio,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = _scaleFor(constraints.maxWidth);
          return _CardSurface(
            skin: widget.card.skin,
            scale: scale,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _CardFace(
                  card: widget.card,
                  scale: scale,
                  numberVisible: _numberVisible,
                  onToggleNumber: () =>
                      setState(() => _numberVisible = !_numberVisible),
                ),
                IgnorePointer(
                  // Fades in and out, and is not built at all for cards
                  // that aren't frozen.
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: frozen
                        ? _FrozenOverlay(scale: scale)
                        : const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Back face: magnetic stripe, signature strip with the CVV, and the bank.
class PaymentCardBackView extends StatelessWidget {
  const PaymentCardBackView({required this.card, super.key});

  final PaymentCard card;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AspectRatio(
      aspectRatio: PaymentCardView.aspectRatio,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = _scaleFor(constraints.maxWidth);
          final styles = context.textStyles;
          return _CardSurface(
            skin: card.skin,
            scale: scale,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 22 * scale),
                  Container(height: 40 * scale, color: const Color(0xFF050505)),
                  SizedBox(height: 18 * scale),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20 * scale),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 34 * scale,
                            decoration: BoxDecoration(
                              color: _cardInk.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(4 * scale),
                            ),
                          ),
                        ),
                        SizedBox(width: 10 * scale),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.cardCvv,
                              style: styles.labelSmall?.copyWith(
                                color: _cardLabel,
                                fontSize: 11 * scale,
                              ),
                            ),
                            Text(
                              card.cvv,
                              style: AppTypography.tabular(
                                styles.titleMedium!.copyWith(
                                  color: _cardInk,
                                  fontSize: 18 * scale,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      20 * scale,
                      0,
                      20 * scale,
                      18 * scale,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            card.bankName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: styles.titleSmall?.copyWith(
                              color: _cardInk,
                              fontSize: 14 * scale,
                            ),
                          ),
                        ),
                        _NetworkMark(network: card.network, scale: scale),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FrozenOverlay extends StatelessWidget {
  const _FrozenOverlay({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF0A0A0A).withValues(alpha: 0.6),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 14 * scale,
            vertical: 8 * scale,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1C1C),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: _cardInk.withValues(alpha: 0.15)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.snowflake, color: _cardInk, size: 16 * scale),
              SizedBox(width: 6 * scale),
              Text(
                AppLocalizations.of(context).cardFrozen,
                style: context.textStyles.labelMedium?.copyWith(
                  color: _cardInk,
                  fontSize: 13 * scale,
                ),
              ),
            ],
          ),
        ),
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
