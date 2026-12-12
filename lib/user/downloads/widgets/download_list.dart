import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/download_state.dart';
import '../../../widgets/common/empty_state.dart';
import 'download_tile.dart';

class DownloadList extends StatelessWidget {
  const DownloadList({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<DownloadState>().items;
    if (items.isEmpty) {
      return const EmptyState(
        icon: Icons.download_outlined,
        title: 'No downloads yet',
        message: 'Open a movie and choose a quality to download it.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) => DownloadTile(key: ValueKey(items[i].id), item: items[i]),
    );
  }
}
