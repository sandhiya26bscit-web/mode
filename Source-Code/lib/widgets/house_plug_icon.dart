import 'package:material_ui/material_ui.dart';

/// Smart-home (house-plug) vector icon that adapts to the active [IconTheme].
class HousePlugIcon extends StatelessWidget {
  const HousePlugIcon({
    super.key,
    this.filled = false,
    this.size,
  });

  final bool filled;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final resolvedSize = size ?? iconTheme.size ?? 24.0;
    final resolvedColor = iconTheme.color ?? Theme.of(context).colorScheme.onSurface;

    return Semantics(
      label: 'Smart home icon',
      child: SizedBox(
        width: resolvedSize,
        height: resolvedSize,
        child: CustomPaint(
          painter: _HousePlugPainter(
            color: resolvedColor,
            filled: filled,
          ),
        ),
      ),
    );
  }
}

class _HousePlugPainter extends CustomPainter {
  const _HousePlugPainter({
    required this.color,
    required this.filled,
  });

  final Color color;
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = (w * 0.085).clamp(1.5, 2.6)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // House outline (roof + walls)
    final housePath = Path()
      ..moveTo(w * 0.14, h * 0.48)
      ..lineTo(w * 0.50, h * 0.16)
      ..lineTo(w * 0.86, h * 0.48)
      ..moveTo(w * 0.24, h * 0.41)
      ..lineTo(w * 0.24, h * 0.84)
      ..lineTo(w * 0.76, h * 0.84)
      ..lineTo(w * 0.76, h * 0.41);

    if (filled) {
      final fillBody = Path()
        ..moveTo(w * 0.24, h * 0.42)
        ..lineTo(w * 0.50, h * 0.19)
        ..lineTo(w * 0.76, h * 0.42)
        ..lineTo(w * 0.76, h * 0.84)
        ..lineTo(w * 0.24, h * 0.84)
        ..close();
      canvas.drawPath(
        fillBody,
        Paint()
          ..color = color.withValues(alpha: 0.18)
          ..style = PaintingStyle.fill,
      );
    }

    canvas.drawPath(housePath, stroke);

    // Plug prongs inside house
    canvas.drawLine(
      Offset(w * 0.43, h * 0.46),
      Offset(w * 0.43, h * 0.55),
      stroke,
    );
    canvas.drawLine(
      Offset(w * 0.57, h * 0.46),
      Offset(w * 0.57, h * 0.55),
      stroke,
    );

    // Plug body + cord stem
    final plugRect = RRect.fromRectAndCorners(
      Rect.fromLTRB(w * 0.38, h * 0.55, w * 0.62, h * 0.70),
      bottomLeft: Radius.circular(w * 0.10),
      bottomRight: Radius.circular(w * 0.10),
      topLeft: Radius.circular(w * 0.03),
      topRight: Radius.circular(w * 0.03),
    );
    if (filled) {
      canvas.drawRRect(
        plugRect,
        Paint()
          ..color = color
          ..style = PaintingStyle.fill,
      );
    } else {
      canvas.drawRRect(plugRect, stroke);
    }

    canvas.drawLine(
      Offset(w * 0.50, h * 0.70),
      Offset(w * 0.50, h * 0.84),
      stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _HousePlugPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.filled != filled;
}
