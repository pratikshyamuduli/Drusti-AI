/// Whether SMS notification protection is included in this build.
///
/// Default: on in debug/profile builds (the notification listener is in the
/// manifest) and off in release builds (the release manifest removes it so
/// Google Play Protect does not block the APK).
///
/// Override when needed:
///   flutter run --dart-define=NOTIFICATION_PROTECTION=false
final bool kNotificationProtectionEnabled = const bool.fromEnvironment(
  'NOTIFICATION_PROTECTION',
  defaultValue: false,
);

const String kPlayProtectGuidanceUrl =
    'https://developers.google.com/android/play-protect/warning-dev-guidance';
