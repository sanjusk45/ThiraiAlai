import 'package:material_ui/material_ui.dart';

import '../../config/app_config.dart';
import '../sign_up/sign_up_screen.dart';
import '../widgets/auth_page.dart';
import 'widgets/demo_accounts.dart';
import 'widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Welcome to Thirai Alai',
      message: 'Log in to continue',
      children: [
        const LoginForm(),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const SignUpScreen())),
          child: const Text('New here? Sign up'),
        ),
        if (AppConfig.useMock) const DemoAccounts(),
      ],
    );
  }
}
