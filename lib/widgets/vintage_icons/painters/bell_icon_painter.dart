import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Old theatre bell. It swings and the clapper follows.
class BellIconPainter extends VintageIconPainter {
  const BellIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    const hook = Offset(16, 4.5);
    final swing = math.sin(motion * math.pi * 5) * (1 - motion);
    canvas.drawCircle(hook, 2, line);
    turned(canvas, hook, 0.4 * swing, () {
      canvas
        ..drawPath(
          Path()
            ..moveTo(16, 6.8)
            ..cubicTo(8.5, 6.8, 8.8, 14, 8.2, 18)
            ..quadraticBezierTo(7.8, 21, 4.8, 23.8)
            ..lineTo(27.2, 23.8)
            ..quadraticBezierTo(24.2, 21, 23.8, 18)
            ..cubicTo(23.2, 14, 23.5, 6.8, 16, 6.8)
            ..close(),
          line,
        )
        ..drawLine(const Offset(9.2, 19.4), const Offset(22.8, 19.4), accent)
        ..drawArc(Rect.fromCircle(center: const Offset(15.6, 14), radius: 4), 3.4, 1.1, false, accent);
      moved(canvas, Offset(-4 * swing, 0), () => canvas.drawCircle(const Offset(16, 27), 2, filled(accent)));
    });
  }
}
