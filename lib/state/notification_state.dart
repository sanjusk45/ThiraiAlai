import 'package:flutter/foundation.dart';

import '../models/movie/movie.dart';
import '../services/storage/local_store.dart';

/// Remembers when each user last looked at the notifications. Every movie or
/// web series published after that is new to them.
class NotificationState extends ChangeNotifier {
  /// A first-time user gets the titles of the last week as new.
  static const _firstLook = Duration(days: 7);

  final LocalStore _store;
  NotificationState(this._store);

  String? _username;
  DateTime _seenAt = DateTime.now();

  bool isNew(Movie movie) => movie.addedAt.isAfter(_seenAt);

  void loadFor(String? username) {
    if (username == _username) return;
    _username = username;
    final saved = username == null ? null : _store.read(_key);
    _seenAt = (saved is String ? DateTime.tryParse(saved) : null) ?? DateTime.now().subtract(_firstLook);
    notifyListeners();
  }

  void markSeen() {
    if (_username == null) return;
    _seenAt = DateTime.now();
    _store.write(_key, _seenAt.toIso8601String());
    notifyListeners();
  }

  String get _key => 'notifications_seen_$_username';
}
