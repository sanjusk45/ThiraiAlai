import 'package:material_ui/material_ui.dart';

import '../../models/movie/movie.dart';
import 'scene_painter.dart';

/// Shows [url] when there is one, otherwise the drawn scene of [movie].
class MovieArt extends StatelessWidget {
  final Movie movie;
  final String? url;
  const MovieArt({super.key, required this.movie, this.url});

  @override
  Widget build(BuildContext context) {
    final scene = RepaintBoundary(
      child: CustomPaint(painter: ScenePainter(motif: movie.motif, hue: movie.hue), size: Size.infinite),
    );
    if (url == null) return scene;
    return Image.network(url!, fit: BoxFit.cover, errorBuilder: (_, _, _) => scene);
  }
}
