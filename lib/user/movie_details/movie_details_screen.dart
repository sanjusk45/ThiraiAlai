import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/movie_state.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/section_title.dart';
import 'widgets/details_action_bar.dart';
import 'widgets/details_header.dart';
import 'widgets/download_vault.dart';
import 'widgets/episode_vault.dart';

class MovieDetailsScreen extends StatelessWidget {
  final String movieId;
  const MovieDetailsScreen({super.key, required this.movieId});

  static void open(BuildContext context, String movieId) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => MovieDetailsScreen(movieId: movieId)));
  }

  @override
  Widget build(BuildContext context) {
    final movie = context.watch<MovieState>().byId(movieId);
    if (movie == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.movie_outlined,
          title: 'Movie not available',
          message: 'The admin has removed this movie.',
        ),
      );
    }
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          DetailsHeader(movie: movie),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailsActionBar(movie: movie),
                const SizedBox(height: 24),
                const SectionTitle('Storyline'),
                const SizedBox(height: 8),
                Text(movie.overview, style: const TextStyle(fontSize: 15, height: 1.5)),
                const SizedBox(height: 28),
                movie.isSeries ? EpisodeVault(series: movie) : DownloadVault(movie: movie),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
