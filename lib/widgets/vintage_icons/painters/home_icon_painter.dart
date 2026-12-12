import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Old cinema house. The play sign pops out.
class HomeIconPainter extends VintageIconPainter {
  const HomeIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    canvas
      ..drawPath(
        Path()
          ..moveTo(2.5, 16)
          ..lineTo(16, 4)
          ..lineTo(29.5, 16),
        line,
      )
      ..drawPath(
        Path()
          ..moveTo(6.5, 13.5)
          ..lineTo(6.5, 28)
          ..lineTo(25.5, 28)
          ..lineTo(25.5, 13.5),
        line,
      )
      ..drawPath(
        Path()
          ..moveTo(21.5, 8)
          ..lineTo(21.5, 4.5)
          ..lineTo(25, 4.5)
          ..lineTo(25, 11),
        line,
      );
    scaled(canvas, const Offset(15.6, 19.4), 0.2 + 0.8 * Curves.elasticOut.transform(motion), () {
      canvas.drawPath(
        Path()
          ..moveTo(13.3, 15.2)
          ..lineTo(20, 19.4)
          ..lineTo(13.3, 23.6)
          ..close(),
        accent,
      );
    });
  }
}
