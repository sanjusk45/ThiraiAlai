import '../../widgets/vintage_icons/painters/add_movie_icon_painter.dart';
import '../../widgets/vintage_icons/painters/dashboard_icon_painter.dart';
import '../../widgets/vintage_icons/painters/manage_movies_icon_painter.dart';
import '../../widgets/vintage_icons/painters/users_icon_painter.dart';
import '../../widgets/vintage_icons/painters/web_series_icon_painter.dart';
import '../../widgets/vintage_icons/vintage_icon.dart';

/// The pages of the admin side menu.
enum AdminSection {
  dashboard('Dashboard', DashboardIconPainter.new),
  addMovie('Add Movie', AddMovieIconPainter.new),
  addWebSeries('Add Web Series', WebSeriesIconPainter.new),
  manageMovies('Manage Movies', ManageMoviesIconPainter.new),
  users('Users', UsersIconPainter.new);

  final String label;
  final VintageIconBuilder icon;
  const AdminSection(this.label, this.icon);
}
