import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Small JSON key/value store on the device.
class LocalStore {
  final SharedPreferences _prefs;
  const LocalStore(this._prefs);

  static Future<LocalStore> open() async => LocalStore(await SharedPreferences.getInstance());

  /// Returns null when the key is missing or its data is damaged.
  Object? read(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw);
    } on FormatException {
      return null;
    }
  }

  Future<void> write(String key, Object value) => _prefs.setString(key, jsonEncode(value));
  Future<void> remove(String key) => _prefs.remove(key);
}
