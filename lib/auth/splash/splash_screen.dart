import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../config/app_config.dart';
import '../../state/auth_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/branding/app_icon_badge.dart';
import '../session_gate.dart';

/// App icon with a loading bar that fills in exactly 3.5 seconds.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final _progress = AnimationController(vsync: this, duration: AppConfig.splashDuration);
  late final _intro = CurvedAnimation(parent: _progress, curve: const Interval(0, 0.3, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    final restoring = context.read<AuthState>().restore();
    await Future.wait([restoring, _progress.forward().orCancel.catchError((_) {})]);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const SessionGate(),
        transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _intro.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeTransition(
              opacity: _intro,
              child: ScaleTransition(
                scale: Tween(begin: 0.88, end: 1.0).animate(_intro),
                child: const AppIconBadge(size: 260),
              ),
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: 160,
              child: AnimatedBuilder(
                animation: _progress,
                builder: (_, _) => LinearProgressIndicator(
                  value: _progress.value,
                  minHeight: 3,
                  borderRadius: BorderRadius.circular(2),
                  color: AppColors.gold,
                  backgroundColor: AppColors.surfaceHigh,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
