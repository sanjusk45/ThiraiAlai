import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie_quality.dart';
import '../../theme/app_colors.dart';

/// One saved quality with its link and a delete button.
class QualityRow extends StatelessWidget {
  final MovieQuality quality;
  final VoidCallback onDelete;
  const QualityRow({super.key, required this.quality, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(14, 8, 4, 8),
      decoration: BoxDecoration(color: AppColors.surfaceHigh, borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          SizedBox(width: 56, child: Text(quality.label, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.gold))),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${quality.size}, ${quality.audio}', style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(
                  quality.url,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove ${quality.label}',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
