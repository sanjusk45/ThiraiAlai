import 'package:material_ui/material_ui.dart';

import '../../widgets/layout/main_app_bar.dart';
import 'widgets/bookmark_grid.dart';

/// The bookmarked movies.
class MyListScreen extends StatelessWidget {
  const MyListScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const Scaffold(appBar: MainAppBar(title: 'My List', tamil: 'எனது பட்டியல்'), body: BookmarkGrid());
}
