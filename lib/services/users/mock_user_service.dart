import '../../data/accounts/mock_account.dart';
import '../../models/user/app_user.dart';
import 'mock_account_store.dart';
import 'user_service.dart';

class MockUserService implements UserService {
  final MockAccountStore _accounts;
  const MockUserService(this._accounts);

  @override
  Future<List<AppUser>> fetchAll() async => [for (final a in _accounts.read()) a.user];

  @override
  Future<bool> add(AppUser user, String password) async {
    final list = _accounts.read();
    if (list.any((a) => a.user.username == user.username)) return false;
    await _accounts.write([...list, MockAccount(user, password)]);
    return true;
  }

  @override
  Future<void> setBlocked(String username, bool blocked) => _accounts.write([
        for (final a in _accounts.read())
          a.user.username == username ? MockAccount(a.user.withBlocked(blocked), a.password) : a,
      ]);

  @override
  Future<void> delete(String username) =>
      _accounts.write(_accounts.read().where((a) => a.user.username != username).toList());
}
