import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../models/movie/movie.dart';
import '../../../theme/app_colors.dart';
import 'banner_slide.dart';

/// Latest movies, changing every five seconds.
class NewMoviesBanner extends StatefulWidget {
  final List<Movie> movies;
  const NewMoviesBanner({super.key, required this.movies});

  @override
  State<NewMoviesBanner> createState() => _NewMoviesBannerState();
}

class _NewMoviesBannerState extends State<NewMoviesBanner> {
  final _pages = PageController();
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _restartTimer();
  }

  @override
  void didUpdateWidget(NewMoviesBanner old) {
    super.didUpdateWidget(old);
    // A new movie was published (or one deleted): show the newest first.
    if (old.movies.first.id != widget.movies.first.id || _page >= widget.movies.length) {
      _page = 0;
      if (_pages.hasClients) _pages.jumpToPage(0);
    }
  }

  void _restartTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!_pages.hasClients || widget.movies.length < 2) return;
      _pages.animateToPage(
        (_page + 1) % widget.movies.length,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = (MediaQuery.sizeOf(context).width * 0.62).clamp(220.0, 380.0);
    return Column(
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: _pages,
            itemCount: widget.movies.length,
            onPageChanged: (i) {
              setState(() => _page = i);
              _restartTimer();
            },
            itemBuilder: (_, i) => BannerSlide(movie: widget.movies[i]),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.movies.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _page ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == _page ? AppColors.gold : AppColors.outline,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
