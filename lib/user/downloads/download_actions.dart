import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/movie/movie.dart';
import '../../models/movie/movie_quality.dart';
import '../../state/download_state.dart';

void _say(ScaffoldMessengerState messenger, String text) => messenger
  ..hideCurrentSnackBar()
  ..showSnackBar(SnackBar(duration: const Duration(seconds: 2), content: Text(text)));

const _needsWifi = 'Connect to Wi-Fi, or turn off "Download on Wi-Fi only" in Settings';

Future<void> startDownload(BuildContext context, Movie movie, MovieQuality quality, {String episode = ''}) async {
  final messenger = ScaffoldMessenger.of(context);
  final started = await context.read<DownloadState>().start(movie, quality, episode: episode);
  _say(messenger, started ? 'Downloading ${movie.title} $episode ${quality.label}'.replaceAll('  ', ' ') : _needsWifi);
}

Future<void> resumeDownload(BuildContext context, String id) async {
  final messenger = ScaffoldMessenger.of(context);
  final resumed = await context.read<DownloadState>().resume(id);
  if (!resumed) _say(messenger, _needsWifi);
}
