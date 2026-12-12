import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/auth_state.dart';
import '../../../theme/app_colors.dart';
import '../../widgets/password_field.dart';
import '../../widgets/submit_button.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    if (_username.text.trim().isEmpty || _password.text.isEmpty) {
      setState(() => _error = 'Enter your email or username, and your password.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final ok = await context.read<AuthState>().login(_username.text, _password.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (!ok) _error = 'Wrong username or password, or the account is blocked.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _username,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autocorrect: false,
          decoration: const InputDecoration(labelText: 'Email or username', prefixIcon: Icon(Icons.person_outline)),
        ),
        const SizedBox(height: 14),
        PasswordField(controller: _password, onSubmitted: _submit),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(_error!, style: const TextStyle(color: AppColors.danger)),
          ),
        const SizedBox(height: 20),
        SubmitButton(label: 'Log in', busy: _busy, onPressed: _submit),
      ],
    );
  }
}
