import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

/// Glowing strip at the top and the cone of light falling on the icon.
class LampPainter extends CustomPainter {
  /// Brightness, 0 to 1.
  final double power;
  const LampPainter(this.power);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    const half = 15.0;
    final reach = size.height * 0.8;
    final cone = Path()
      ..moveTo(cx - half, 0)
      ..lineTo(cx + half, 0)
      ..lineTo(cx + half * 2.1, reach)
      ..lineTo(cx - half * 2.1, reach)
      ..close();
    canvas
      ..drawPath(
        cone,
        Paint()
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4)
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.gold.withValues(alpha: 0.42 * power),
              AppColors.gold.withValues(alpha: 0.12 * power),
              AppColors.gold.withValues(alpha: 0),
            ],
            stops: const [0, 0.55, 1],
          ).createShader(Rect.fromLTWH(0, 0, size.width, reach)),
      )
      ..drawRRect(
        RRect.fromLTRBR(cx - half, -1, cx + half, 4, const Radius.circular(3)),
        Paint()
          ..color = AppColors.gold.withValues(alpha: 0.8 * power)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );
    const strip = LinearGradient(colors: [AppColors.teal, Color(0xFFFFE2A6), AppColors.gold]);
    final bar = Rect.fromLTRB(cx - half, 0, cx + half, 3);
    canvas.drawRRect(
      RRect.fromRectAndCorners(bar, bottomLeft: const Radius.circular(3), bottomRight: const Radius.circular(3)),
      Paint()
        ..shader = strip.createShader(bar)
        ..color = Colors.white.withValues(alpha: 0.4 + 0.6 * power),
    );
  }

  @override
  bool shouldRepaint(LampPainter old) => old.power != power;
}
