import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../models/movie/art_motif.dart';

/// Draws a simple layered landscape, used while a movie has no image URL.
class ScenePainter extends CustomPainter {
  final ArtMotif motif;
  final double hue;
  const ScenePainter({required this.motif, required this.hue});

  Color _tone(double shift, double saturation, double lightness) =>
      HSLColor.fromAHSL(1, (hue + shift) % 360, saturation, lightness).toColor();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_tone(0, 0.55, 0.14), _tone(8, 0.5, 0.34), _tone(28, 0.7, 0.62)],
          stops: const [0, 0.45, 0.8],
        ).createShader(rect),
    );
    _disc(canvas, size);
    switch (motif) {
      case ArtMotif.waves:
        _waves(canvas, size);
      case ArtMotif.city:
        _city(canvas, size);
      case ArtMotif.peaks:
        _peaks(canvas, size);
      case ArtMotif.forest:
        _forest(canvas, size);
      case ArtMotif.road:
        _road(canvas, size);
    }
  }

  void _disc(Canvas canvas, Size s) {
    final r = s.shortestSide * 0.2;
    final c = Offset(s.width * 0.66, s.height * 0.36);
    canvas.drawCircle(c, r * 1.7, Paint()..color = _tone(34, 0.85, 0.75).withValues(alpha: 0.14));
    canvas.drawCircle(c, r, Paint()..color = _tone(34, 0.85, 0.8));
  }

  void _layer(Canvas canvas, Size s, double Function(double t) top, Color color) {
    final path = Path()..moveTo(0, s.height);
    for (var i = 0; i <= 80; i++) {
      final t = i / 80;
      path.lineTo(t * s.width, top(t) * s.height);
    }
    path
      ..lineTo(s.width, s.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _waves(Canvas canvas, Size s) {
    final cycles = s.width > s.height ? 4.0 : 2.0;
    for (var i = 0; i < 4; i++) {
      _layer(
        canvas,
        s,
        (t) => 0.52 + i * 0.11 + 0.03 * math.sin(t * math.pi * 2 * (cycles - i * 0.3) + i * 1.8),
        _tone(-6.0 * i, 0.55, 0.34 - i * 0.07),
      );
    }
    // Small boat on the second wave.
    final b = Offset(s.width * 0.3, s.height * 0.6);
    final u = s.shortestSide * 0.1;
    final dark = Paint()..color = _tone(0, 0.4, 0.07);
    canvas.drawPath(
      Path()
        ..moveTo(b.dx - u, b.dy)
        ..quadraticBezierTo(b.dx, b.dy + u * 0.8, b.dx + u * 1.3, b.dy - u * 0.15)
        ..close(),
      dark,
    );
    canvas.drawPath(
      Path()
        ..moveTo(b.dx, b.dy - u * 0.1)
        ..lineTo(b.dx, b.dy - u * 2)
        ..lineTo(b.dx + u, b.dy - u * 0.2)
        ..close(),
      dark,
    );
  }

  void _city(Canvas canvas, Size s) {
    final rnd = math.Random(hue.round());
    for (var layer = 0; layer < 2; layer++) {
      final wall = Paint()..color = _tone(0, 0.4, layer == 0 ? 0.22 : 0.08);
      final lamp = Paint()..color = _tone(40, 0.9, 0.7).withValues(alpha: 0.85);
      final unit = s.shortestSide * (layer == 0 ? 0.13 : 0.18);
      var x = -unit * 0.3;
      while (x < s.width) {
        final w = unit * (0.7 + rnd.nextDouble() * 0.6);
        final top = s.height * ((layer == 0 ? 0.42 : 0.56) + rnd.nextDouble() * 0.16);
        canvas.drawRect(Rect.fromLTRB(x, top, x + w, s.height), wall);
        if (layer == 1) {
          final g = w / 5;
          for (var row = 0; row < 8; row++) {
            for (var col = 0; col < 2; col++) {
              if (rnd.nextDouble() < 0.45) {
                canvas.drawRect(Rect.fromLTWH(x + g * (1 + col * 2), top + g * (1 + row * 1.9), g, g), lamp);
              }
            }
          }
        }
        x += w + unit * 0.06;
      }
    }
  }

  void _peaks(Canvas canvas, Size s) {
    double ridge(double t, double f, double p) => (((t * f + p) % 1) * 2 - 1).abs();
    final f = s.width > s.height ? 1.7 : 1.0;
    _layer(canvas, s, (t) => 0.42 + 0.22 * ridge(t, 1.4 * f, 0.1), _tone(0, 0.35, 0.36));
    _layer(canvas, s, (t) => 0.54 + 0.2 * ridge(t, 1.9 * f, 0.45), _tone(-8, 0.4, 0.22));
    _layer(canvas, s, (t) => 0.74 + 0.06 * math.sin(t * 7), _tone(-14, 0.45, 0.1));
  }

  void _forest(Canvas canvas, Size s) {
    _layer(canvas, s, (t) => 0.55 + 0.05 * math.sin(t * 6 + 1), _tone(0, 0.35, 0.3));
    final rnd = math.Random(hue.round());
    for (var layer = 0; layer < 2; layer++) {
      final paint = Paint()..color = _tone(0, 0.45, layer == 0 ? 0.18 : 0.07);
      final unit = s.shortestSide * (layer == 0 ? 0.13 : 0.2);
      for (var x = 0.0; x < s.width + unit; x += unit * 0.72) {
        final h = unit * (2.2 + rnd.nextDouble() * 1.4);
        final base = s.height * (layer == 0 ? 0.8 : 1.0);
        for (var k = 0; k < 3; k++) {
          final y = base - h * k * 0.27;
          final half = unit * (0.62 - k * 0.14);
          canvas.drawPath(
            Path()
              ..moveTo(x - half, y)
              ..lineTo(x, y - h * 0.5)
              ..lineTo(x + half, y)
              ..close(),
            paint,
          );
        }
      }
      if (layer == 0) canvas.drawRect(Rect.fromLTRB(0, s.height * 0.79, s.width, s.height), paint);
    }
  }

  void _road(Canvas canvas, Size s) {
    _layer(canvas, s, (t) => 0.56 + 0.03 * math.sin(t * 9), _tone(0, 0.4, 0.3));
    _layer(canvas, s, (t) => 0.62, _tone(8, 0.45, 0.2));
    final cx = s.width * 0.5, top = s.height * 0.62;
    final half = s.shortestSide * 0.55;
    canvas.drawPath(
      Path()
        ..moveTo(cx - half * 0.04, top)
        ..lineTo(cx + half * 0.04, top)
        ..lineTo(cx + half, s.height)
        ..lineTo(cx - half, s.height)
        ..close(),
      Paint()..color = _tone(0, 0.25, 0.07),
    );
    final dash = Paint()..color = _tone(40, 0.9, 0.72);
    for (var i = 0; i < 5; i++) {
      final a = math.pow((i + 0.3) / 5, 1.8).toDouble(), b = math.pow((i + 0.75) / 5, 1.8).toDouble();
      final h = s.height - top;
      canvas.drawPath(
        Path()
          ..moveTo(cx - half * 0.035 * a, top + h * a)
          ..lineTo(cx + half * 0.035 * a, top + h * a)
          ..lineTo(cx + half * 0.035 * b, top + h * b)
          ..lineTo(cx - half * 0.035 * b, top + h * b)
          ..close(),
        dash,
      );
    }
  }

  @override
  bool shouldRepaint(ScenePainter old) => old.motif != motif || old.hue != hue;
}
