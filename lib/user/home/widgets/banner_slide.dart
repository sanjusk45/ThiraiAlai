import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/movie/movie_backdrop.dart';
import '../../../widgets/movie/movie_badges.dart';
import '../../movie_details/movie_details_screen.dart';
import 'get_button.dart';

class BannerSlide extends StatelessWidget {
  final Movie movie;
  const BannerSlide({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => MovieDetailsScreen.open(context, movie.id),
      child: Stack(
        fit: StackFit.expand,
        children: [
          MovieBackdrop(movie: movie),
          Positioned(
            top: 14,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(6)),
              child: const Text('New', style: TextStyle(color: AppColors.onGold, fontSize: 12, fontWeight: FontWeight.w800)),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 8,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 26, height: 1.1, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      MovieBadges(movie: movie),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                GetButton(movie: movie),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
