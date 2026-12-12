import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../admin/panel/admin_panel_screen.dart';
import '../navigation/main_navigation.dart';
import '../state/auth_state.dart';
import 'login/login_screen.dart';

/// Login when signed out; then the Dashboard for the admin, the five tabs
/// for users.
class SessionGate extends StatelessWidget {
  const SessionGate({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthState>().user;
    if (user == null) return const LoginScreen();
    return user.isAdmin ? AdminPanelScreen(key: ValueKey(user.username)) : MainNavigation(key: ValueKey(user.username));
  }
}
