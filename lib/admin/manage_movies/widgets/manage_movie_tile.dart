import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/movie/movie_poster.dart';
import 'manage_movie_editor.dart';

/// Tap to open the qualities and actions of one movie.
class ManageMovieTile extends StatelessWidget {
  final Movie movie;
  const ManageMovieTile({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        leading: SizedBox(width: 36, child: MoviePoster(movie: movie, radius: 5)),
        title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(
          '${movie.year}, ${movie.language}\n${movie.linkSummary}',
          style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
        ),
        children: [ManageMovieEditor(movie: movie)],
      ),
    );
  }
}
