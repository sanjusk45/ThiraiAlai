import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../models/movie/movie.dart';
import '../../../state/download_state.dart';
import '../../../state/settings_state.dart';
import '../../downloads/download_actions.dart';
import '../../movie_details/movie_details_screen.dart';

/// Downloads in the default quality. Opens Movie Details to choose when the
/// setting is "Ask every time", the movie lacks that quality, or it is
/// already in Downloads.
class GetButton extends StatelessWidget {
  final Movie movie;
  const GetButton({super.key, required this.movie});

  void _press(BuildContext context) {
    final wanted = context.read<SettingsState>().defaultQuality;
    for (final q in movie.qualities) {
      if (q.label == wanted && context.read<DownloadState>().find(movie.id, q.label) == null) {
        startDownload(context, movie, q);
        return;
      }
    }
    MovieDetailsScreen.open(context, movie.id);
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: () => _press(context),
      icon: const Icon(Icons.download_rounded, size: 20),
      label: const Text('Get'),
    );
  }
}
