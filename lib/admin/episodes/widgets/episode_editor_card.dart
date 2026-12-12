import 'package:material_ui/material_ui.dart';

import '../../../models/movie/episode.dart';
import '../../../models/movie/movie_quality.dart';
import '../../../theme/app_colors.dart';
import '../../widgets/quality_row.dart';

class EpisodeEditorCard extends StatelessWidget {
  final Episode episode;
  final VoidCallback onAddQuality;
  final ValueChanged<MovieQuality> onRemoveQuality;
  final VoidCallback onRemove;
  const EpisodeEditorCard({
    super.key,
    required this.episode,
    required this.onAddQuality,
    required this.onRemoveQuality,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(episode.code, style: const TextStyle(color: AppColors.teal, fontWeight: FontWeight.w800)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  episode.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                tooltip: 'Remove ${episode.code}',
                onPressed: onRemove,
                icon: const Icon(Icons.close_rounded, color: AppColors.textMuted),
              ),
            ],
          ),
          for (final q in episode.qualities) QualityRow(quality: q, onDelete: () => onRemoveQuality(q)),
          if (episode.qualities.length < MovieQuality.labels.length)
            TextButton.icon(
              onPressed: onAddQuality,
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Add quality'),
            ),
        ],
      ),
    );
  }
}
