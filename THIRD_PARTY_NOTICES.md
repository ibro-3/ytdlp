# Third-party notices

This notice must accompany any release artifact. Android also packages `LICENSE`
and this file under `assets/`, preserves Flutter's generated
`assets/flutter_assets/NOTICES.Z`, and retains all upstream notices. Desktop
binaries are fetched by `tool/setup_binaries.sh` and are not in the source
repository; the Linux tarball ships them under `bin/` together with license
texts under `licenses/`. Android bundles its FOSS engine through Gradle
dependencies inside the APK. No non-free or proprietary component is required.

## yt-dlp

- Project: https://github.com/yt-dlp/yt-dlp
- License: Unlicense for project code. Standalone yt-dlp executables can bundle
  additional dependencies under ISC, MIT, Apache, BSD, GPL, and other licenses.
- Full bundled-license list: https://github.com/yt-dlp/yt-dlp/blob/master/THIRD_PARTY_LICENSES.txt
- Desktop app invokes yt-dlp as a separate process; it does not modify it.
- Android `youtubedl-android` includes a lazy-extractor yt-dlp build and its
  own source/notice materials; retain those in source and release artifacts.

## ffmpeg

- Project: https://ffmpeg.org/
- Desktop static build: https://johnvansickle.com/ffmpeg/
- Desktop license: **GPLv3** for these static builds. Full license text ships as
  `licenses/ffmpeg/GPLv3.txt`; source archive `ffmpeg-release-amd64-static.tar.xz`
  is available from the build site above.
- Android native ffmpeg is supplied by `youtubedl-android` under GPLv3; retain
  its notices and corresponding source.
- yt-dlp uses ffmpeg for format merging and postprocessing.

## aria2 / aria2c

- Project: https://aria2.github.io/
- Source: https://github.com/aria2/aria2
- License: **GPLv2 or later**; full license text ships as `licenses/aria2/COPYING`
  on desktop and is retained in upstream Android notices.
- Desktop static build: https://github.com/abcfy2/aria2-static-build/releases/tag/1.37.0
  (aria2 release `release-1.37.0`).
- Android native aria2c is supplied by `youtubedl-android` `aria2c` artifact.
- Desktop enabled only when user opts in under Settings → Engine. Android optional
  when user enables aria2c.

## youtubedl-android (Android, bundled)

- Project: https://github.com/JunkFood02/youtubedl-android
- Version: `0.16.0` (`library`, `ffmpeg`, `aria2c`)
- Distribution: `io.github.junkfood02.youtubedl-android` on Maven Central
- License: **GPLv3** — https://github.com/JunkFood02/youtubedl-android/blob/master/LICENSE
- Bundles embedded CPython, yt-dlp, native ffmpeg, native aria2c, and Python
  native components. CPython uses its own PSF license; every embedded component
  retains its upstream license. Keep upstream `THIRD-PARTY-NOTICES.txt` or
  equivalent notices when present and verify the final APK with `unzip` and
  F-Droid `scanner`.
- Corresponding source for pinned `youtubedl-android` and embedded native
  components is available from the project and pinned upstream source; see
  `BUILD_PYTHON.md`, build scripts, and releases in that project.
- Because this library is linked into the app, app source is GPLv3-only; see `LICENSE`.

## Flutter / Dart packages

- Flutter SDK, Dart SDK, `flutter_localizations`, `flutter_web_plugins`, and
  `material_ui`: FLOSS/BSD-style licenses; see https://flutter.dev/ and generated notices.
- `cupertino_ui`, `cupertino_icons`, `material_color_utilities`, `collection`,
  `meta`, `vector_math`, `characters`, `listen`, `sky_engine`: FLOSS licenses.
- `flutter_riverpod`, `riverpod`, `state_notifier`, `go_router`, `dynamic_color`,
  `path_provider`, `path_provider_android`, `path_provider_platform_interface`,
  `local_notifier`, `uuid`, `freezed_annotation`, `json_annotation`, `http`,
  `http_parser`, `async`, `meta`, `path`, `intl`, `clock`, `web`, `crypto`,
  `fixnum`, `jni`, `jni_flutter`, `jni_util`, `plugin_platform_interface`,
  `xdg_directories`, `ffi`, `file`, `dart-lang` packages, and `flutter_lints`:
  see resolved `pubspec.lock`, each package `LICENSE`, `flutter pub deps`, and
  generated `NOTICES.Z`. `local_notifier` is desktop-only. Build-time-only
  `build_runner`, `freezed`, `json_serializable`, `source_gen`, `analyzer`,
  `test_api`, and other dev tools are not shipped in the app.
- Android build plugins (`com.android.application`, Flutter Gradle plugin,
  Kotlin), `androidx.core:core-ktx`, `androidx` generated receivers, and
  supported Android/Flutter SDK components retain Apache/BSD/FLOSS licenses.
  No Google Play Services, Firebase, ad, analytics, or proprietary tracking SDK
  is included.

## App source

Snarf's own Dart, Kotlin, Android resource, and other source/assets are
**GPLv3-only** (`GPL-3.0-only`) unless separately marked; see `LICENSE`. The
GPLv3 requirement is retained because `youtubedl-android`, ffmpeg, aria2, and
other bundled FOSS components are linked or bundled. No app copyright ownership
claim is made beyond notices in `LICENSE`.
