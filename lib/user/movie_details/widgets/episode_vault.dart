import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/choice_pill.dart';
import '../../../widgets/common/section_title.dart';
import 'episode_tile.dart';

/// Season picker and the episodes of that season.
class EpisodeVault extends StatefulWidget {
  final Movie series;
  const EpisodeVault({super.key, required this.series});

  @override
  State<EpisodeVault> createState() => _EpisodeVaultState();
}

class _EpisodeVaultState extends State<EpisodeVault> {
  int _season = 1;

  @override
  Widget build(BuildContext context) {
    final episodes = widget.series.episodes;
    final seasons = {for (final e in episodes) e.season}.toList()..sort();
    final season = seasons.contains(_season) || seasons.isEmpty ? _season : seasons.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Episodes'),
        const SizedBox(height: 12),
        if (episodes.isEmpty) const Text('No episodes yet.', style: TextStyle(color: AppColors.textMuted)),
        if (seasons.length > 1)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in seasons)
                  ChoicePill(label: 'Season $s', selected: s == season, onTap: () => setState(() => _season = s)),
              ],
            ),
          ),
        for (final e in episodes.where((e) => e.season == season))
          EpisodeTile(key: ValueKey(e.code), series: widget.series, episode: e),
      ],
    );
  }
}
