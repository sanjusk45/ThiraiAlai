import '../../models/movie/movie_quality.dart';

abstract class DownloadService {
  /// Emits progress from [from] up to 1.0, then closes.
  /// Cancelling the subscription pauses the transfer.
  Stream<double> download(MovieQuality quality, {double from = 0});
}
