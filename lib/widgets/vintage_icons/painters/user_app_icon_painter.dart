import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Film projector. Its reels turn and the light comes on.
class UserAppIconPainter extends VintageIconPainter {
  const UserAppIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    for (final (center, r) in const [(Offset(7.8, 8.6), 4.6), (Offset(17.8, 8), 5.2)]) {
      canvas.drawCircle(center, r, line);
      turned(canvas, center, motion * math.pi, () {
        canvas
          ..drawLine(center - Offset(r * 0.5, 0), center + Offset(r * 0.5, 0), line)
          ..drawLine(center - Offset(0, r * 0.5), center + Offset(0, r * 0.5), line);
      });
    }
    canvas
      ..drawRRect(RRect.fromLTRBR(3.5, 14.5, 21, 25, const Radius.circular(1.8)), line)
      ..drawLine(const Offset(7.5, 25), const Offset(5.5, 29), line)
      ..drawLine(const Offset(17, 25), const Offset(19, 29), line);
    final reach = Curves.easeOut.transform(motion);
    for (final dy in const [-4.0, 0.0, 4.0]) {
      canvas.drawLine(Offset(24, 19.7 + dy * 0.45), Offset(24 + 5.5 * reach, 19.7 + dy * (0.45 + 0.75 * reach)), accent);
    }
  }
}
