import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Clapperboard with a plus. It claps.
class AddMovieIconPainter extends VintageIconPainter {
  const AddMovieIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    canvas
      ..drawRRect(RRect.fromLTRBR(3.5, 13, 28.5, 28, const Radius.circular(1.5)), line)
      ..drawLine(const Offset(16, 17), const Offset(16, 24), accent)
      ..drawLine(const Offset(12.5, 20.5), const Offset(19.5, 20.5), accent);
    turned(canvas, const Offset(3.5, 12.6), 0.21 * math.sin(motion * math.pi * 2).abs(), () {
      canvas
        ..drawPath(
          Path()
            ..moveTo(3.5, 12.6)
            ..lineTo(2.6, 8.2)
            ..lineTo(26.4, 3)
            ..lineTo(27.4, 7.4)
            ..close(),
          line,
        )
        ..drawLine(const Offset(9, 6.8), const Offset(12.4, 10.6), line)
        ..drawLine(const Offset(16.6, 5.1), const Offset(20, 9), line);
    });
  }
}
