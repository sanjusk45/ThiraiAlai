import 'package:material_ui/material_ui.dart';

import '../../config/app_config.dart';
import '../../theme/app_colors.dart';
import '../../widgets/layout/main_app_bar.dart';
import 'sections/account_section.dart';
import 'sections/download_section.dart';
import 'sections/notification_section.dart';
import 'sections/storage_section.dart';

/// A bottom tab for users. The admin opens it from the Profile page.
class SettingsScreen extends StatelessWidget {
  final bool fromProfile;
  const SettingsScreen({super.key, this.fromProfile = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: fromProfile
          ? AppBar(title: const Text('Settings'))
          : const MainAppBar(title: 'Settings', tamil: 'அமைப்புகள்'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: const [
          DownloadSection(),
          StorageSection(),
          NotificationSection(),
          AccountSection(),
          SizedBox(height: 20),
          Text(
            '${AppConfig.appName} ${AppConfig.version}',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
