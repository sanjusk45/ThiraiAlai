import '../../models/user/app_user.dart';

/// Accounts, managed by the admin.
abstract class UserService {
  Future<List<AppUser>> fetchAll();

  /// False when the username is already taken.
  Future<bool> add(AppUser user, String password);

  Future<void> setBlocked(String username, bool blocked);
  Future<void> delete(String username);
}
