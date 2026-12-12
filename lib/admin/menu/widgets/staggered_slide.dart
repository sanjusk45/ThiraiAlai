import 'package:material_ui/material_ui.dart';

/// Slides in from the left; a higher [order] starts later.
class StaggeredSlide extends StatelessWidget {
  final int order;
  final Widget child;
  const StaggeredSlide({super.key, required this.order, required this.child});

  @override
  Widget build(BuildContext context) {
    final delay = order * 70, total = delay + 350;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutCubic),
      builder: (_, v, child) =>
          Opacity(opacity: v, child: Transform.translate(offset: Offset(-40 * (1 - v), 0), child: child)),
      child: child,
    );
  }
}
