import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/movie/movie.dart';
import '../../../models/movie/title_kind.dart';
import '../../../services/tmdb/tmdb_service.dart';
import '../../../state/movie_state.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/search_field.dart';
import 'tmdb_result_tile.dart';

/// Searches while typing and lists the matches.
class TmdbSearchPanel extends StatefulWidget {
  final TitleKind kind;
  final ValueChanged<Movie> onSelect;
  const TmdbSearchPanel({super.key, this.kind = TitleKind.movie, required this.onSelect});

  @override
  State<TmdbSearchPanel> createState() => _TmdbSearchPanelState();
}

class _TmdbSearchPanelState extends State<TmdbSearchPanel> {
  Timer? _debounce;
  String _query = '';
  bool _loading = false;
  bool _failed = false;
  List<Movie> _results = [];

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _changed(String value) {
    _debounce?.cancel();
    setState(() {
      _query = value.trim();
      _loading = _query.isNotEmpty;
      _failed = false;
      _results = [];
    });
    if (_query.isNotEmpty) _debounce = Timer(const Duration(milliseconds: 300), _search);
  }

  Future<void> _search() async {
    final query = _query;
    var failed = false;
    var results = <Movie>[];
    try {
      results = await context.read<TmdbService>().search(query, kind: widget.kind);
    } catch (_) {
      failed = true;
    }
    // Ignore an old answer when the text has changed since.
    if (!mounted || query != _query) return;
    setState(() {
      _loading = false;
      _failed = failed;
      _results = results;
    });
  }

  bool get _series => widget.kind == TitleKind.series;

  String get _message {
    if (_query.isEmpty) {
      return 'Type the name. The poster, story, date, language and rating fill in by themselves.\n\n'
          'Demo data: try ${_series ? '"Caminandes" or "Nila"' : '"Sintel", "Spring" or "Alai"'}.';
    }
    if (_failed) return 'Search failed. Check the internet connection and type again.';
    return 'Nothing found for "$_query". The demo search only knows a few titles.';
  }

  @override
  Widget build(BuildContext context) {
    final movies = context.watch<MovieState>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SearchField(hint: _series ? 'Web series name' : 'Movie name', onChanged: _changed),
        const SizedBox(height: 14),
        if (_loading)
          const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()))
        else if (_results.isEmpty)
          Text(_message, style: const TextStyle(color: AppColors.textMuted, height: 1.45))
        else
          for (final m in _results)
            TmdbResultTile(movie: m, alreadyAdded: movies.byId(m.id) != null, onTap: () => widget.onSelect(m)),
      ],
    );
  }
}
