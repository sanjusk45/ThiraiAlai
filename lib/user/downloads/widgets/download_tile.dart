import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/download/download_item.dart';
import '../../../models/download/download_status.dart';
import '../../../state/download_state.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../../widgets/movie/movie_poster.dart';
import '../download_actions.dart';

class DownloadTile extends StatelessWidget {
  final DownloadItem item;
  const DownloadTile({super.key, required this.item});

  Future<void> _remove(BuildContext context) async {
    final downloads = context.read<DownloadState>();
    final ok = await confirmDialog(
      context,
      title: item.isCompleted ? 'Delete download?' : 'Cancel download?',
      message: '${item.title} ${item.quality.label} will be removed from this device.',
      action: item.isCompleted ? 'Delete' : 'Cancel download',
    );
    if (ok) downloads.remove(item.id);
  }

  @override
  Widget build(BuildContext context) {
    final downloads = context.read<DownloadState>();
    final status = switch (item.status) {
      DownloadStatus.downloading => 'Downloading ${item.percent}%',
      DownloadStatus.paused => 'Paused at ${item.percent}%',
      DownloadStatus.completed => 'Downloaded',
    };
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          SizedBox(width: 54, child: MoviePoster(movie: item.movie, radius: 6)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  '${item.quality.label}, ${item.quality.size}, ${item.quality.audio}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: item.progress,
                  minHeight: 5,
                  borderRadius: BorderRadius.circular(3),
                  color: item.isCompleted ? AppColors.teal : AppColors.gold,
                  backgroundColor: AppColors.outline,
                ),
                const SizedBox(height: 6),
                Text(status, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          if (!item.isCompleted)
            IconButton(
              tooltip: item.isDownloading ? 'Pause' : 'Resume',
              onPressed: () => item.isDownloading ? downloads.pause(item.id) : resumeDownload(context, item.id),
              icon: Icon(item.isDownloading ? Icons.pause_rounded : Icons.play_arrow_rounded, color: AppColors.gold),
            ),
          IconButton(
            tooltip: item.isCompleted ? 'Delete' : 'Cancel',
            onPressed: () => _remove(context),
            icon: Icon(item.isCompleted ? Icons.delete_outline_rounded : Icons.close_rounded, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
