import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/branding/app_icon_badge.dart';

/// Shared layout of Log in and Sign up: app icon, title, then [children].
class AuthPage extends StatelessWidget {
  final String title;
  final String message;
  final List<Widget> children;
  const AuthPage({super.key, required this.title, required this.message, required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: AppIconBadge(size: 120)),
                  const SizedBox(height: 22),
                  Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(message, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted)),
                  const SizedBox(height: 26),
                  ...children,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
