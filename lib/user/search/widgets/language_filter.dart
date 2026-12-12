import 'package:material_ui/material_ui.dart';

import '../../../widgets/common/choice_pill.dart';

class LanguageFilter extends StatelessWidget {
  final List<String> languages;
  final String? selected;
  final ValueChanged<String?> onSelect;
  const LanguageFilter({super.key, required this.languages, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          for (final l in <String?>[null, ...languages])
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoicePill(label: l ?? 'All', selected: l == selected, onTap: () => onSelect(l)),
            ),
        ],
      ),
    );
  }
}
