import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../state/movie_state.dart';
import '../../../state/user_state.dart';
import '../../../widgets/common/count_card.dart';

class DashboardCounts extends StatelessWidget {
  const DashboardCounts({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<MovieState>();
    final users = context.watch<UserState>().users.length;
    final links = state.all.fold(0, (n, m) => n + m.linkCount);
    return Column(
      spacing: 12,
      children: [
        Row(
          spacing: 12,
          children: [
            Expanded(child: CountCard(count: state.movies.length, label: 'Movies')),
            Expanded(child: CountCard(count: state.webSeries.length, label: 'Web series')),
          ],
        ),
        Row(
          spacing: 12,
          children: [
            Expanded(child: CountCard(count: links, label: 'Download links')),
            Expanded(child: CountCard(count: users, label: 'Users')),
          ],
        ),
      ],
    );
  }
}
