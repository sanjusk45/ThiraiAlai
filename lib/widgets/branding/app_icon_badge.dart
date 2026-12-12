import 'package:material_ui/material_ui.dart';

/// The vintage app icon with rounded corners.
class AppIconBadge extends StatelessWidget {
  final double size;
  const AppIconBadge({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.2),
      child: Image.asset('assets/images/app_icon.png', width: size, height: size, semanticLabel: 'Thirai Alai'),
    );
  }
}
