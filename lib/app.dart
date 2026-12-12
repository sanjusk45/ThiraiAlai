import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'auth/splash/splash_screen.dart';
import 'config/app_config.dart';
import 'services/auth/mock_auth_service.dart';
import 'services/downloads/mock_download_service.dart';
import 'services/movies/mock_movie_service.dart';
import 'services/network/device_network_service.dart';
import 'services/network/network_service.dart';
import 'services/storage/local_store.dart';
import 'services/storage/mock_storage_service.dart';
import 'services/tmdb/mock_tmdb_service.dart';
import 'services/tmdb/tmdb_service.dart';
import 'services/users/mock_account_store.dart';
import 'services/users/mock_user_service.dart';
import 'state/auth_state.dart';
import 'state/bookmark_state.dart';
import 'state/download_state.dart';
import 'state/movie_state.dart';
import 'state/notification_state.dart';
import 'state/settings_state.dart';
import 'state/storage_state.dart';
import 'state/user_state.dart';
import 'theme/app_theme.dart';

/// Wires the services (mock for now) to the app state.
/// To go live, swap the Mock* classes here for API versions.
class ThiraiAlaiApp extends StatefulWidget {
  final LocalStore store;
  final NetworkService network;
  const ThiraiAlaiApp({super.key, required this.store, this.network = const DeviceNetworkService()});

  @override
  State<ThiraiAlaiApp> createState() => _ThiraiAlaiAppState();
}

class _ThiraiAlaiAppState extends State<ThiraiAlaiApp> {
  late final _accounts = MockAccountStore(widget.store);
  late final _auth = AuthState(MockAuthService(widget.store, _accounts));
  late final _users = UserState(MockUserService(_accounts));
  late final _movies = MovieState(MockMovieService(widget.store));
  late final _bookmarks = BookmarkState(widget.store);
  late final _downloads = DownloadState(const MockDownloadService(), widget.store, widget.network, _settings);
  late final _settings = SettingsState(widget.store);
  late final _notifications = NotificationState(widget.store);
  late final _storage = StorageState(MockStorageService(widget.store));

  @override
  void initState() {
    super.initState();
    _auth.addListener(_onUserChanged);
    _movies.load();
    _users.load();
  }

  /// Bookmarks, downloads and seen notifications belong to the signed-in user.
  void _onUserChanged() {
    _bookmarks.loadFor(_auth.user?.username);
    _downloads.loadFor(_auth.user?.username);
    _notifications.loadFor(_auth.user?.username);
    _users.load(); // a sign-up may have added an account
  }

  @override
  void dispose() {
    _auth.dispose();
    _movies.dispose();
    _users.dispose();
    _bookmarks.dispose();
    _downloads.dispose();
    _settings.dispose();
    _notifications.dispose();
    _storage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<TmdbService>(create: (_) => const MockTmdbService()),
        ChangeNotifierProvider.value(value: _auth),
        ChangeNotifierProvider.value(value: _movies),
        ChangeNotifierProvider.value(value: _users),
        ChangeNotifierProvider.value(value: _bookmarks),
        ChangeNotifierProvider.value(value: _downloads),
        ChangeNotifierProvider.value(value: _settings),
        ChangeNotifierProvider.value(value: _notifications),
        ChangeNotifierProvider.value(value: _storage),
      ],
      child: MaterialApp(
        title: AppConfig.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const SplashScreen(),
      ),
    );
  }
}
