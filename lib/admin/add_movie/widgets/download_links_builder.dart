import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie_quality.dart';
import '../../widgets/quality_form_sheet.dart';
import '../../widgets/quality_row.dart';

/// The list of qualities for a movie that is not published yet.
class DownloadLinksBuilder extends StatelessWidget {
  final List<MovieQuality> qualities;
  final ValueChanged<List<MovieQuality>> onChanged;
  const DownloadLinksBuilder({super.key, required this.qualities, required this.onChanged});

  Future<void> _add(BuildContext context) async {
    final added = await QualityFormSheet.show(context, taken: {for (final q in qualities) q.label});
    if (added != null) onChanged(MovieQuality.sorted([...qualities, added]));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final q in qualities)
          QualityRow(quality: q, onDelete: () => onChanged(qualities.where((e) => e != q).toList())),
        if (qualities.length < MovieQuality.labels.length)
          OutlinedButton.icon(
            onPressed: () => _add(context),
            icon: const Icon(Icons.add_rounded, size: 20),
            label: const Text('Add quality'),
          ),
      ],
    );
  }
}
