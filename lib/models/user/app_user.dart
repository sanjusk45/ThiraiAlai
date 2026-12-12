import 'user_role.dart';

class AppUser {
  /// What the user logs in with. For a sign-up this is the email.
  final String username;
  final String name;
  final UserRole role;

  /// A blocked user cannot log in.
  final bool blocked;

  const AppUser({required this.username, required this.name, required this.role, this.blocked = false});

  bool get isAdmin => role == UserRole.admin;

  /// "@friend", or the plain email.
  String get handle => username.contains('@') ? username : '@$username';

  /// First letter, shown in the profile avatar.
  String get initial => name.isEmpty ? '?' : String.fromCharCode(name.runes.first).toUpperCase();

  AppUser withBlocked(bool value) => AppUser(username: username, name: name, role: role, blocked: value);

  Map<String, dynamic> toJson() => {'username': username, 'name': name, 'role': role.name, 'blocked': blocked};

  factory AppUser.fromJson(Map<String, dynamic> j) => AppUser(
        username: j['username'] as String,
        name: j['name'] as String,
        role: UserRole.values.byName(j['role'] as String),
        blocked: j['blocked'] == true,
      );
}
