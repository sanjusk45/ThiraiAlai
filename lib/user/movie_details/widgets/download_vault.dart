import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/section_title.dart';
import 'quality_card.dart';

/// One card for each quality. Download only, there is no streaming.
class DownloadVault extends StatelessWidget {
  final Movie movie;
  const DownloadVault({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Downloads'),
        const SizedBox(height: 12),
        if (movie.qualities.isEmpty)
          const Text('No download links yet.', style: TextStyle(color: AppColors.textMuted)),
        for (final q in movie.qualities)
          Padding(padding: const EdgeInsets.only(bottom: 10), child: QualityCard(movie: movie, quality: q)),
      ],
    );
  }
}
