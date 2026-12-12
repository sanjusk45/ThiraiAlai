import '../../models/movie/movie.dart';

abstract class MovieService {
  Future<List<Movie>> fetchAll();

  /// Adds the movie, or replaces the one with the same id.
  Future<void> save(Movie movie);

  Future<void> delete(String movieId);
}
