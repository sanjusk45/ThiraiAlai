import '../../data/movies/mock_movies.dart';
import '../../data/movies/mock_series.dart';
import '../../models/movie/movie.dart';
import '../storage/local_store.dart';
import 'movie_service.dart';

/// Starts from [mockMovies] and [mockSeries]; the admin's changes are kept on this device.
class MockMovieService implements MovieService {
  static const _key = 'movies_v2';
  final LocalStore _store;
  const MockMovieService(this._store);

  @override
  Future<List<Movie>> fetchAll() async {
    final saved = _store.read(_key);
    if (saved is! List) return [...mockMovies, ...mockSeries];
    return [for (final j in saved) Movie.fromJson(Map<String, dynamic>.from(j as Map))];
  }

  @override
  Future<void> save(Movie movie) async {
    final movies = await fetchAll();
    final i = movies.indexWhere((m) => m.id == movie.id);
    if (i < 0) {
      movies.add(movie);
    } else {
      movies[i] = movie;
    }
    await _write(movies);
  }

  @override
  Future<void> delete(String movieId) async {
    final movies = await fetchAll();
    movies.removeWhere((m) => m.id == movieId);
    await _write(movies);
  }

  Future<void> _write(List<Movie> movies) => _store.write(_key, [for (final m in movies) m.toJson()]);
}
