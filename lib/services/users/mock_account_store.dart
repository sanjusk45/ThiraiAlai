import '../../data/accounts/mock_account.dart';
import '../../data/accounts/mock_accounts.dart';
import '../../models/user/app_user.dart';
import '../storage/local_store.dart';

/// The demo account list, shared by the mock login and the Users page.
/// Mock only: passwords are kept as plain text on this device. The real
/// backend must store password hashes instead.
class MockAccountStore {
  static const _key = 'mock_accounts';
  final LocalStore _store;
  const MockAccountStore(this._store);

  List<MockAccount> read() {
    final saved = _store.read(_key);
    if (saved is! List) return List.of(mockAccounts);
    return [
      for (final j in saved.cast<Map>())
        MockAccount(AppUser.fromJson(Map<String, dynamic>.from(j['user'] as Map)), j['password'] as String),
    ];
  }

  Future<void> write(List<MockAccount> list) =>
      _store.write(_key, [for (final a in list) {'user': a.user.toJson(), 'password': a.password}]);
}
