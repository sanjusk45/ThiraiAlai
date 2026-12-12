import 'package:flutter/foundation.dart';

import '../models/user/app_user.dart';
import '../services/users/user_service.dart';

/// The account list on the admin's Users page.
class UserState extends ChangeNotifier {
  final UserService _service;
  UserState(this._service);

  List<AppUser> _users = [];
  List<AppUser> get users => List.unmodifiable(_users);

  Future<void> load() async {
    _users = await _service.fetchAll();
    notifyListeners();
  }

  /// False when the username is already taken.
  Future<bool> add(AppUser user, String password) async {
    final added = await _service.add(user, password);
    await load();
    return added;
  }

  Future<void> setBlocked(AppUser user, bool blocked) async {
    await _service.setBlocked(user.username, blocked);
    await load();
  }

  Future<void> delete(AppUser user) async {
    await _service.delete(user.username);
    await load();
  }
}
