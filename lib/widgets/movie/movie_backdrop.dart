import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie.dart';
import '../../theme/app_colors.dart';
import 'movie_art.dart';

/// Wide movie image that fades into the dark page background.
class MovieBackdrop extends StatelessWidget {
  final Movie movie;
  const MovieBackdrop({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        MovieArt(movie: movie, url: movie.backdropUrl),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.35),
                Colors.transparent,
                AppColors.background.withValues(alpha: 0.75),
                AppColors.background,
              ],
              stops: const [0, 0.3, 0.75, 1],
            ),
          ),
        ),
      ],
    );
  }
}
