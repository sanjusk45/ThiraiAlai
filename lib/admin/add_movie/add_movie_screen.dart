import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/movie/movie.dart';
import '../../models/movie/movie_quality.dart';
import '../../state/movie_state.dart';
import 'widgets/download_links_builder.dart';
import 'widgets/movie_preview_card.dart';
import 'widgets/publish_section.dart';
import 'widgets/step_heading.dart';
import 'widgets/tmdb_search_panel.dart';

/// Step 1 search, step 2 auto-filled details, step 3 links and Publish.
class AddMovieScreen extends StatefulWidget {
  final VoidCallback onPublished;
  const AddMovieScreen({super.key, required this.onPublished});

  @override
  State<AddMovieScreen> createState() => _AddMovieScreenState();
}

class _AddMovieScreenState extends State<AddMovieScreen> {
  Movie? _movie;
  List<MovieQuality> _qualities = [];

  void _select(Movie? movie) => setState(() {
        _movie = movie;
        _qualities = [];
      });

  Future<void> _publish(bool trending) async {
    final movie = _movie!.copyWith(qualities: _qualities, trending: trending);
    final messenger = ScaffoldMessenger.of(context);
    await context.read<MovieState>().publish(movie);
    if (!mounted) return;
    _select(null);
    messenger.showSnackBar(SnackBar(content: Text('${movie.title} is now on the Home screen')));
    widget.onPublished();
  }

  @override
  Widget build(BuildContext context) {
    final movie = _movie;
    // Not a lazy list: the Publish choices must survive scrolling.
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (movie == null) ...[
            const StepHeading(step: 1, title: 'Find the movie'),
            TmdbSearchPanel(onSelect: _select),
          ] else ...[
            const StepHeading(step: 2, title: 'Check the details'),
            MoviePreviewCard(movie: movie, onChange: () => _select(null)),
            const SizedBox(height: 28),
            const StepHeading(step: 3, title: 'Add download links'),
            DownloadLinksBuilder(qualities: _qualities, onChanged: (q) => setState(() => _qualities = q)),
            const SizedBox(height: 20),
            PublishSection(
              canPublish: _qualities.isNotEmpty,
              hint: 'Add at least one quality to publish.',
              onPublish: _publish,
            ),
          ],
        ],
      ),
    );
  }
}
