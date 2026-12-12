import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/common/choice_pill.dart';

/// A setting with a few choices shown as pills.
class PillSetting<T> extends StatelessWidget {
  final IconData icon;
  final String title;
  final Map<T, String> options;
  final T selected;
  final ValueChanged<T> onSelect;
  const PillSetting({
    super.key,
    required this.icon,
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.textMuted),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final MapEntry(:key, :value) in options.entries)
                      ChoicePill(label: value, selected: key == selected, onTap: () => onSelect(key)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
