import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/auth_state.dart';
import '../../state/user_state.dart';
import 'widgets/add_user_sheet.dart';
import 'widgets/user_tile.dart';

/// Create, block and delete the private login accounts.
class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final users = context.watch<UserState>().users;
    final me = context.watch<AuthState>().user?.username;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        FilledButton.icon(
          onPressed: () => AddUserSheet.show(context),
          icon: const Icon(Icons.person_add_alt_1_rounded, size: 20),
          label: const Text('Add user'),
        ),
        const SizedBox(height: 16),
        for (final u in users) UserTile(key: ValueKey(u.username), user: u, isMe: u.username == me),
      ],
    );
  }
}
