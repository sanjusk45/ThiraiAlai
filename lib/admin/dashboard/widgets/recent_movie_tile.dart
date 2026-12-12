import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../user/movie_details/movie_details_screen.dart';
import '../../../widgets/movie/movie_poster.dart';

class RecentMovieTile extends StatelessWidget {
  final Movie movie;
  const RecentMovieTile({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          leading: SizedBox(width: 36, child: MoviePoster(movie: movie, radius: 5)),
          title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(
            '${movie.language}, ${movie.linkSummary}',
            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
          trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          onTap: () => MovieDetailsScreen.open(context, movie.id),
        ),
      ),
    );
  }
}
