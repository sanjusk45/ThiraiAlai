import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../vintage_icon_painter.dart';

/// Projector sprocket wheel. It turns half a round.
class SettingsIconPainter extends VintageIconPainter {
  const SettingsIconPainter(super.lit, super.motion, [super.rest]);

  @override
  void draw(Canvas canvas, Paint line, Paint accent) {
    const center = Offset(16, 16);
    const teeth = 8, step = math.pi * 2 / teeth;
    Offset at(double angle, double r) => center + Offset(math.cos(angle), math.sin(angle)) * r;

    final wheel = Path()..moveTo(at(-step * 0.27, 9.8).dx, at(-step * 0.27, 9.8).dy);
    for (var i = 0; i < teeth; i++) {
      final a = i * step;
      for (final p in [at(a - step * 0.17, 13.2), at(a + step * 0.17, 13.2), at(a + step * 0.27, 9.8)]) {
        wheel.lineTo(p.dx, p.dy);
      }
      wheel.arcToPoint(at(a + step * 0.73, 9.8), radius: const Radius.circular(9.8));
    }
    turned(canvas, center, Curves.easeOutBack.transform(motion) * math.pi, () => canvas.drawPath(wheel, line));
    canvas
      ..drawCircle(center, 4, accent)
      ..drawCircle(center, 1, filled(accent));
  }
}
