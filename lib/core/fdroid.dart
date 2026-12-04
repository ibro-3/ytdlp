/// Whether this build is intended for F-Droid distribution.
///
/// Build F-Droid releases with `--dart-define=FDROID=true`. Runtime updates
/// are disabled so F-Droid remains the only source of app and component
/// updates. The Android `fdroid` flavor also sets `BuildConfig.FDROID` for
/// native callers.
const bool kFdroid = bool.fromEnvironment('FDROID', defaultValue: false);
