import 'package:material_ui/material_ui.dart';

/// Title printed on a drawn poster.
class DrawnTitle extends StatelessWidget {
  final String title;
  const DrawnTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.center,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Color(0xCC000000)],
        ),
      ),
      child: FractionallySizedBox(
        alignment: const Alignment(0, 0.88),
        widthFactor: 0.84,
        heightFactor: 0.2,
        child: FittedBox(
          alignment: Alignment.bottomCenter,
          child: Text(
            title.toUpperCase().replaceAll(' ', '\n'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 20, height: 1.05, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
        ),
      ),
    );
  }
}
