import 'package:material_ui/material_ui.dart';

import '../../models/movie/episode.dart';
import '../../models/movie/movie_quality.dart';
import '../../widgets/common/confirm_dialog.dart';
import '../widgets/quality_form_sheet.dart';
import 'widgets/episode_editor_card.dart';
import 'widgets/episode_form_sheet.dart';

/// Add and remove episodes and their links. Used by Add Web Series and by
/// Manage Movies; there ([confirmDeletes]) the links are already public.
class EpisodesEditor extends StatelessWidget {
  final List<Episode> episodes;
  final bool confirmDeletes;
  final ValueChanged<List<Episode>> onChanged;
  const EpisodesEditor({super.key, required this.episodes, this.confirmDeletes = false, required this.onChanged});

  void _replace(Episode old, Episode? now) =>
      onChanged([for (final e in episodes) if (e.code != old.code) e else ?now]);

  Future<void> _addEpisode(BuildContext context) async {
    final added = await EpisodeFormSheet.show(context, existing: episodes);
    if (added != null) onChanged(Episode.sorted([...episodes, added]));
  }

  Future<void> _addQuality(BuildContext context, Episode e) async {
    final added = await QualityFormSheet.show(context, taken: {for (final q in e.qualities) q.label});
    if (added != null) _replace(e, e.withQualities([...e.qualities, added]));
  }

  Future<void> _removeQuality(BuildContext context, Episode e, MovieQuality q) async {
    if (await _sure(context, '${e.code} ${q.label}')) {
      _replace(e, e.withQualities(e.qualities.where((x) => x.label != q.label)));
    }
  }

  Future<void> _removeEpisode(BuildContext context, Episode e) async {
    if (await _sure(context, '${e.code} ${e.title}')) _replace(e, null);
  }

  Future<bool> _sure(BuildContext context, String what) async =>
      !confirmDeletes ||
      await confirmDialog(
        context,
        title: 'Remove $what?',
        message: 'Users can no longer download it.',
        action: 'Remove',
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final e in episodes)
          EpisodeEditorCard(
            key: ValueKey(e.code),
            episode: e,
            onAddQuality: () => _addQuality(context, e),
            onRemoveQuality: (q) => _removeQuality(context, e, q),
            onRemove: () => _removeEpisode(context, e),
          ),
        OutlinedButton.icon(
          onPressed: () => _addEpisode(context),
          icon: const Icon(Icons.add_rounded, size: 20),
          label: const Text('Add episode'),
        ),
      ],
    );
  }
}
