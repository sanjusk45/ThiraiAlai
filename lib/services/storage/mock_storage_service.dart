import 'package:flutter/painting.dart';

import 'local_store.dart';
import 'storage_service.dart';

/// Demo numbers: a 64 GB phone with a 36 MB cache until it is cleared.
class MockStorageService implements StorageService {
  static const _key = 'cache_mb';
  final LocalStore _store;
  const MockStorageService(this._store);

  @override
  double get deviceTotalMb => 64 * 1024;

  @override
  double get cacheMb {
    final saved = _store.read(_key);
    return saved is num ? saved.toDouble() : 36;
  }

  @override
  Future<void> clearCache() async {
    PaintingBinding.instance.imageCache.clear();
    await _store.write(_key, 0);
  }
}
