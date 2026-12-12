import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../utils/date_text.dart';
import '../../../widgets/movie/movie_poster.dart';
import '../../movie_details/movie_details_screen.dart';

class NotificationTile extends StatelessWidget {
  final Movie movie;
  final bool isNew;
  const NotificationTile({super.key, required this.movie, required this.isNew});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: isNew ? AppColors.surfaceHigh : AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          leading: SizedBox(width: 36, child: MoviePoster(movie: movie, radius: 5)),
          title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(
            '${movie.isSeries ? 'New web series' : 'New movie'} in ${movie.language}\n${formatDay(movie.addedAt)}',
            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
          trailing: isNew
              ? const Icon(Icons.circle, size: 10, color: AppColors.gold, semanticLabel: 'New')
              : null,
          onTap: () => MovieDetailsScreen.open(context, movie.id),
        ),
      ),
    );
  }
}
