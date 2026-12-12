abstract class NetworkService {
  Future<bool> isOnWifi();

  /// Emits whenever the connection changes: true on Wi-Fi.
  Stream<bool> get wifiChanges;
}
