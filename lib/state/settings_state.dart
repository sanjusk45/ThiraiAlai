import 'package:flutter/foundation.dart';

import '../models/settings/storage_location.dart';
import '../services/storage/local_store.dart';

class SettingsState extends ChangeNotifier {
  static const _key = 'settings';

  /// The qualities that can be the default. "Ask every time" is null.
  static const defaultQualities = ['480p', '720p', '1080p'];

  final LocalStore _store;

  SettingsState(this._store) {
    final saved = _store.read(_key);
    if (saved is! Map) return;
    _wifiOnly = saved['wifiOnly'] == true;
    _newMovieAlert = saved['newMovieAlert'] != false;
    if (defaultQualities.contains(saved['defaultQuality'])) _defaultQuality = saved['defaultQuality'] as String;
    _location = StorageLocation.values.asNameMap()[saved['location']] ?? StorageLocation.internal;
  }

  bool _wifiOnly = false;
  bool _newMovieAlert = true;
  String? _defaultQuality;
  StorageLocation _location = StorageLocation.internal;

  bool get wifiOnly => _wifiOnly;
  bool get newMovieAlert => _newMovieAlert;
  String? get defaultQuality => _defaultQuality;
  StorageLocation get location => _location;

  void setWifiOnly(bool value) => _change(() => _wifiOnly = value);
  void setNewMovieAlert(bool value) => _change(() => _newMovieAlert = value);
  void setDefaultQuality(String? value) => _change(() => _defaultQuality = value);
  void setLocation(StorageLocation value) => _change(() => _location = value);

  void _change(VoidCallback apply) {
    apply();
    _store.write(_key, {
      'wifiOnly': _wifiOnly,
      'newMovieAlert': _newMovieAlert,
      'defaultQuality': _defaultQuality,
      'location': _location.name,
    });
    notifyListeners();
  }
}
