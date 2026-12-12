import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/account/logout_button.dart';
import '../../widgets/vintage_icons/painters/user_app_icon_painter.dart';
import '../panel/admin_section.dart';
import 'widgets/admin_menu_header.dart';
import 'widgets/admin_menu_tile.dart';
import 'widgets/staggered_slide.dart';

/// Side menu like the one in IsaiAlai: pages on top, "User app" and
/// "Log out" at the bottom.
class AdminSideMenu extends StatelessWidget {
  final AdminSection selected;
  final ValueChanged<AdminSection> onSelect;
  final VoidCallback onOpenUserApp;
  const AdminSideMenu({super.key, required this.selected, required this.onSelect, required this.onOpenUserApp});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.horizontal(right: Radius.circular(24))),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StaggeredSlide(order: 0, child: AdminMenuHeader()),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                children: [
                  for (final s in AdminSection.values)
                    StaggeredSlide(
                      order: s.index + 1,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: AdminMenuTile(
                          label: s.label,
                          icon: s.icon,
                          selected: s == selected,
                          onTap: () => onSelect(s),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            StaggeredSlide(
              order: AdminSection.values.length + 1,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [
                    AdminMenuTile(label: 'User app', icon: UserAppIconPainter.new, selected: false, onTap: onOpenUserApp),
                    const LogoutButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
