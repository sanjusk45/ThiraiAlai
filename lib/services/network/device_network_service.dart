import 'package:connectivity_plus/connectivity_plus.dart';

import 'network_service.dart';

class DeviceNetworkService implements NetworkService {
  const DeviceNetworkService();

  /// A cable counts as Wi-Fi: it does not use mobile data.
  static bool _isWifi(List<ConnectivityResult> r) =>
      r.contains(ConnectivityResult.wifi) || r.contains(ConnectivityResult.ethernet);

  @override
  Future<bool> isOnWifi() async => _isWifi(await Connectivity().checkConnectivity());

  @override
  Stream<bool> get wifiChanges => Connectivity().onConnectivityChanged.map(_isWifi);
}
