import 'package:material_ui/material_ui.dart';

import '../../navigation/main_navigation.dart';
import '../../widgets/layout/main_app_bar.dart';
import '../add_movie/add_movie_screen.dart';
import '../add_web_series/add_web_series_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../manage_movies/manage_movies_screen.dart';
import '../menu/admin_side_menu.dart';
import '../users/users_screen.dart';
import 'admin_section.dart';

/// What the admin sees after login. The pages are in the side menu, and its
/// "User app" button opens the normal app on top.
class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final _scaffold = GlobalKey<ScaffoldState>();
  AdminSection _section = AdminSection.dashboard;

  void _show(AdminSection section) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _section = section);
    _scaffold.currentState?.closeDrawer();
  }

  void _openUserApp() {
    // Coming back always lands on the Dashboard.
    _show(AdminSection.dashboard);
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const MainNavigation()));
  }

  /// Android back: close the menu, then return to the Dashboard.
  void _onBack() {
    if (_scaffold.currentState?.isDrawerOpen ?? false) {
      _scaffold.currentState!.closeDrawer();
    } else {
      _show(AdminSection.dashboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _section == AdminSection.dashboard,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
        key: _scaffold,
        drawer: AdminSideMenu(selected: _section, onSelect: _show, onOpenUserApp: _openUserApp),
        appBar: MainAppBar(
          title: _section.label,
          leading: IconButton(
            tooltip: 'Menu',
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => _scaffold.currentState?.openDrawer(),
          ),
        ),
        body: IndexedStack(
          index: _section.index,
          children: [
            DashboardScreen(onOpen: _show),
            AddMovieScreen(onPublished: () => _show(AdminSection.manageMovies)),
            AddWebSeriesScreen(onPublished: () => _show(AdminSection.manageMovies)),
            const ManageMoviesScreen(),
            const UsersScreen(),
          ],
        ),
      ),
    );
  }
}
