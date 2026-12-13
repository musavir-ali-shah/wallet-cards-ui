import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// Lime seal that pops in, then draws its check mark: the one celebratory
/// moment of the flow. Shown complete at once when the system asks for
/// reduced motion.
class SuccessBadge extends StatefulWidget {
  const SuccessBadge({this.size = 96, super.key});

  final double size;

  @override
  State<SuccessBadge> createState() => _SuccessBadgeState();
}

class _SuccessBadgeState extends State<SuccessBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  late final Animation<double> _scale = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, 0.6, curve: Curves.elasticOut),
  );

  late final Animation<double> _check = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.45, 1, curve: Curves.easeOutCubic),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.isDismissed) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final size = widget.size;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size * 1.5,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Soft halo so the badge doesn't look pasted on the background.
            FadeTransition(
              opacity: _scale.drive(Tween(begin: 0, end: 1)),
              child: Container(
                width: size * 1.5,
                height: size * 1.5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.accent.withValues(alpha: 0.08),
                ),
              ),
            ),
            ScaleTransition(
              scale: _scale,
              child: Container(
                width: size,
                height: size,
                decoration: ShapeDecoration(
                  color: colors.accent,
                  shape: const StarBorder(
                    points: 12,
                    innerRadiusRatio: 0.86,
                    pointRounding: 0.6,
                    valleyRounding: 0.4,
                  ),
                ),
                child: CustomPaint(
                  painter: _CheckPainter(
                    progress: _check,
                    color: colors.onAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Draws the first [progress] fraction of a check mark.
class _CheckPainter extends CustomPainter {
  _CheckPainter({required this.progress, required this.color})
    : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.32, size.height * 0.52)
      ..lineTo(size.width * 0.45, size.height * 0.64)
      ..lineTo(size.width * 0.69, size.height * 0.39);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(
        metric.extractPath(0, metric.length * progress.value),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) => oldDelegate.color != color;
}
