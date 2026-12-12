/// App-wide constants. Mock mode is the only mode until the backend exists.
class AppConfig {
  const AppConfig._();

  static const appName = 'Thirai Alai';
  static const appNameTamil = 'திரையலை';
  static const version = '1.0.0';
  static const useMock = true;
  static const splashDuration = Duration(milliseconds: 3500);

  /// How many of the latest movies rotate in the Home banner.
  static const bannerCount = 5;
}
