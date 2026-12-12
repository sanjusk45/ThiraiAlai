import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/movie_state.dart';
import '../../state/notification_state.dart';
import '../../widgets/common/empty_state.dart';
import 'widgets/notification_tile.dart';

/// The latest movies and web series. Opening it marks them as seen.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  static void open(BuildContext context) =>
      Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const NotificationsScreen()));

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _limit = 20;

  /// What was new on opening; it stays marked while the page is open.
  late final Set<String> _newIds;

  @override
  void initState() {
    super.initState();
    final notifications = context.read<NotificationState>();
    _newIds = {
      for (final m in context.read<MovieState>().all)
        if (notifications.isNew(m)) m.id,
    };
    WidgetsBinding.instance.addPostFrameCallback((_) => notifications.markSeen());
  }

  @override
  Widget build(BuildContext context) {
    final titles = context.watch<MovieState>().all.take(_limit).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: titles.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_none_rounded,
              title: 'No notifications yet',
              message: 'New movies and web series show up here.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [for (final m in titles) NotificationTile(movie: m, isNew: _newIds.contains(m.id))],
            ),
    );
  }
}
