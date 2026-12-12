import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Old cinema ticket with a bookmark. The ticket waves.
class MyListIconPainter extends VintageIconPainter {
  const MyListIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    const notch = Radius.circular(3);
    turned(canvas, const Offset(16, 16), 0.28 * math.sin(motion * math.pi * 4) * (1 - motion), () {
      canvas
        ..drawPath(
          Path()
            ..moveTo(3, 6)
            ..lineTo(29, 6)
            ..lineTo(29, 13)
            ..arcToPoint(const Offset(29, 19), radius: notch, clockwise: false)
            ..lineTo(29, 26)
            ..lineTo(3, 26)
            ..lineTo(3, 19)
            ..arcToPoint(const Offset(3, 13), radius: notch, clockwise: false)
            ..close(),
          line,
        )
        ..drawPath(
          Path()
            ..moveTo(12, 10.5)
            ..lineTo(20, 10.5)
            ..lineTo(20, 21.5)
            ..lineTo(16, 18.2)
            ..lineTo(12, 21.5)
            ..close(),
          accent,
        );
      for (final x in const [7.6, 24.4]) {
        for (final y in const [9.6, 22.4]) {
          canvas.drawCircle(Offset(x, y), 0.9, filled(line));
        }
      }
    });
  }
}
