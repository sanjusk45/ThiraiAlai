import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/vintage_icons/vintage_icon.dart';

/// The open page is lit by a lamp on its left edge.
class AdminMenuTile extends StatelessWidget {
  final String label;
  final VintageIconBuilder icon;
  final bool selected;
  final VoidCallback onTap;
  const AdminMenuTile({super.key, required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceHigh,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gold.withValues(alpha: selected ? 0.34 : 0),
              AppColors.gold.withValues(alpha: selected ? 0.04 : 0),
            ],
          ),
          border: Border(left: BorderSide(width: 4, color: selected ? AppColors.gold : Colors.transparent)),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                VintageIcon(icon, selected: selected, size: 28, color: AppColors.text),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: selected ? AppColors.gold : AppColors.text,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
