import '../../data/movies/mock_tmdb_movies.dart';
import '../../data/movies/mock_tmdb_series.dart';
import '../../models/movie/movie.dart';
import '../../models/movie/title_kind.dart';
import 'tmdb_service.dart';

class MockTmdbService implements TmdbService {
  const MockTmdbService();

  @override
  Future<List<Movie>> search(String query, {TitleKind kind = TitleKind.movie}) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (query.trim().isEmpty) return const [];
    return [
      for (final m in kind == TitleKind.series ? mockTmdbSeries : mockTmdbMovies)
        if (m.matches(query)) m,
    ];
  }
}
