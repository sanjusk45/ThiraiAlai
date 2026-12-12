import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Old television with a plus. The antenna shakes.
class WebSeriesIconPainter extends VintageIconPainter {
  const WebSeriesIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    canvas
      ..drawRRect(RRect.fromLTRBR(3, 10, 29, 26.5, const Radius.circular(3)), line)
      ..drawRRect(RRect.fromLTRBR(6.5, 13.3, 21.5, 23.2, const Radius.circular(2.5)), line)
      ..drawCircle(const Offset(25.3, 15.5), 1, filled(line))
      ..drawCircle(const Offset(25.3, 20), 1, filled(line))
      ..drawLine(const Offset(9, 26.5), const Offset(7.5, 29.3), line)
      ..drawLine(const Offset(23, 26.5), const Offset(24.5, 29.3), line)
      ..drawLine(const Offset(14, 15.6), const Offset(14, 20.9), accent)
      ..drawLine(const Offset(11.4, 18.2), const Offset(16.6, 18.2), accent);
    turned(canvas, const Offset(16, 10), 0.35 * math.sin(motion * math.pi * 5) * (1 - motion), () {
      canvas
        ..drawLine(const Offset(16, 10), const Offset(10.5, 3), line)
        ..drawLine(const Offset(16, 10), const Offset(21.5, 3), line);
    });
  }
}
