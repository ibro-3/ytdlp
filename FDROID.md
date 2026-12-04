# F-Droid release

Snarf uses application ID `com.ibro3.snarf`, is GPLv3-only, and has no proprietary ad, tracking, analytics, Google Play Services, or Firebase dependency. F-Droid is the update source in the `fdroid` flavor.

## Build

Build from a clean checkout at an exact release tag. Do **not** run `tool/setup_binaries.sh`; Android obtains its FOSS engine through Gradle, and no desktop `bin/`, `jniLibs`, keystore, or `android/local.properties` is needed.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter build apk --release --flavor fdroid --dart-define=FDROID=true
```

A universal APK is simplest for testing, though it is much larger because every ABI is bundled; split APKs are recommended for production. If split APKs are used, record and test every real `versionCode`, not only `versionCode` from `pubspec.yaml`; Flutter adds an ABI offset. `fdroid` uses versionName `1.2.0` and versionCode `5` for a universal APK at version `1.2.0+5`, unless a release changes those values.

## Runtime updates disabled

The `fdroid` flavor and `FDROID=true` define disable:

- yt-dlp `autoUpdate`
- `updateWhileDownloading`
- startup updates
- manual runtime component updates
- GitHub release checks and custom update channels
- native `yt-dlp -U` / `updateYoutubeDL`
- app self-update

Update the app and bundled FOSS components through F-Droid and pinned source dependencies. No `REQUEST_INSTALL_PACKAGES` permission is used.

## Metadata

Fastlane source metadata is in `fastlane/metadata/android/`. It includes title, summary, full description, versionCode changelog, icon, English fallback, Spanish translations, and a real rendered Android screenshot at `fastlane/metadata/android/en-US/images/phoneScreenshots/1.png`.

For official main-repository inclusion, submit a separate `metadata/com.ibro3.snarf.yml` in `fdroiddata`. Use the exact public source repository and release tag, `License: GPL-3.0-only`, `subdir: .`, Java 17, matching Flutter revision, `flutter pub get`, codegen, `flutter build apk --release --flavor fdroid`, and `--dart-define=FDROID=true`. Do not invent source URLs or hide unexplained files with `scanignore`.

## Licensing

Keep `LICENSE`, `THIRD_PARTY_NOTICES.md`, generated `assets/flutter_assets/NOTICES.Z`, all upstream license texts, and corresponding source references in release artifacts. Android packages `LICENSE` and `THIRD_PARTY_NOTICES.md` under `assets/`. The app source is GPLv3-only; bundled components retain their own FLOSS licenses. No signing secrets are committed.

## Verify

```bash
git diff --check
flutter analyze
flutter test
./tool/check.sh                 # full Flutter gate; Android uses --flavor full
# run a second clean build and compare with diffoscope
```

In a clean `fdroiddata` checkout run `fdroid lint`, `fdroid scanner`, `fdroid checkupdates`, and `fdroid build` for `com.ibro3.snarf`. Confirm no proprietary code, unexplained prebuilt binary, missing notice, secret, runtime download, or untracked build input. Build twice and compare before signing; F-Droid can sign separately.
