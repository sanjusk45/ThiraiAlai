import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/auth_state.dart';
import '../../../widgets/account/logout_button.dart';
import '../../../widgets/account/profile_avatar.dart';
import '../widgets/settings_group.dart';

class AccountSection extends StatelessWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthState>().user;
    return SettingsGroup(
      title: 'Account',
      children: [
        if (user != null)
          ListTile(leading: ProfileAvatar(user: user), title: Text(user.name), subtitle: Text(user.handle)),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: SizedBox(width: double.infinity, child: LogoutButton()),
        ),
      ],
    );
  }
}
