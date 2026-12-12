import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/settings/storage_location.dart';
import '../../../state/settings_state.dart';
import '../widgets/pill_setting.dart';
import '../widgets/settings_group.dart';

class DownloadSection extends StatelessWidget {
  const DownloadSection({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsState>();
    return SettingsGroup(
      title: 'Download settings',
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.wifi_rounded),
          title: const Text('Download on Wi-Fi only'),
          value: settings.wifiOnly,
          onChanged: settings.setWifiOnly,
        ),
        PillSetting<String?>(
          icon: Icons.high_quality_outlined,
          title: 'Default download quality',
          options: {null: 'Ask every time', for (final q in SettingsState.defaultQualities) q: q},
          selected: settings.defaultQuality,
          onSelect: settings.setDefaultQuality,
        ),
        PillSetting<StorageLocation>(
          icon: Icons.sd_card_outlined,
          title: 'Storage location',
          options: {for (final l in StorageLocation.values) l: l.label},
          selected: settings.location,
          onSelect: settings.setLocation,
        ),
      ],
    );
  }
}
