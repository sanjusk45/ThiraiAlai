import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/movie/movie_backdrop.dart';
import '../../../widgets/movie/movie_badges.dart';
import '../../../widgets/movie/movie_poster.dart';
import '../../../utils/date_text.dart';

/// Everything TMDB filled in, before publishing.
class MoviePreviewCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onChange;
  const MoviePreviewCard({super.key, required this.movie, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 130, child: MovieBackdrop(movie: movie)),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 84, child: MoviePoster(movie: movie, radius: 8)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(movie.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      MovieBadges(movie: movie),
                      const SizedBox(height: 8),
                      Text(
                        'Released ${formatReleaseDate(movie.releaseDate)}\n${movie.genres.join(' • ')}',
                        style: const TextStyle(fontSize: 13, height: 1.5, color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(movie.overview, style: const TextStyle(height: 1.45)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 4, 6, 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextButton(onPressed: onChange, child: const Text('Choose another')),
            ),
          ),
        ],
      ),
    );
  }
}
