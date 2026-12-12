import 'package:flutter/foundation.dart';

import '../services/storage/local_store.dart';

/// Bookmarked movie ids, kept separately for each user.
class BookmarkState extends ChangeNotifier {
  final LocalStore _store;
  BookmarkState(this._store);

  String? _username;
  List<String> _ids = [];

  /// Latest bookmark first.
  List<String> get ids => List.unmodifiable(_ids);
  bool contains(String movieId) => _ids.contains(movieId);

  void loadFor(String? username) {
    if (username == _username) return;
    _username = username;
    final saved = username == null ? null : _store.read(_key);
    _ids = saved is List ? List<String>.from(saved) : [];
    notifyListeners();
  }

  /// Returns true when the movie is now bookmarked.
  bool toggle(String movieId) {
    final added = !_ids.remove(movieId);
    if (added) _ids.insert(0, movieId);
    _store.write(_key, _ids);
    notifyListeners();
    return added;
  }

  String get _key => 'bookmarks_$_username';
}
