import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie.dart';
import '../../theme/app_colors.dart';
import '../../user/movie_details/movie_details_screen.dart';
import 'movie_poster.dart';

/// Poster with title and year; opens Movie Details.
class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  /// Width / height that fits the poster and the two text lines.
  static double aspectRatioFor(double width) => width / (width * 1.5 + 46);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => MovieDetailsScreen.open(context, movie.id),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MoviePoster(movie: movie),
          const SizedBox(height: 6),
          Flexible(
            child: Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, height: 1.25, fontWeight: FontWeight.w600),
            ),
          ),
          Flexible(
            child: Text(
              '${movie.year}, ${movie.language}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, height: 1.25, color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}
