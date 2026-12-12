import 'package:material_ui/material_ui.dart';

import '../widgets/auth_page.dart';
import 'widgets/sign_up_form.dart';

/// Makes normal user accounts only. Admin accounts are made on the admin's
/// Users page.
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Create your account',
      message: 'Join Thirai Alai',
      children: [
        const SignUpForm(),
        const SizedBox(height: 8),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Have an account? Log in')),
      ],
    );
  }
}
