import 'movie_quality.dart';

/// One episode of a web series, with its own download links.
class Episode {
  final int season;
  final int number;
  final String title;
  final List<MovieQuality> qualities;

  const Episode({required this.season, required this.number, required this.title, this.qualities = const []});

  /// "S1 E3", unique inside one series.
  String get code => 'S$season E$number';

  Episode withQualities(Iterable<MovieQuality> list) =>
      Episode(season: season, number: number, title: title, qualities: MovieQuality.sorted(list));

  static List<Episode> sorted(Iterable<Episode> list) => list.toList()
    ..sort((a, b) => a.season != b.season ? a.season.compareTo(b.season) : a.number.compareTo(b.number));

  Map<String, dynamic> toJson() => {
        'season': season,
        'number': number,
        'title': title,
        'qualities': [for (final q in qualities) q.toJson()],
      };

  factory Episode.fromJson(Map<String, dynamic> j) => Episode(
        season: j['season'] as int,
        number: j['number'] as int,
        title: j['title'] as String,
        qualities: [for (final q in j['qualities'] as List) MovieQuality.fromJson(Map<String, dynamic>.from(q as Map))],
      );
}
