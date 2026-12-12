import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

/// Base of the hand-drawn cinema icons. Subclasses draw on a 32 x 32 grid.
abstract class VintageIconPainter extends CustomPainter {
  /// 0 is plain line art in [rest] colour, 1 is glowing gold and teal.
  final double lit;

  /// Progress of the icon's own little animation. 1 is the resting picture.
  final double motion;
  final Color rest;
  const VintageIconPainter(this.lit, this.motion, [this.rest = AppColors.textMuted]);

  static const _grid = 32.0;
  static const _gold = [Color(0xFFFFD98A), AppColors.gold, Color(0xFFE08A2B)];
  static const _teal = Color(0xFF5FD9CC);

  /// [line] is the main outline, [accent] the small details.
  void draw(Canvas canvas, Paint line, Paint accent);

  Paint _stroke() => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.7
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _grid, size.height / _grid);
    if (lit > 0) {
      const glow = MaskFilter.blur(BlurStyle.normal, 2.5);
      draw(
        canvas,
        _stroke()
          ..color = AppColors.gold.withValues(alpha: 0.55 * lit)
          ..maskFilter = glow,
        _stroke()
          ..color = AppColors.teal.withValues(alpha: 0.55 * lit)
          ..maskFilter = glow,
      );
    }
    draw(
      canvas,
      _stroke()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [for (final c in _gold) Color.lerp(rest, c, lit)!],
        ).createShader(const Rect.fromLTWH(0, 0, _grid, _grid)),
      _stroke()..color = Color.lerp(rest, _teal, lit)!,
    );
  }

  /// A filled copy of [p] for dots and small holes.
  Paint filled(Paint p) => Paint()
    ..color = p.color
    ..shader = p.shader
    ..maskFilter = p.maskFilter;

  /// Runs [body] turned by [angle] around [pivot].
  void turned(Canvas canvas, Offset pivot, double angle, VoidCallback body) {
    canvas
      ..save()
      ..translate(pivot.dx, pivot.dy)
      ..rotate(angle)
      ..translate(-pivot.dx, -pivot.dy);
    body();
    canvas.restore();
  }

  /// Runs [body] scaled by [scale] around [pivot].
  void scaled(Canvas canvas, Offset pivot, double scale, VoidCallback body) {
    canvas
      ..save()
      ..translate(pivot.dx, pivot.dy)
      ..scale(scale)
      ..translate(-pivot.dx, -pivot.dy);
    body();
    canvas.restore();
  }

  /// Runs [body] moved by [by].
  void moved(Canvas canvas, Offset by, VoidCallback body) {
    canvas
      ..save()
      ..translate(by.dx, by.dy);
    body();
    canvas.restore();
  }

  @override
  bool shouldRepaint(VintageIconPainter old) => old.lit != lit || old.motion != motion || old.rest != rest;
}
