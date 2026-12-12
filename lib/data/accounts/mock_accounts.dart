import '../../models/user/app_user.dart';
import '../../models/user/user_role.dart';
import 'mock_account.dart';

/// Demo logins for mock mode only. Remove when the real login API is added.
const mockAccounts = [
  MockAccount(AppUser(username: 'friend', name: 'Friend', role: UserRole.user), 'friend123'),
  MockAccount(AppUser(username: 'admin', name: 'Admin', role: UserRole.admin), 'admin123'),
];
