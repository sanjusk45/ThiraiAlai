import 'package:material_ui/material_ui.dart';

import '../../../models/movie/file_size_text.dart';
import '../../../theme/app_colors.dart';

/// "8.4 GB used by Thirai Alai" with a bar of the whole device space.
class StorageBar extends StatelessWidget {
  final double moviesMb;
  final double cacheMb;
  final double totalMb;
  const StorageBar({super.key, required this.moviesMb, required this.cacheMb, required this.totalMb});

  @override
  Widget build(BuildContext context) {
    final used = moviesMb + cacheMb;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${fileSizeText(used)} used by Thirai Alai', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: (used / totalMb).clamp(0.0, 1.0),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
            color: AppColors.gold,
            backgroundColor: AppColors.outline,
          ),
          const SizedBox(height: 8),
          Text(
            'Movies ${fileSizeText(moviesMb)}, cache ${fileSizeText(cacheMb)}, device ${fileSizeText(totalMb)}',
            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
