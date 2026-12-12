import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/settings_state.dart';
import '../widgets/settings_group.dart';

class NotificationSection extends StatelessWidget {
  const NotificationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsState>();
    return SettingsGroup(
      title: 'Playback and notifications',
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.notifications_none_rounded),
          title: const Text('New movie alert'),
          subtitle: const Text('Notify me when a movie is added'),
          value: settings.newMovieAlert,
          onChanged: settings.setNewMovieAlert,
        ),
      ],
    );
  }
}
