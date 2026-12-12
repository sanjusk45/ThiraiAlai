import 'art_motif.dart';
import 'episode.dart';
import 'movie_quality.dart';
import 'title_kind.dart';

/// A movie, or a web series when [kind] is series.
class Movie {
  final String id;
  final TitleKind kind;
  final String title;
  final String titleTamil;
  final DateTime releaseDate;
  final String language;
  final double rating;
  final List<String> genres;
  final String overview;

  /// Real image links (from TMDB later). When null the [motif] art is drawn.
  final String? posterUrl;
  final String? backdropUrl;
  final ArtMotif motif;
  final double hue;

  final bool trending;
  final DateTime addedAt;

  /// Download links of a movie. A web series has [episodes] instead.
  final List<MovieQuality> qualities;
  final List<Episode> episodes;

  const Movie({
    required this.id,
    this.kind = TitleKind.movie,
    required this.title,
    this.titleTamil = '',
    required this.releaseDate,
    required this.language,
    required this.rating,
    required this.genres,
    required this.overview,
    this.posterUrl,
    this.backdropUrl,
    this.motif = ArtMotif.waves,
    this.hue = 190,
    this.trending = false,
    required this.addedAt,
    this.qualities = const [],
    this.episodes = const [],
  });

  int get year => releaseDate.year;
  bool get isSeries => kind == TitleKind.series;
  int get linkCount => isSeries ? episodes.fold(0, (n, e) => n + e.qualities.length) : qualities.length;

  /// "480p, 720p" for a movie, "5 episodes" for a web series.
  String get linkSummary {
    if (isSeries) return episodes.length == 1 ? '1 episode' : '${episodes.length} episodes';
    return qualities.isEmpty ? 'No links' : qualities.map((q) => q.label).join(', ');
  }

  Movie copyWith({bool? trending, DateTime? addedAt, List<MovieQuality>? qualities, List<Episode>? episodes}) => Movie(
        id: id,
        kind: kind,
        title: title,
        titleTamil: titleTamil,
        releaseDate: releaseDate,
        language: language,
        rating: rating,
        genres: genres,
        overview: overview,
        posterUrl: posterUrl,
        backdropUrl: backdropUrl,
        motif: motif,
        hue: hue,
        trending: trending ?? this.trending,
        addedAt: addedAt ?? this.addedAt,
        qualities: qualities ?? this.qualities,
        episodes: episodes ?? this.episodes,
      );

  /// Matches the English or the Tamil title.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return q.isEmpty || title.toLowerCase().contains(q) || titleTamil.contains(q);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind.name,
        'title': title,
        'titleTamil': titleTamil,
        'releaseDate': releaseDate.toIso8601String(),
        'language': language,
        'rating': rating,
        'genres': genres,
        'overview': overview,
        'posterUrl': posterUrl,
        'backdropUrl': backdropUrl,
        'motif': motif.name,
        'hue': hue,
        'trending': trending,
        'addedAt': addedAt.toIso8601String(),
        'qualities': [for (final q in qualities) q.toJson()],
        'episodes': [for (final e in episodes) e.toJson()],
      };

  factory Movie.fromJson(Map<String, dynamic> j) => Movie(
        id: j['id'] as String,
        kind: TitleKind.values.asNameMap()[j['kind']] ?? TitleKind.movie,
        title: j['title'] as String,
        titleTamil: j['titleTamil'] as String? ?? '',
        releaseDate: DateTime.parse(j['releaseDate'] as String),
        language: j['language'] as String,
        rating: (j['rating'] as num).toDouble(),
        genres: List<String>.from(j['genres'] as List),
        overview: j['overview'] as String,
        posterUrl: j['posterUrl'] as String?,
        backdropUrl: j['backdropUrl'] as String?,
        motif: ArtMotif.values.byName(j['motif'] as String),
        hue: (j['hue'] as num).toDouble(),
        trending: j['trending'] as bool? ?? false,
        addedAt: DateTime.parse(j['addedAt'] as String),
        qualities: [for (final q in j['qualities'] as List) MovieQuality.fromJson(Map<String, dynamic>.from(q as Map))],
        episodes: [
          for (final e in (j['episodes'] as List?) ?? const []) Episode.fromJson(Map<String, dynamic>.from(e as Map)),
        ],
      );
}
