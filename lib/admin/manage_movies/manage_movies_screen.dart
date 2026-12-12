import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/movie/title_kind.dart';
import '../../state/movie_state.dart';
import '../../widgets/common/choice_pill.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/search_field.dart';
import 'widgets/manage_movie_tile.dart';

/// Every published movie and web series.
class ManageMoviesScreen extends StatefulWidget {
  const ManageMoviesScreen({super.key});

  @override
  State<ManageMoviesScreen> createState() => _ManageMoviesScreenState();
}

class _ManageMoviesScreenState extends State<ManageMoviesScreen> {
  static const _kinds = {null: 'All', TitleKind.movie: 'Movies', TitleKind.series: 'Web series'};
  String _query = '';
  TitleKind? _kind;

  @override
  Widget build(BuildContext context) {
    final found = context.watch<MovieState>().search(_query, kind: _kind);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
          child: SearchField(hint: 'Search your movies', onChanged: (v) => setState(() => _query = v)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final MapEntry(:key, :value) in _kinds.entries)
                ChoicePill(label: value, selected: key == _kind, onTap: () => setState(() => _kind = key)),
            ],
          ),
        ),
        Expanded(
          child: found.isEmpty
              ? const EmptyState(
                  icon: Icons.video_library_outlined,
                  title: 'Nothing here',
                  message: 'Add a movie or web series, or clear the search.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: found.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (_, i) => ManageMovieTile(key: ValueKey(found[i].id), movie: found[i]),
                ),
        ),
      ],
    );
  }
}
