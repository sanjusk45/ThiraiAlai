import 'package:material_ui/material_ui.dart';

import '../../widgets/layout/main_app_bar.dart';
import 'widgets/download_list.dart';

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const Scaffold(appBar: MainAppBar(title: 'Downloads', tamil: 'பதிவிறக்கங்கள்'), body: DownloadList());
}
