import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/accounts/mock_account.dart';
import '../../../data/accounts/mock_accounts.dart';
import '../../../state/auth_state.dart';
import '../../../theme/app_colors.dart';

/// One-tap demo logins, shown only in mock mode.
class DemoAccounts extends StatelessWidget {
  const DemoAccounts({super.key});

  Future<void> _login(BuildContext context, MockAccount account) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await context.read<AuthState>().login(account.user.username, account.password);
    if (!ok) messenger.showSnackBar(const SnackBar(content: Text('The admin blocked or deleted this account')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Demo mode: try it as', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
          const SizedBox(height: 10),
          Row(
            spacing: 12,
            children: [
              for (final a in mockAccounts)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _login(context, a),
                    child: Text(a.user.isAdmin ? 'Admin' : 'User'),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
