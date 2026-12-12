import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/common/choice_pill.dart';

class PillGroup extends StatelessWidget {
  final String title;
  final List<String> options;
  final Set<String> disabled;
  final String selected;
  final ValueChanged<String> onSelect;
  const PillGroup({
    super.key,
    required this.title,
    required this.options,
    this.disabled = const {},
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final o in options)
              ChoicePill(label: o, selected: o == selected, onTap: disabled.contains(o) ? null : () => onSelect(o)),
          ],
        ),
      ],
    );
  }
}
