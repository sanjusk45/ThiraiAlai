/// Device space and the app's own cache.
abstract class StorageService {
  double get deviceTotalMb;
  double get cacheMb;
  Future<void> clearCache();
}
