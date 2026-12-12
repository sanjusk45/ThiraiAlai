import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/auth_state.dart';
import '../../theme/app_colors.dart';
import '../vintage_icons/painters/logout_icon_painter.dart';
import '../vintage_icons/vintage_icon.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(foregroundColor: AppColors.danger, side: const BorderSide(color: AppColors.danger)),
      onPressed: () {
        // Close pages above the tabs; SessionGate then shows the login.
        Navigator.popUntil(context, (r) => r.isFirst);
        context.read<AuthState>().logout();
      },
      icon: const VintageIcon(LogoutIconPainter.new, size: 22, color: AppColors.danger),
      label: const Text('Log out'),
    );
  }
}
