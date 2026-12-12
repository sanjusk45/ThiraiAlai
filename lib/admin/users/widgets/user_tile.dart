import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/user/app_user.dart';
import '../../../state/user_state.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/account/profile_avatar.dart';
import '../../../widgets/common/confirm_dialog.dart';

class UserTile extends StatelessWidget {
  final AppUser user;

  /// The signed-in admin cannot block or delete their own account.
  final bool isMe;
  const UserTile({super.key, required this.user, required this.isMe});

  Future<void> _delete(BuildContext context) async {
    final state = context.read<UserState>();
    final ok = await confirmDialog(
      context,
      title: 'Delete ${user.name}?',
      message: '${user.handle} can no longer log in.',
      action: 'Delete',
    );
    if (ok) await state.delete(user);
  }

  @override
  Widget build(BuildContext context) {
    final status = isMe ? 'You' : user.blocked ? 'Blocked' : user.isAdmin ? 'Admin' : 'User';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          contentPadding: const EdgeInsets.fromLTRB(14, 2, 4, 2),
          leading: Opacity(opacity: user.blocked ? 0.4 : 1, child: ProfileAvatar(user: user)),
          title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(
            '${user.handle}, $status',
            style: TextStyle(fontSize: 13, color: user.blocked ? AppColors.danger : AppColors.textMuted),
          ),
          trailing: isMe
              ? null
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: user.blocked ? 'Unblock ${user.username}' : 'Block ${user.username}',
                      onPressed: () => context.read<UserState>().setBlocked(user, !user.blocked),
                      icon: Icon(user.blocked ? Icons.lock_open_rounded : Icons.block_rounded),
                    ),
                    IconButton(
                      tooltip: 'Delete ${user.username}',
                      onPressed: () => _delete(context),
                      icon: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
