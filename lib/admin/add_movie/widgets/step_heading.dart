import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/common/section_title.dart';

class StepHeading extends StatelessWidget {
  final int step;
  final String title;
  const StepHeading({super.key, required this.step, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: AppColors.teal,
            child: Text('$step', style: const TextStyle(color: AppColors.background, fontSize: 13, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 10),
          Expanded(child: SectionTitle(title)),
        ],
      ),
    );
  }
}
