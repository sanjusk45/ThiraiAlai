import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Film reel with a download arrow. The reel turns and the arrow drops.
class DownloadIconPainter extends VintageIconPainter {
  const DownloadIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    const center = Offset(12.5, 14);
    canvas
      ..drawCircle(center, 10, line)
      ..drawCircle(center, 1.4, filled(line))
      ..drawLine(const Offset(5, 28), const Offset(19, 28), line);
    turned(canvas, center, motion * math.pi * 2 / 5 * 2, () {
      for (var i = 0; i < 5; i++) {
        final a = -math.pi / 2 + i * math.pi * 2 / 5;
        canvas.drawCircle(center + Offset(math.cos(a), math.sin(a)) * 5.6, 1.9, line);
      }
    });
    moved(canvas, Offset(0, -3.5 * math.sin(motion * math.pi * 2).abs()), () {
      canvas
        ..drawLine(const Offset(26.5, 9), const Offset(26.5, 27.5), accent)
        ..drawPath(
          Path()
            ..moveTo(22.8, 23.6)
            ..lineTo(26.5, 27.8)
            ..lineTo(30.2, 23.6),
          accent,
        );
    });
  }
}
