import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/bookmark_state.dart';
import '../../../theme/app_colors.dart';

/// Turns gold once the movie is saved in My List.
class BookmarkButton extends StatelessWidget {
  final String movieId;
  const BookmarkButton({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    final saved = context.select<BookmarkState, bool>((s) => s.contains(movieId));
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: saved ? AppColors.gold : AppColors.surfaceHigh,
        foregroundColor: saved ? AppColors.onGold : AppColors.text,
      ),
      onPressed: () => context.read<BookmarkState>().toggle(movieId),
      icon: Icon(saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
      label: Text(saved ? 'In My List' : 'Add to My List'),
    );
  }
}
