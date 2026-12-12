import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/movie/movie_backdrop.dart';
import '../../../widgets/movie/movie_badges.dart';
import '../../../widgets/movie/movie_poster.dart';

/// Wide backdrop, back button, poster on the left, title and badges.
class DetailsHeader extends StatelessWidget {
  final Movie movie;
  const DetailsHeader({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final backdrop = (MediaQuery.sizeOf(context).width * 0.62).clamp(230.0, 380.0) + top;
    return Stack(
      children: [
        SizedBox(height: backdrop, width: double.infinity, child: MovieBackdrop(movie: movie)),
        Padding(
          padding: EdgeInsets.fromLTRB(16, backdrop - 96, 16, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(width: 118, child: MoviePoster(movie: movie)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie.title, style: const TextStyle(fontSize: 24, height: 1.15, fontWeight: FontWeight.w800)),
                    if (movie.titleTamil.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(movie.titleTamil, style: const TextStyle(color: AppColors.textMuted)),
                      ),
                    const SizedBox(height: 10),
                    MovieBadges(movie: movie),
                    const SizedBox(height: 8),
                    Text(movie.genres.join(' • '), style: const TextStyle(color: AppColors.teal, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: top + 8,
          left: 8,
          child: IconButton.filled(
            tooltip: 'Back',
            style: IconButton.styleFrom(backgroundColor: Colors.black54, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
        ),
      ],
    );
  }
}
