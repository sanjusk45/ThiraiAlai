import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/movie_state.dart';
import '../../widgets/common/section_title.dart';
import '../panel/admin_section.dart';
import 'widgets/dashboard_counts.dart';
import 'widgets/recent_movie_tile.dart';

class DashboardScreen extends StatelessWidget {
  final ValueChanged<AdminSection> onOpen;
  const DashboardScreen({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final movies = context.watch<MovieState>().all;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        const DashboardCounts(),
        const SizedBox(height: 16),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: FilledButton(onPressed: () => onOpen(AdminSection.addMovie), child: const Text('Add Movie')),
            ),
            Expanded(
              child: FilledButton(onPressed: () => onOpen(AdminSection.addWebSeries), child: const Text('Add Web Series')),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionTitle('Recently added'),
        const SizedBox(height: 12),
        if (movies.isEmpty) const Text('No movies yet. Press Add Movie to publish the first one.'),
        for (final m in movies.take(5)) RecentMovieTile(movie: m),
      ],
    );
  }
}
