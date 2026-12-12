import '../../models/movie/movie.dart';
import '../../models/movie/title_kind.dart';

/// Finds movie details (poster, backdrop, story, date, language, rating).
/// The results have no download links or episodes yet.
abstract class TmdbService {
  Future<List<Movie>> search(String query, {TitleKind kind = TitleKind.movie});
}
