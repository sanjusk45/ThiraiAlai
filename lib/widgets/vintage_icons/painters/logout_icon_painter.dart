import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Exit door. The arrow walks out.
class LogoutIconPainter extends VintageIconPainter {
  const LogoutIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    canvas.drawPath(
      Path()
        ..moveTo(18, 10)
        ..lineTo(18, 4)
        ..lineTo(4, 4)
        ..lineTo(4, 28)
        ..lineTo(18, 28)
        ..lineTo(18, 22),
      line,
    );
    moved(canvas, Offset(-5 * (1 - Curves.easeOutBack.transform(motion)), 0), () {
      canvas
        ..drawLine(const Offset(11, 16), const Offset(28, 16), accent)
        ..drawPath(
          Path()
            ..moveTo(23.5, 11.5)
            ..lineTo(28, 16)
            ..lineTo(23.5, 20.5),
          accent,
        );
    });
  }
}
