import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/branding/app_icon_badge.dart';

class AdminMenuHeader extends StatelessWidget {
  const AdminMenuHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Row(
        children: [
          AppIconBadge(size: 56),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Admin Studio', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text('Thirai Alai control room', style: TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
