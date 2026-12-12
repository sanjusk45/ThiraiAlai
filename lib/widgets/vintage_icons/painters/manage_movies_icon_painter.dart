import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Strip of film. The film runs through.
class ManageMoviesIconPainter extends VintageIconPainter {
  const ManageMoviesIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    const gap = 5.2;
    canvas
      ..drawRRect(RRect.fromLTRBR(2.5, 6, 29.5, 26, const Radius.circular(1.5)), line)
      ..save()
      ..clipRect(const Rect.fromLTRB(3.4, 6.9, 28.6, 25.1));
    final shift = Curves.easeInOut.transform(motion) * gap * 2 % gap;
    for (var x = 0.4; x < 32; x += gap) {
      for (final y in const [9.2, 22.8]) {
        canvas.drawRect(Rect.fromCenter(center: Offset(x + shift, y), width: 2.2, height: 1.8), filled(line));
      }
    }
    canvas
      ..restore()
      ..drawLine(const Offset(2.5, 12), const Offset(29.5, 12), line)
      ..drawLine(const Offset(2.5, 20), const Offset(29.5, 20), line)
      ..drawPath(
        Path()
          ..moveTo(14.4, 13.7)
          ..lineTo(18.4, 16)
          ..lineTo(14.4, 18.3)
          ..close(),
        accent,
      );
  }
}
