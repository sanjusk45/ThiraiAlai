import 'package:material_ui/material_ui.dart';

import '../../models/user/app_user.dart';
import '../../theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  final AppUser user;
  final double radius;
  const ProfileAvatar({super.key, required this.user, this.radius = 17});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.gold,
      child: Text(
        user.initial,
        style: TextStyle(color: AppColors.onGold, fontSize: radius * 0.95, fontWeight: FontWeight.w800),
      ),
    );
  }
}
