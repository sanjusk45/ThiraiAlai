import 'package:flutter/foundation.dart';

import '../services/storage/storage_service.dart';

class StorageState extends ChangeNotifier {
  final StorageService _service;
  StorageState(this._service);

  double get deviceTotalMb => _service.deviceTotalMb;
  double get cacheMb => _service.cacheMb;

  Future<void> clearCache() async {
    await _service.clearCache();
    notifyListeners();
  }
}
