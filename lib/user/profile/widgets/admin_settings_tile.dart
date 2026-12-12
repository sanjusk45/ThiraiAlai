import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../settings/settings_screen.dart';

/// The admin has no Settings tab, so Settings opens from here.
class AdminSettingsTile extends StatelessWidget {
  const AdminSettingsTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: const Icon(Icons.settings_outlined),
        title: const Text('Settings'),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => const SettingsScreen(fromProfile: true)),
        ),
      ),
    );
  }
}
