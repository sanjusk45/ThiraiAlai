import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/movie_state.dart';
import '../../state/notification_state.dart';
import '../../state/settings_state.dart';
import '../../theme/app_colors.dart';
import '../../user/notifications/notifications_screen.dart';
import '../vintage_icons/painters/bell_icon_painter.dart';
import '../vintage_icons/vintage_icon.dart';

/// Bell of the top bar. It lights up with a number when there are new titles,
/// unless "New movie alert" is off in Settings.
class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = context.select<SettingsState, bool>((s) => s.newMovieAlert);
    final notifications = context.watch<NotificationState>();
    final count = alerts ? context.watch<MovieState>().all.where(notifications.isNew).length : 0;
    return IconButton(
      tooltip: 'Notifications',
      onPressed: () => NotificationsScreen.open(context),
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        // A new key rings the bell again when the number changes.
        child: VintageIcon(BellIconPainter.new, key: ValueKey(count), selected: count > 0, size: 28, color: AppColors.text),
      ),
    );
  }
}
