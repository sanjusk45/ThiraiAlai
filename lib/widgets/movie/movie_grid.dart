import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie.dart';
import 'movie_card.dart';

class MovieGrid extends StatelessWidget {
  final List<Movie> movies;
  const MovieGrid({super.key, required this.movies});

  static const _padding = 16.0, _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final inner = box.maxWidth - _padding * 2;
        final columns = (inner / 150).ceil().clamp(2, 10);
        final width = (inner - _gap * (columns - 1)) / columns;
        return GridView.builder(
          padding: const EdgeInsets.all(_padding),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: _gap,
            mainAxisSpacing: 14,
            childAspectRatio: MovieCard.aspectRatioFor(width),
          ),
          itemCount: movies.length,
          itemBuilder: (_, i) => MovieCard(movie: movies[i]),
        );
      },
    );
  }
}
