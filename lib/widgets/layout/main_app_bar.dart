import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/auth_state.dart';
import '../../theme/app_colors.dart';
import '../../user/profile/profile_screen.dart';
import '../account/profile_avatar.dart';
import 'notification_button.dart';

/// Top bar of every main tab: title, Tamil title the bell and the profile button.
class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? tamil;
  final Widget? leading;
  final PreferredSizeWidget? bottom;
  const MainAppBar({super.key, required this.title, this.tamil, this.leading, this.bottom});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthState>().user;
    return AppBar(
      automaticallyImplyLeading: false,
      leading: leading,
      bottom: bottom,
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Flexible(child: Text(title, overflow: TextOverflow.ellipsis)),
          if (tamil != null) ...[
            const SizedBox(width: 8),
            Text(tamil!, style: const TextStyle(fontSize: 14, color: AppColors.textMuted, fontWeight: FontWeight.w500)),
          ],
        ],
      ),
      actions: [
        if (user != null) ...[
          const NotificationButton(),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: 'Profile',
              onPressed: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const ProfileScreen())),
              icon: ProfileAvatar(user: user),
            ),
          ),
        ],
      ],
    );
  }
}
