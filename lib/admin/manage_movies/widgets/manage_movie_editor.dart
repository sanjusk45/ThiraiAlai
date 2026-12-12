import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/movie/movie.dart';
import '../../../state/movie_state.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../episodes/episodes_editor.dart';
import 'movie_links_editor.dart';

class ManageMovieEditor extends StatelessWidget {
  final Movie movie;
  const ManageMovieEditor({super.key, required this.movie});

  Future<void> _delete(BuildContext context) async {
    final state = context.read<MovieState>();
    final ok = await confirmDialog(
      context,
      title: 'Delete ${movie.title}?',
      message: 'It is removed for everyone, with all its download links.',
      action: 'Delete',
    );
    if (ok) await state.delete(movie.id);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.read<MovieState>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (movie.isSeries)
          EpisodesEditor(
            episodes: movie.episodes,
            confirmDeletes: true,
            onChanged: (e) => state.save(movie.copyWith(episodes: e)),
          )
        else
          MovieLinksEditor(movie: movie),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          title: const Text('Show in Trending', style: TextStyle(fontSize: 14)),
          value: movie.trending,
          onChanged: (v) => state.save(movie.copyWith(trending: v)),
        ),
        OutlinedButton(
          style: OutlinedButton.styleFrom(foregroundColor: AppColors.danger),
          onPressed: () => _delete(context),
          child: Text(movie.isSeries ? 'Delete web series' : 'Delete movie'),
        ),
      ],
    );
  }
}
