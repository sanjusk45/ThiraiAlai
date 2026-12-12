import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Magnifying glass over a strip of film. The glass looks around.
class SearchIconPainter extends VintageIconPainter {
  const SearchIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    canvas.drawPath(
      Path()
        ..moveTo(9, 4.5)
        ..lineTo(3.5, 4.5)
        ..lineTo(3.5, 24)
        ..lineTo(11, 24),
      line,
    );
    for (final y in const [9.0, 14.2, 19.4]) {
      canvas.drawRect(Rect.fromCenter(center: Offset(6.6, y), width: 1.8, height: 2.2), filled(accent));
    }
    final a = motion * math.pi * 2;
    moved(canvas, Offset(math.cos(a) - 1, math.sin(a)) * 2.2, () {
      canvas
        ..drawCircle(const Offset(18, 14), 8.5, line)
        ..drawLine(const Offset(24.3, 20.3), const Offset(29, 27.5), line)
        ..drawLine(const Offset(25.6, 19.3), const Offset(30, 26.2), line)
        ..drawArc(Rect.fromCircle(center: const Offset(18, 14), radius: 5), 3.4, 1.3, false, accent);
    });
  }
}
