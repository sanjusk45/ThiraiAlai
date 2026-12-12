import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/movie_state.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/layout/main_app_bar.dart';
import 'widgets/movie_row.dart';
import 'widgets/new_movies_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<MovieState>();
    return Scaffold(
      appBar: const MainAppBar(title: 'Home', tamil: 'முகப்பு'),
      body: switch (state) {
        MovieState(loading: true) => const Center(child: CircularProgressIndicator()),
        MovieState(all: []) => const EmptyState(
            icon: Icons.movie_outlined,
            title: 'No movies yet',
            message: 'Movies appear here as soon as the admin publishes them.',
          ),
        _ => RefreshIndicator(
            onRefresh: state.load,
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                NewMoviesBanner(movies: state.newest),
                if (state.trending.isNotEmpty) MovieRow(title: 'Trending', movies: state.trending),
                if (state.webSeries.isNotEmpty) MovieRow(title: 'Web series', movies: state.webSeries),
                if (state.movies.isNotEmpty) MovieRow(title: 'Movies', movies: state.movies),
              ],
            ),
          ),
      },
    );
  }
}
