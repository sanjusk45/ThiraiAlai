import 'package:material_ui/material_ui.dart';

import '../../../models/movie/episode.dart';
import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import 'quality_card.dart';

/// Tap an episode to see its download cards.
class EpisodeTile extends StatelessWidget {
  final Movie series;
  final Episode episode;
  const EpisodeTile({super.key, required this.series, required this.episode});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          shape: const Border(),
          tilePadding: const EdgeInsets.symmetric(horizontal: 14),
          childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 4),
          title: Text('${episode.number}. ${episode.title}', style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(
            episode.qualities.map((q) => q.label).join(', '),
            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
          children: [
            for (final q in episode.qualities)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: QualityCard(movie: series, quality: q, episode: episode.code),
              ),
          ],
        ),
      ),
    );
  }
}
