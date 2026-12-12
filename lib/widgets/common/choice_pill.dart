import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

/// One option in a pick-one group.
class ChoicePill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  const ChoicePill({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AppColors.onGold
        : onTap == null
            ? AppColors.outline
            : AppColors.text;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.gold : AppColors.surface,
        shape: StadiumBorder(side: BorderSide(color: selected ? AppColors.gold : AppColors.outline)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Text(label, style: TextStyle(fontSize: 13.5, height: 1.4, fontWeight: FontWeight.w600, color: color)),
          ),
        ),
      ),
    );
  }
}
