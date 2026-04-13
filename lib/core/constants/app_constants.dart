/// Application-wide string and configuration constants.
/// Accessed via the singleton [AppConstants.instance].
class AppConstants {
  AppConstants._();

  static final AppConstants instance = AppConstants._();

  // ── App ────────────────────────────────────────────────────────────────────
  static const String appName = 'GitHub Copilot Demo';

  // ── Network ────────────────────────────────────────────────────────────────
  static const String baseUrl = 'https://dog.ceo';

  // ── UI Labels ──────────────────────────────────────────────────────────────
  static const String randomDogButtonLabel = 'Random Dog';
  static const String errorPrefix = 'Error';
  static const String imageLoadError = 'Image load error';
  static const String statusLabel = 'Status';
}
