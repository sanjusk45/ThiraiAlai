import '../../models/user/app_user.dart';
import '../../models/user/user_role.dart';
import '../storage/local_store.dart';
import '../users/mock_account_store.dart';
import '../users/mock_user_service.dart';
import 'auth_service.dart';

class MockAuthService implements AuthService {
  static const _key = 'session_username';
  final LocalStore _store;
  final MockAccountStore _accounts;
  const MockAuthService(this._store, this._accounts);

  @override
  Future<AppUser?> restore() async {
    final username = _store.read(_key);
    for (final a in _accounts.read()) {
      if (a.user.username == username && !a.user.blocked) return a.user;
    }
    return null;
  }

  @override
  Future<AppUser?> login(String username, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    for (final a in _accounts.read()) {
      if (a.user.username == username.trim().toLowerCase() && a.password == password && !a.user.blocked) {
        await _store.write(_key, a.user.username);
        return a.user;
      }
    }
    return null;
  }

  @override
  Future<AppUser?> signUp({required String name, required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    // Always a normal user: admins are only made on the Users page.
    final user = AppUser(username: email, name: name, role: UserRole.user);
    if (!await MockUserService(_accounts).add(user, password)) return null;
    await _store.write(_key, email);
    return user;
  }

  @override
  Future<void> logout() => _store.remove(_key);
}
