import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/movie/movie.dart';
import '../../../models/movie/movie_quality.dart';
import '../../../state/movie_state.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../widgets/quality_form_sheet.dart';
import '../../widgets/quality_row.dart';

/// Download links of a published movie.
class MovieLinksEditor extends StatelessWidget {
  final Movie movie;
  const MovieLinksEditor({super.key, required this.movie});

  Future<void> _add(BuildContext context) async {
    final state = context.read<MovieState>();
    final added = await QualityFormSheet.show(context, taken: {for (final q in movie.qualities) q.label});
    if (added != null) {
      await state.save(movie.copyWith(qualities: MovieQuality.sorted([...movie.qualities, added])));
    }
  }

  Future<void> _remove(BuildContext context, MovieQuality quality) async {
    final state = context.read<MovieState>();
    final ok = await confirmDialog(
      context,
      title: 'Remove ${quality.label}?',
      message: 'Users can no longer download ${movie.title} in ${quality.label}.',
      action: 'Remove',
    );
    if (ok) {
      await state.save(movie.copyWith(qualities: movie.qualities.where((q) => q.label != quality.label).toList()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final full = movie.qualities.length >= MovieQuality.labels.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final q in movie.qualities) QualityRow(quality: q, onDelete: () => _remove(context, q)),
        FilledButton(onPressed: full ? null : () => _add(context), child: const Text('Add quality')),
      ],
    );
  }
}
