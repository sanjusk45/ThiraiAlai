import '../../models/movie/movie_quality.dart';
import 'download_service.dart';

/// Pretends to download at [speed] megabytes per second. No file is saved.
class MockDownloadService implements DownloadService {
  final double speed;
  const MockDownloadService({this.speed = 60});

  static const _tick = Duration(milliseconds: 250);

  @override
  Stream<double> download(MovieQuality quality, {double from = 0}) async* {
    final sizeMb = quality.sizeMb <= 0 ? 500 : quality.sizeMb;
    final step = speed * (_tick.inMilliseconds / 1000) / sizeMb;
    var progress = from;
    while (progress < 1) {
      await Future<void>.delayed(_tick);
      progress = (progress + step).clamp(0.0, 1.0);
      yield progress;
    }
  }
}
