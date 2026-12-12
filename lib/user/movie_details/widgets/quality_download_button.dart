import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/download/download_status.dart';
import '../../../models/movie/movie.dart';
import '../../../models/movie/movie_quality.dart';
import '../../../state/download_state.dart';
import '../../../theme/app_colors.dart';
import '../../downloads/download_actions.dart';

/// Download, then live percentage, then Downloaded.
class QualityDownloadButton extends StatelessWidget {
  final Movie movie;
  final MovieQuality quality;

  /// "S1 E2" for a web series, empty for a movie.
  final String episode;
  const QualityDownloadButton({super.key, required this.movie, required this.quality, this.episode = ''});

  @override
  Widget build(BuildContext context) {
    final downloads = context.watch<DownloadState>();
    final item = downloads.find(movie.id, quality.label, episode);
    const compact = ButtonStyle(
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 14)),
      minimumSize: WidgetStatePropertyAll(Size(64, 42)),
    );
    if (item == null) {
      return FilledButton(
        style: compact,
        onPressed: () => startDownload(context, movie, quality, episode: episode),
        child: const Text('Download'),
      );
    }
    return switch (item.status) {
      DownloadStatus.downloading => OutlinedButton.icon(
          style: compact,
          onPressed: () => downloads.pause(item.id),
          icon: const Icon(Icons.pause_rounded, size: 18),
          label: Text('${item.percent}%'),
        ),
      DownloadStatus.paused => OutlinedButton.icon(
          style: compact,
          onPressed: () => resumeDownload(context, item.id),
          icon: const Icon(Icons.play_arrow_rounded, size: 18),
          label: Text('Resume ${item.percent}%'),
        ),
      DownloadStatus.completed => const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_rounded, color: AppColors.teal, size: 20),
            SizedBox(width: 6),
            Text('Downloaded', style: TextStyle(color: AppColors.teal, fontWeight: FontWeight.w700)),
          ],
        ),
    };
  }
}
