import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Old control-room meter. The needle swings up.
class DashboardIconPainter extends VintageIconPainter {
  const DashboardIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    const hub = Offset(16, 20);
    Offset at(double angle, double r) => hub + Offset(math.cos(angle), math.sin(angle)) * r;

    canvas
      ..drawPath(
        Path()
          ..moveTo(3, 25.5)
          ..lineTo(3, 20)
          ..arcToPoint(const Offset(29, 20), radius: const Radius.circular(13))
          ..lineTo(29, 25.5)
          ..close(),
        line,
      )
      ..drawLine(const Offset(8, 28.8), const Offset(24, 28.8), line);
    // Scale marks.
    for (var i = 0; i < 5; i++) {
      final a = math.pi + math.pi * (0.1 + i * 0.2);
      canvas.drawLine(at(a, 9.6), at(a, 8.2), line);
    }
    final swing = Curves.elasticOut.transform(motion);
    canvas
      ..drawLine(hub, at(math.pi * (1.08 + 0.6 * swing), 7), accent)
      ..drawCircle(hub, 1.6, filled(accent));
  }
}
