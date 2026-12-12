import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/auth_state.dart';
import '../../state/bookmark_state.dart';
import '../../state/download_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/account/logout_button.dart';
import '../../widgets/account/profile_avatar.dart';
import '../../widgets/common/count_card.dart';
import 'widgets/admin_settings_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthState>().user;
    if (user == null) return const Scaffold();
    final bookmarks = context.watch<BookmarkState>().ids.length;
    final downloads = context.watch<DownloadState>().items.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(child: ProfileAvatar(user: user, radius: 44)),
          const SizedBox(height: 14),
          Text(user.name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          Text(
            user.handle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textMuted),
          ),
          const SizedBox(height: 28),
          Row(
            spacing: 12,
            children: [
              Expanded(child: CountCard(count: bookmarks, label: 'Bookmarks')),
              Expanded(child: CountCard(count: downloads, label: 'Downloads')),
            ],
          ),
          const SizedBox(height: 16),
          if (user.isAdmin) const AdminSettingsTile(),
          const SizedBox(height: 16),
          const LogoutButton(),
        ],
      ),
    );
  }
}
