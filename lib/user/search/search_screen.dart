import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/movie_state.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/search_field.dart';
import '../../widgets/layout/main_app_bar.dart';
import '../../widgets/movie/movie_grid.dart';
import 'widgets/language_filter.dart';

/// Results update on every letter typed.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';
  String? _language;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<MovieState>();
    final languages = state.languages;
    // The last movie of the chosen language may have been deleted.
    final language = languages.contains(_language) ? _language : null;
    final results = state.search(_query, language: language);

    return Scaffold(
      appBar: const MainAppBar(title: 'Search', tamil: 'தேடல்'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: SearchField(hint: 'Search movies and web series', onChanged: (v) => setState(() => _query = v)),
          ),
          LanguageFilter(languages: languages, selected: language, onSelect: (l) => setState(() => _language = l)),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'Nothing found',
                    message: 'Check the spelling or choose another language.',
                  )
                : MovieGrid(movies: results),
          ),
        ],
      ),
    );
  }
}
