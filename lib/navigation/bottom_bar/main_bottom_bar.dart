import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/download_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/vintage_icons/painters/dashboard_icon_painter.dart';
import '../../widgets/vintage_icons/painters/download_icon_painter.dart';
import '../../widgets/vintage_icons/painters/home_icon_painter.dart';
import '../../widgets/vintage_icons/painters/my_list_icon_painter.dart';
import '../../widgets/vintage_icons/painters/search_icon_painter.dart';
import '../../widgets/vintage_icons/painters/settings_icon_painter.dart';
import '../../widgets/vintage_icons/vintage_icon.dart';
import 'bottom_bar_item.dart';
import 'lamp_light.dart';

class MainBottomBar extends StatelessWidget {
  final int index;
  final bool isAdmin;
  final ValueChanged<int> onSelect;
  const MainBottomBar({super.key, required this.index, required this.isAdmin, required this.onSelect});

  static const _downloads = 2;

  @override
  Widget build(BuildContext context) {
    final active = context.select<DownloadState, int>((s) => s.activeCount);
    final List<(String, VintageIconBuilder)> tabs = [
      ('Home', HomeIconPainter.new),
      ('Search', SearchIconPainter.new),
      ('Downloads', DownloadIconPainter.new),
      ('My List', MyListIconPainter.new),
      isAdmin ? ('Dashboard', DashboardIconPainter.new) : ('Settings', SettingsIconPainter.new),
    ];
    return Material(
      color: AppColors.surface,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Stack(
            children: [
              Positioned.fill(child: LampLight(index: index, count: tabs.length)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, (label, icon)) in tabs.indexed)
                    Expanded(
                      child: BottomBarItem(
                        label: label,
                        icon: icon,
                        selected: i == index,
                        badge: i == _downloads ? active : 0,
                        onTap: () => onSelect(i),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
