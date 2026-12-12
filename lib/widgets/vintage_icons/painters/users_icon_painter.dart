import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Two people in the cinema. The friend steps in.
class UsersIconPainter extends VintageIconPainter {
  const UsersIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    canvas
      ..drawCircle(const Offset(12, 10.5), 5, line)
      ..drawPath(
        Path()
          ..moveTo(3, 27)
          ..quadraticBezierTo(3, 18.5, 12, 18.5)
          ..quadraticBezierTo(21, 18.5, 21, 27)
          ..close(),
        line,
      );
    moved(canvas, Offset(5 * (1 - Curves.easeOutBack.transform(motion)), 0), () {
      canvas
        ..drawArc(Rect.fromCircle(center: const Offset(21.3, 11.5), radius: 4), -1.9, 3.9, false, accent)
        ..drawPath(
          Path()
            ..moveTo(23.2, 18.8)
            ..quadraticBezierTo(29.2, 20, 29.2, 27)
            ..lineTo(25, 27),
          accent,
        );
    });
  }
}
