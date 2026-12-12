import 'package:material_ui/material_ui.dart';

import 'lamp_painter.dart';

/// Lamp on the top edge of the bar. It slides to the open tab and flickers on
/// like an old bulb.
class LampLight extends StatefulWidget {
  final int index;
  final int count;
  const LampLight({super.key, required this.index, required this.count});

  @override
  State<LampLight> createState() => _LampLightState();
}

class _LampLightState extends State<LampLight> with SingleTickerProviderStateMixin {
  late final _power = AnimationController(vsync: this, duration: const Duration(milliseconds: 750), value: 1);

  static final _flicker = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.25, end: 0.25), weight: 35),
    TweenSequenceItem(tween: Tween(begin: 0.25, end: 1), weight: 12),
    TweenSequenceItem(tween: Tween(begin: 1, end: 0.35), weight: 13),
    TweenSequenceItem(tween: Tween(begin: 0.35, end: 1), weight: 40),
  ]);

  @override
  void didUpdateWidget(LampLight old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index && !MediaQuery.disableAnimationsOf(context)) _power.forward(from: 0);
  }

  @override
  void dispose() {
    _power.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedAlign(
        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        alignment: Alignment(-1 + 2 * widget.index / (widget.count - 1), -1),
        child: FractionallySizedBox(
          widthFactor: 1 / widget.count,
          heightFactor: 1,
          child: RepaintBoundary(
            child: AnimatedBuilder(
              animation: _power,
              builder: (_, _) => CustomPaint(painter: LampPainter(_flicker.transform(_power.value))),
            ),
          ),
        ),
      ),
    );
  }
}
