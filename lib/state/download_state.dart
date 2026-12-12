import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/download/download_item.dart';
import '../models/download/download_status.dart';
import '../models/movie/movie.dart';
import '../models/movie/movie_quality.dart';
import '../services/downloads/download_service.dart';
import '../services/network/network_service.dart';
import '../services/storage/local_store.dart';
import 'settings_state.dart';

/// Download list with live progress, kept separately for each user.
class DownloadState extends ChangeNotifier {
  final DownloadService _service;
  final LocalStore _store;
  final NetworkService _network;
  final SettingsState _settings;
  late final StreamSubscription<bool> _wifiWatch;

  DownloadState(this._service, this._store, this._network, this._settings) {
    _wifiWatch = _network.wifiChanges.listen((_) => _applyWifiRule());
    _settings.addListener(_applyWifiRule);
  }

  String? _username;
  final Map<String, DownloadItem> _items = {};
  final Map<String, StreamSubscription<double>> _running = {};

  /// Latest download first.
  List<DownloadItem> get items => _items.values.toList().reversed.toList();
  int get activeCount => _items.values.where((i) => i.isDownloading).length;

  /// Space taken by finished and unfinished files.
  double get usedMb => _items.values.fold(0, (mb, i) => mb + i.quality.sizeMb * i.progress);

  DownloadItem? find(String movieId, String qualityLabel, [String episode = '']) =>
      _items[DownloadItem.idFor(movieId, qualityLabel, episode)];

  void loadFor(String? username) {
    if (username == _username) return;
    for (final item in _items.values.toList()) {
      if (item.isDownloading) _pause(item);
    }
    _persist();
    _items.clear();
    _username = username;
    final saved = username == null ? null : _store.read(_key);
    if (saved is List) {
      for (final j in saved) {
        var item = DownloadItem.fromJson(Map<String, dynamic>.from(j as Map));
        // The app was closed mid-download: wait for the user to resume.
        if (item.isDownloading) item = item.copyWith(status: DownloadStatus.paused);
        _items[item.id] = item;
      }
    }
    notifyListeners();
  }

  /// False when "Wi-Fi only" is on and the device is not on Wi-Fi.
  Future<bool> start(Movie movie, MovieQuality quality, {String episode = ''}) async {
    if (!await _allowed()) return false;
    final item = DownloadItem(movie: movie, quality: quality, episode: episode);
    if (!_items.containsKey(item.id)) _run(item);
    return true;
  }

  void pause(String id) {
    final item = _items[id];
    if (item == null || !item.isDownloading) return;
    _pause(item);
    _changed();
  }

  /// False when "Wi-Fi only" is on and the device is not on Wi-Fi.
  Future<bool> resume(String id) async {
    if (!await _allowed()) return false;
    final item = _items[id];
    if (item != null && item.status == DownloadStatus.paused) {
      _run(item.copyWith(status: DownloadStatus.downloading));
    }
    return true;
  }

  /// Cancels a running download or removes a finished one.
  void remove(String id) {
    _running.remove(id)?.cancel();
    _items.remove(id);
    _changed();
  }

  void removeAll() {
    for (final s in _running.values) {
      s.cancel();
    }
    _running.clear();
    _items.clear();
    _changed();
  }

  Future<bool> _allowed() async => !_settings.wifiOnly || await _network.isOnWifi();

  /// Pauses everything when Wi-Fi is lost or "Wi-Fi only" is switched on.
  Future<void> _applyWifiRule() async {
    if (activeCount == 0 || await _allowed()) return;
    for (final item in _items.values.toList()) {
      if (item.isDownloading) _pause(item);
    }
    _changed();
  }

  void _run(DownloadItem item) {
    _items[item.id] = item;
    _running[item.id] = _service.download(item.quality, from: item.progress).listen((p) {
      final done = p >= 1;
      _items[item.id] = item.copyWith(progress: p, status: done ? DownloadStatus.completed : DownloadStatus.downloading);
      if (done) {
        _running.remove(item.id);
        _persist();
      }
      notifyListeners();
    });
    _changed();
  }

  void _pause(DownloadItem item) {
    _running.remove(item.id)?.cancel();
    _items[item.id] = item.copyWith(status: DownloadStatus.paused);
  }

  void _changed() {
    _persist();
    notifyListeners();
  }

  void _persist() {
    if (_username != null) _store.write(_key, [for (final i in _items.values) i.toJson()]);
  }

  String get _key => 'downloads_$_username';

  @override
  void dispose() {
    _wifiWatch.cancel();
    _settings.removeListener(_applyWifiRule);
    for (final s in _running.values) {
      s.cancel();
    }
    super.dispose();
  }
}
