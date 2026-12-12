import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/movie/episode.dart';
import '../../models/movie/movie.dart';
import '../../models/movie/title_kind.dart';
import '../../state/movie_state.dart';
import '../add_movie/widgets/movie_preview_card.dart';
import '../add_movie/widgets/publish_section.dart';
import '../add_movie/widgets/step_heading.dart';
import '../add_movie/widgets/tmdb_search_panel.dart';
import '../episodes/episodes_editor.dart';

/// Like Add Movie, with episodes in step 3.
class AddWebSeriesScreen extends StatefulWidget {
  final VoidCallback onPublished;
  const AddWebSeriesScreen({super.key, required this.onPublished});

  @override
  State<AddWebSeriesScreen> createState() => _AddWebSeriesScreenState();
}

class _AddWebSeriesScreenState extends State<AddWebSeriesScreen> {
  Movie? _series;
  List<Episode> _episodes = [];

  void _select(Movie? series) => setState(() {
        _series = series;
        _episodes = [];
      });

  Future<void> _publish(bool trending) async {
    final series = _series!.copyWith(episodes: _episodes, trending: trending);
    final messenger = ScaffoldMessenger.of(context);
    await context.read<MovieState>().publish(series);
    if (!mounted) return;
    _select(null);
    messenger.showSnackBar(SnackBar(content: Text('${series.title} is now on the Home screen')));
    widget.onPublished();
  }

  @override
  Widget build(BuildContext context) {
    final series = _series;
    final ready = _episodes.isNotEmpty && _episodes.every((e) => e.qualities.isNotEmpty);
    // Not a lazy list: the Publish choices must survive scrolling.
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (series == null) ...[
            const StepHeading(step: 1, title: 'Find the web series'),
            TmdbSearchPanel(kind: TitleKind.series, onSelect: _select),
          ] else ...[
            const StepHeading(step: 2, title: 'Check the details'),
            MoviePreviewCard(movie: series, onChange: () => _select(null)),
            const SizedBox(height: 28),
            const StepHeading(step: 3, title: 'Add episodes'),
            EpisodesEditor(episodes: _episodes, onChanged: (e) => setState(() => _episodes = e)),
            const SizedBox(height: 20),
            PublishSection(
              canPublish: ready,
              hint: 'Add at least one quality to every episode to publish.',
              onPublish: _publish,
            ),
          ],
        ],
      ),
    );
  }
}
