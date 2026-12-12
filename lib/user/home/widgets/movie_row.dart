import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../widgets/common/section_title.dart';
import '../../../widgets/movie/movie_card.dart';

/// A title with a side-scrolling row of posters.
class MovieRow extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  const MovieRow({super.key, required this.title, required this.movies});

  static const _cardWidth = 122.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: const EdgeInsets.fromLTRB(16, 24, 16, 12), child: SectionTitle(title)),
        SizedBox(
          height: _cardWidth / MovieCard.aspectRatioFor(_cardWidth),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: movies.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (_, i) => SizedBox(width: _cardWidth, child: MovieCard(movie: movies[i])),
          ),
        ),
      ],
    );
  }
}
