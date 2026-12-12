import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';

/// Copies the movie name and details, ready to paste in a chat.
class ShareButton extends StatelessWidget {
  final Movie movie;
  const ShareButton({super.key, required this.movie});

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
      ClipboardData(text: '${movie.title} (${movie.year}), ${movie.language}, rating ${movie.rating}\n${movie.overview}'),
    );
    messenger.showSnackBar(const SnackBar(content: Text('Movie details copied')));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      tooltip: 'Copy movie details',
      style: IconButton.styleFrom(
        backgroundColor: AppColors.surfaceHigh,
        foregroundColor: AppColors.text,
        fixedSize: const Size(46, 46),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () => _copy(context),
      icon: const Icon(Icons.share_outlined, size: 21),
    );
  }
}
