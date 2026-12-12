import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/auth_state.dart';
import '../../widgets/password_field.dart';
import '../../widgets/submit_button.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _takenEmail;

  static final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _checkEmail(String? v) {
    final email = (v ?? '').trim().toLowerCase();
    if (!_emailPattern.hasMatch(email)) return 'Enter a valid email';
    return email == _takenEmail ? 'This email already has an account' : null;
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final navigator = Navigator.of(context);
    final email = _email.text.trim().toLowerCase();
    final ok = await context.read<AuthState>().signUp(name: _name.text.trim(), email: email, password: _password.text);
    if (!mounted) return;
    if (ok) {
      navigator.popUntil((r) => r.isFirst); // SessionGate now shows the app.
      return;
    }
    setState(() => _busy = false);
    _takenEmail = email;
    _form.currentState!.validate();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _name,
            validator: (v) => (v ?? '').trim().isEmpty ? 'Enter your name' : null,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(labelText: 'Name', prefixIcon: Icon(Icons.person_outline)),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _email,
            validator: _checkEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.mail_outline_rounded)),
          ),
          const SizedBox(height: 14),
          PasswordField(
            controller: _password,
            validator: (v) => (v ?? '').length < 6 ? 'Use at least 6 characters' : null,
            onSubmitted: _submit,
          ),
          const SizedBox(height: 20),
          SubmitButton(label: 'Sign up', busy: _busy, onPressed: _submit),
        ],
      ),
    );
  }
}
