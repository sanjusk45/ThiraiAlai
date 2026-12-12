import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import 'bookmark_button.dart';
import 'share_button.dart';

class DetailsActionBar extends StatelessWidget {
  final Movie movie;
  const DetailsActionBar({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: BookmarkButton(movieId: movie.id)),
        const SizedBox(width: 12),
        ShareButton(movie: movie),
      ],
    );
  }
}
