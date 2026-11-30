# Third-party notices

This notice must accompany any release artifact. Desktop binaries are fetched
by `tool/setup_binaries.sh` and are not in the source repository; the Linux
tarball ships them under `bin/` together with the license texts under
`licenses/`. Android bundles the engine through Gradle dependencies inside the
APK.

## yt-dlp (desktop)

- Project: https://github.com/yt-dlp/yt-dlp
- License: Unlicense for project code; the standalone `yt-dlp_linux`
  PyInstaller executable also bundles dependencies under ISC, MIT and other
  licenses.
- Full bundled-license list: https://github.com/yt-dlp/yt-dlp/blob/master/THIRD_PARTY_LICENSES.txt
- The app invokes yt-dlp as a separate process; it does not modify or link it.

## ffmpeg (desktop, bundled)

- Project: https://ffmpeg.org/
- Static build: https://johnvansickle.com/ffmpeg/
- License: **GPLv3** for these static builds. The full license text is shipped
  as `licenses/ffmpeg/GPLv3.txt` (source archive: `ffmpeg-release-amd64-static.tar.xz`,
  available from the build site above).
- yt-dlp uses it for format merging and postprocessing.

## aria2 (desktop, bundled)

- Project: https://aria2.github.io/
- Static build: https://github.com/abcfy2/aria2-static-build/releases/tag/1.37.0
- License: **GPLv2 or later**; the full license text is shipped as
  `licenses/aria2/COPYING`. Source for the exact release is available at
  https://github.com/aria2/aria2/releases/tag/release-1.37.0
- Enabled only when the user opts in under Settings → Engine.

## youtubedl-android (Android, bundled)

- Project: https://github.com/JunkFood02/youtubedl-android
- License: **GPLv3** — https://github.com/JunkFood02/youtubedl-android/blob/master/LICENSE
- Bundles CPython, a lazy-extractor yt-dlp build, native ffmpeg and native
  aria2c in the APK. Its own `THIRD-PARTY-NOTICES.txt` documents the licenses of
  all embedded components and is included in the published artifacts.
- Because this library is linked into the app, the application source is
  distributed under GPLv3; see `LICENSE`.

## Flutter / Dart packages

- Flutter SDK and `material_ui`: BSD-style licenses, https://flutter.dev/
- `flutter_riverpod`, `freezed`, `go_router`, `dynamic_color`, `path_provider`,
  `local_notifier`, `uuid`, `collection`, `flutter_lints`: see each package's
  `LICENSE` file in `~/.pub-cache/hosted/pub.dev/` (or run
  `flutter pub deps` for the resolved versions).
- Android build plugin and Kotlin dependencies (`androidx.core:core-ktx`):
  Apache-2.0, see https://developer.android.com/

## App source

The app's own Dart/Kotlin/C++ source is GPLv3 licensed as required by the
Android engine; see `LICENSE`.
