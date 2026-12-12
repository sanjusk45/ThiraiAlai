import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/vintage_icons/vintage_icon.dart';

class BottomBarItem extends StatelessWidget {
  final String label;
  final VintageIconBuilder icon;
  final bool selected;

  /// Number on the icon; hidden when 0. The icon keeps moving meanwhile.
  final int badge;
  final VoidCallback onTap;
  const BottomBarItem({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    this.badge = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkResponse(
        onTap: onTap,
        radius: 40,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Badge(
              isLabelVisible: badge > 0,
              label: Text('$badge'),
              child: VintageIcon(icon, selected: selected, loop: badge > 0),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                color: selected ? AppColors.gold : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
