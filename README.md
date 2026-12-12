# Thirai Alai (திரையலை)

Private movie download app for Android, iOS and web, made with Flutter.
It runs on **mock data** for now: nothing is uploaded or downloaded for real.

## Run

```
flutter pub get
flutter run
```

The login screen has one-tap demo buttons for User and Admin.
The demo accounts are in `lib/data/accounts/mock_accounts.dart`.

## Folders

| Folder | What is inside |
|---|---|
| `lib/auth` | Splash (3.5 s), login, sign up (users only) |
| `lib/navigation` | Five bottom tabs |
| `lib/user` | Home, Search, Downloads, My List, Settings, Movie Details, Notifications, Profile |
| `lib/admin` | Dashboard, side menu, Add Movie, Add Web Series, Manage Movies, Users |
| `lib/models` | Data classes |
| `lib/data` | Mock movies, mock TMDB results, demo accounts |
| `lib/services` | One interface and one `Mock...` class for each service |
| `lib/state` | App state (provider) |
| `lib/widgets` | Shared widgets |
| `lib/utils` | Date text |

## Going live

Write real versions of these and swap them in `lib/app.dart`:
`AuthService`, `UserService`, `MovieService`, `TmdbService`, `DownloadService`, `StorageService`.

Only publish movies you have the right to share.
