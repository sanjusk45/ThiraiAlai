import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../state/auth_state.dart';
import '../user/downloads/downloads_screen.dart';
import '../user/home/home_screen.dart';
import '../user/my_list/my_list_screen.dart';
import '../user/search/search_screen.dart';
import '../user/settings/settings_screen.dart';
import 'bottom_bar/main_bottom_bar.dart';

/// The user app with its five tabs. For the admin, who opens it from the side
/// menu, the last tab is Dashboard and goes back there.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  static const _lastTab = 4;
  late final bool _isAdmin = context.read<AuthState>().isAdmin;
  int _index = 0;

  void _select(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_isAdmin && index == _lastTab) {
      Navigator.pop(context);
    } else {
      setState(() => _index = index);
    }
  }

  void _onBack() {
    if (_index != 0) {
      setState(() => _index = 0);
    } else if (_isAdmin) {
      Navigator.pop(context);
    } else {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: const [HomeScreen(), SearchScreen(), DownloadsScreen(), MyListScreen(), SettingsScreen()],
        ),
        bottomNavigationBar: MainBottomBar(index: _index, isAdmin: _isAdmin, onSelect: _select),
      ),
    );
  }
}
