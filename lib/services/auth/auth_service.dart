import '../../models/user/app_user.dart';

abstract class AuthService {
  /// The user who is still signed in from last time, if any.
  Future<AppUser?> restore();

  /// Returns null when the username or password is wrong.
  Future<AppUser?> login(String username, String password);

  /// Creates a normal user and signs in. Null when the email is taken.
  Future<AppUser?> signUp({required String name, required String email, required String password});

  Future<void> logout();
}
