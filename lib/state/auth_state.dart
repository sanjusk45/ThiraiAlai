import 'package:flutter/foundation.dart';

import '../models/user/app_user.dart';
import '../services/auth/auth_service.dart';

class AuthState extends ChangeNotifier {
  final AuthService _service;
  AuthState(this._service);

  AppUser? _user;
  AppUser? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isAdmin => _user?.isAdmin ?? false;

  Future<void> restore() async {
    _user = await _service.restore();
    notifyListeners();
  }

  /// False when the username or password is wrong.
  Future<bool> login(String username, String password) async {
    final user = await _service.login(username, password);
    if (user == null) return false;
    _user = user;
    notifyListeners();
    return true;
  }

  /// False when the email already has an account.
  Future<bool> signUp({required String name, required String email, required String password}) async {
    final user = await _service.signUp(name: name, email: email, password: password);
    if (user == null) return false;
    _user = user;
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    await _service.logout();
    _user = null;
    notifyListeners();
  }
}
