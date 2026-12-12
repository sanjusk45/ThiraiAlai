import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/movie/movie.dart';
import '../../../models/movie/movie_quality.dart';
import '../../../state/settings_state.dart';
import '../../../theme/app_colors.dart';
import 'quality_download_button.dart';

class QualityCard extends StatelessWidget {
  final Movie movie;
  final MovieQuality quality;

  /// "S1 E2" for a web series, empty for a movie.
  final String episode;
  const QualityCard({super.key, required this.movie, required this.quality, this.episode = ''});

  @override
  Widget build(BuildContext context) {
    final isDefault = context.select<SettingsState, bool>((s) => s.defaultQuality == quality.label);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDefault ? AppColors.gold : AppColors.outline),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(quality.label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.gold)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(quality.size, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(quality.audio, style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          QualityDownloadButton(movie: movie, quality: quality, episode: episode),
        ],
      ),
    );
  }
}
