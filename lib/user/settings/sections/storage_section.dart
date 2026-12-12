import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/movie/file_size_text.dart';
import '../../../state/download_state.dart';
import '../../../state/storage_state.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../widgets/settings_group.dart';
import '../widgets/storage_bar.dart';

class StorageSection extends StatelessWidget {
  const StorageSection({super.key});

  Future<void> _clearCache(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await context.read<StorageState>().clearCache();
    messenger.showSnackBar(const SnackBar(duration: Duration(seconds: 2), content: Text('Cache cleared')));
  }

  Future<void> _deleteAll(BuildContext context) async {
    final downloads = context.read<DownloadState>();
    final ok = await confirmDialog(
      context,
      title: 'Delete all downloads?',
      message: 'All ${downloads.items.length} downloads will be removed from this device.',
      action: 'Delete all',
    );
    if (ok) downloads.removeAll();
  }

  @override
  Widget build(BuildContext context) {
    final storage = context.watch<StorageState>();
    final downloads = context.watch<DownloadState>();
    final hasDownloads = downloads.items.isNotEmpty;
    return SettingsGroup(
      title: 'Storage and cache',
      children: [
        StorageBar(moviesMb: downloads.usedMb, cacheMb: storage.cacheMb, totalMb: storage.deviceTotalMb),
        ListTile(
          enabled: storage.cacheMb > 0,
          leading: const Icon(Icons.cleaning_services_outlined),
          title: const Text('Clear image and API cache'),
          trailing: Text(fileSizeText(storage.cacheMb), style: const TextStyle(color: AppColors.textMuted)),
          onTap: () => _clearCache(context),
        ),
        ListTile(
          enabled: hasDownloads,
          leading: const Icon(Icons.delete_outline_rounded),
          title: const Text('Delete all downloads'),
          textColor: AppColors.danger,
          iconColor: AppColors.danger,
          onTap: () => _deleteAll(context),
        ),
      ],
    );
  }
}
