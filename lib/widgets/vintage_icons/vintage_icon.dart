import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import 'vintage_icon_painter.dart';

/// Makes one frame of an icon, e.g. `HomeIconPainter.new`.
typedef VintageIconBuilder = VintageIconPainter Function(double lit, double motion, [Color rest]);

/// An animated cinema icon. It lights up when [selected] and plays its motion
/// when it appears and each time it gets selected.
class VintageIcon extends StatefulWidget {
  final VintageIconBuilder icon;
  final bool selected;

  /// Keeps moving, e.g. the reel while something downloads.
  final bool loop;
  final double size;
  final Color color;
  const VintageIcon(
    this.icon, {
    super.key,
    this.selected = false,
    this.loop = false,
    this.size = 30,
    this.color = AppColors.textMuted,
  });

  @override
  State<VintageIcon> createState() => _VintageIconState();
}

class _VintageIconState extends State<VintageIcon> with TickerProviderStateMixin {
  late final _light = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
    value: widget.selected ? 1 : 0,
  );
  late final _motion = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = MediaQuery.disableAnimationsOf(context);
    if (still != _still || _motion.value == 0) {
      _still = still;
      _play();
    }
  }

  @override
  void didUpdateWidget(VintageIcon old) {
    super.didUpdateWidget(old);
    if (widget.selected != old.selected) widget.selected ? _light.forward() : _light.reverse();
    if (widget.loop != old.loop || (widget.selected && !old.selected)) _play();
  }

  void _play() {
    if (_still) {
      _motion.value = 1;
    } else if (widget.loop) {
      _motion.repeat(period: const Duration(milliseconds: 1600));
    } else {
      _motion.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _light.dispose();
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_light, _motion]),
        builder: (_, _) => CustomPaint(
          size: Size.square(widget.size),
          painter: widget.icon(_light.value, _motion.value, widget.color),
        ),
      ),
    );
  }
}
