import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../models/movie/movie.dart';
import '../models/movie/title_kind.dart';
import '../services/movies/movie_service.dart';

/// Movies and web series, shared by the user screens and the admin screens.
class MovieState extends ChangeNotifier {
  final MovieService _service;
  MovieState(this._service);

  List<Movie> _all = [];
  bool _loading = true;

  bool get loading => _loading;

  /// Everything, newest first.
  List<Movie> get all => List.unmodifiable(_all);
  List<Movie> get movies => search('', kind: TitleKind.movie);
  List<Movie> get webSeries => search('', kind: TitleKind.series);
  List<Movie> get newest => _all.take(AppConfig.bannerCount).toList();
  List<Movie> get trending => _all.where((m) => m.trending).toList();
  List<String> get languages => {for (final m in _all) m.language}.toList()..sort();

  Movie? byId(String id) {
    for (final m in _all) {
      if (m.id == id) return m;
    }
    return null;
  }

  Future<void> load() async {
    final list = await _service.fetchAll();
    _all = list..sort((a, b) => b.addedAt.compareTo(a.addedAt));
    _loading = false;
    notifyListeners();
  }

  /// A null [language] or [kind] means all of them.
  List<Movie> search(String query, {String? language, TitleKind? kind}) => [
        for (final m in _all)
          if (m.matches(query) && (language == null || m.language == language) && (kind == null || m.kind == kind)) m,
      ];

  Future<void> publish(Movie movie) => save(movie.copyWith(addedAt: DateTime.now()));

  Future<void> save(Movie movie) async {
    await _service.save(movie);
    await load();
  }

  Future<void> delete(String movieId) async {
    await _service.delete(movieId);
    await load();
  }
}
