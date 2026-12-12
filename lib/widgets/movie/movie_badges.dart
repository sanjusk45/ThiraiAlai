import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie.dart';
import '../common/info_badge.dart';

/// Year, language and rating in one row.
class MovieBadges extends StatelessWidget {
  final Movie movie;
  const MovieBadges({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (movie.isSeries) const InfoBadge('Series'),
        InfoBadge('${movie.year}'),
        InfoBadge(movie.language),
        InfoBadge(movie.rating.toStringAsFixed(1), icon: Icons.star_rounded),
      ],
    );
  }
}
