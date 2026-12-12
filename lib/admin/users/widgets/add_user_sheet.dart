import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/user/app_user.dart';
import '../../../models/user/user_role.dart';
import '../../../state/user_state.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/section_title.dart';
import '../../widgets/pill_group.dart';

class AddUserSheet extends StatefulWidget {
  const AddUserSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        backgroundColor: AppColors.surface,
        showDragHandle: true,
        builder: (_) => const AddUserSheet(),
      );

  @override
  State<AddUserSheet> createState() => _AddUserSheetState();
}

class _AddUserSheetState extends State<AddUserSheet> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  String _role = 'User';
  String? _taken;

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _checkUsername(String? v) {
    final name = (v ?? '').trim().toLowerCase();
    if (!RegExp(r'^[a-z0-9_.]{3,20}$').hasMatch(name)) return 'Use 3 to 20 letters or numbers, no spaces';
    return name == _taken ? 'This username is already used' : null;
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final username = _username.text.trim().toLowerCase();
    final added = await context.read<UserState>().add(
          AppUser(username: username, name: _name.text.trim(), role: _role == 'Admin' ? UserRole.admin : UserRole.user),
          _password.text,
        );
    if (!mounted) return;
    if (added) {
      Navigator.pop(context);
    } else {
      _taken = username;
      _form.currentState!.validate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SectionTitle('New user'),
            const SizedBox(height: 16),
            TextFormField(
              controller: _name,
              validator: (v) => (v ?? '').trim().isEmpty ? 'Enter a name' : null,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _username,
              validator: _checkUsername,
              autocorrect: false,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _password,
              validator: (v) => (v ?? '').length < 6 ? 'Use at least 6 characters' : null,
              autocorrect: false,
              decoration: const InputDecoration(labelText: 'Password', helperText: 'Give this to the user'),
            ),
            const SizedBox(height: 16),
            PillGroup(
              title: 'Account type',
              options: const ['User', 'Admin'],
              selected: _role,
              onSelect: (v) => setState(() => _role = v),
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: _save, child: const Text('Save user')),
          ],
        ),
      ),
    );
  }
}
