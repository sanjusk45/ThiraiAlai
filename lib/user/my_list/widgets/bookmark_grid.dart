import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/bookmark_state.dart';
import '../../../state/movie_state.dart';
import '../../../widgets/common/empty_state.dart';
import '../../../widgets/movie/movie_grid.dart';

class BookmarkGrid extends StatelessWidget {
  const BookmarkGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final movies = context.watch<MovieState>();
    final saved = [for (final id in context.watch<BookmarkState>().ids) ?movies.byId(id)];
    if (saved.isEmpty) {
      return const EmptyState(
        icon: Icons.bookmark_border_rounded,
        title: 'No bookmarks yet',
        message: 'Press "Add to My List" on a movie to keep it here.',
      );
    }
    return MovieGrid(movies: saved);
  }
}
