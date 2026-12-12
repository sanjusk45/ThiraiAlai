import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie.dart';
import 'drawn_title.dart';
import 'movie_art.dart';

/// 2:3 poster. Drawn posters also carry the title, like a real one.
class MoviePoster extends StatelessWidget {
  final Movie movie;
  final double radius;
  const MoviePoster({super.key, required this.movie, this.radius = 10});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2 / 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            MovieArt(movie: movie, url: movie.posterUrl),
            if (movie.posterUrl == null) DrawnTitle(movie.title),
          ],
        ),
      ),
    );
  }
}
