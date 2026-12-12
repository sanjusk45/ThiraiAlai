import '../movie/movie.dart';
import '../movie/movie_quality.dart';
import 'download_status.dart';

/// A movie file being downloaded. Keeps its own copy of the movie so the row
/// still works if the admin deletes that movie later.
class DownloadItem {
  final Movie movie;
  final MovieQuality quality;

  /// "S1 E2" for a web series, empty for a movie.
  final String episode;
  final DownloadStatus status;

  /// 0.0 to 1.0
  final double progress;

  const DownloadItem({
    required this.movie,
    required this.quality,
    this.episode = '',
    this.status = DownloadStatus.downloading,
    this.progress = 0,
  });

  static String idFor(String movieId, String qualityLabel, [String episode = '']) =>
      '$movieId|$episode|$qualityLabel';

  String get id => idFor(movie.id, quality.label, episode);
  String get title => episode.isEmpty ? movie.title : '${movie.title} $episode';
  int get percent => (progress * 100).floor();
  bool get isCompleted => status == DownloadStatus.completed;
  bool get isDownloading => status == DownloadStatus.downloading;

  DownloadItem copyWith({DownloadStatus? status, double? progress}) => DownloadItem(
        movie: movie,
        quality: quality,
        episode: episode,
        status: status ?? this.status,
        progress: progress ?? this.progress,
      );

  Map<String, dynamic> toJson() => {
        'movie': movie.toJson(),
        'quality': quality.toJson(),
        'episode': episode,
        'status': status.name,
        'progress': progress,
      };

  factory DownloadItem.fromJson(Map<String, dynamic> j) => DownloadItem(
        movie: Movie.fromJson(Map<String, dynamic>.from(j['movie'] as Map)),
        quality: MovieQuality.fromJson(Map<String, dynamic>.from(j['quality'] as Map)),
        episode: j['episode'] as String? ?? '',
        status: DownloadStatus.values.byName(j['status'] as String),
        progress: (j['progress'] as num).toDouble(),
      );
}
