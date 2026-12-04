# Snarf

A small Flutter desktop (Linux) and Android app for downloading videos with
yt-dlp, built with Material 3 Expressive design.

## Setup

```bash
flutter pub get
./tool/setup_binaries.sh   # downloads yt-dlp, ffmpeg and aria2c; needs curl
flutter run -d linux
flutter run -d <android-device> --flavor full
```

`setup_binaries.sh` fetches the desktop engine into `bin/`: a standalone
`yt-dlp` (no host Python needed), a static `ffmpeg` for merging/postprocessing,
and a static `aria2c` for optional multi-connection downloads. Binaries and
their license texts are never committed; `.gitignore` excludes `bin/`. No
system-wide ffmpeg installation is required. Use `--force` to refresh pinned
versions.

**Android:** the APK bundles yt-dlp, ffmpeg and aria2c as native libraries via
the GPLv3 `youtubedl-android` Gradle dependencies (embedded CPython; no
executable is written into app data, which Android 10+ forbids). Site URLs,
format inspection and audio merging therefore work on Android too. The old
pure-Dart `DirectDownloadService` remains as a fallback if the native engine
cannot initialize.

## Features

- Paste a URL and inspect available formats (Best / 720p / 1080p / Audio).
- Live progress with speed and ETA; **pause/resume** (yt-dlp `.part` resume via
  `--continue`), cancel, and manual retry.
- **Queue** with configurable concurrency (1–3 downloads at a time),
  reorderable rows (drag or Move up/down menu), bulk pause/resume/clear, and an
  active count badge on the navigation destination.
- **Automatic retries** with configurable count and exponential backoff.
- **Desktop notifications** on completion or final failure (toggleable).
- **Format picker**: recommended presets or the full format list with codec,
  fps, bitrate and size, plus optional video+audio merging (bundled ffmpeg).
- **Bundled engine** on both platforms: yt-dlp + ffmpeg, with opt-in aria2c in
  Settings → Engine for multi-connection downloads. Fragmented DASH/HLS
  formats always stay on yt-dlp's native downloader.
- Local library of completed downloads with search, sort, a details sheet,
  open, share, rename, delete and undo.
- **Android foreground session** with a progress notification so downloads
  keep running while the app is in the background, plus a separate completion/
  failure alert when a download finishes.
- Settings: binary paths, output folder, theme, Material dynamic color, and a
  component update manager that lists the versions of yt-dlp, ffmpeg and
  aria2c (yt-dlp self-updates; the static tools are rechecked in place).
- Playlists: flat inspection, multi-select queueing, and a detailed format
  sheet (recommended presets or all formats, with optional audio merge).
- Adaptive panes: the supporting pane has a persisted, snapping drag handle
  (360/412dp presets, tap to collapse, arrow-key resizing) on wide windows.
- Navigation rail can be pinned collapsed/expanded from its menu icon; the
  format picker can optionally open as a 400dp side sheet at large widths.
- Adaptive layout: navigation rail + supporting pane on expanded windows,
  single pane with navigation bar below 840dp. Library uses list-detail with a
  width-aware lazy card grid, Settings uses two columns, and the download form
  is capped at 800dp so it stays readable on wide desktops. Layout choices come
  from `LayoutBuilder` constraints; `MediaQuery` is only used for window-level
  sheet selection.
- Engine boundary hardening: only `http(s)` URLs are accepted and every URL is
  passed to yt-dlp after `--`, so it cannot be interpreted as an option.
- Localization: English and Spanish UI via ARB files (`lib/l10n/`), a language
  selector in Settings (System / English / Español), ICU plurals and
  locale-aware size/speed/duration/date formatting. Non-widget code receives
  strings through `appLocalizationsProvider`.
- Share target / deep links: "Open in yt-dlp" from a browser and sharing a URL
  from any Android app pre-fills the download form, on both cold and warm
  starts. `go_router` has named routes, a custom 404 screen and routed
  playlist/library-detail sheets (`/library/:id` becomes an inline list-detail
  selection on wide windows); `/download/playlist?url=…` re-inspects and opens
  the picker on a cold start, and `/` redirects to the download branch. The
  quality picker is a bottom sheet by default (opt-in 400dp side sheet at large
  widths). `Ctrl/Cmd+1..3` switch the *visible* destinations and `Esc` clears
  focus; `Ctrl+N`/`Ctrl+L` navigate to their branch before focusing the field.

- **Search & result list:** the home field accepts links, keyword queries
  (`ytsearch`, YouTube Music, SoundCloud, Bilibili) and several entries at
  once (one per line, or a shared `.txt` list). Results stack across searches,
  show thumbnails/title/author/duration, and support multi-select with
  select-all/invert and a shared configuration for the batch.
- **Download card:** an M3 bottom sheet with Audio / Video / Command tabs,
  format + container, per-download processing/network overrides, command
  template selection, schedule and "save for later".
- **Processing and network options:** embed metadata, subtitle languages/
  formats (embed, save, automatic), thumbnails, chapters, SponsorBlock,
  audio/video containers and bitrates; Netscape cookies or cookies-from-
  browser, credentials, extractor arguments (including a YouTube player-client
  preset), proxy, custom headers, user-agent, rate/buffer/socket/fragment/
  sleep limits, geo-bypass and IPv4 forcing. All of these are built by one
  shared, tested argument builder used by both engines.
- **Duplicate prevention:** off, URL+type, full configuration or yt-dlp's
  download archive; configurable delay between downloads, an active-time
  window and an optional Wi-Fi-only guard on Android.
- **Logs:** raw yt-dlp output is stored for every failed download (or all
  downloads, opt-in) and can be browsed, wrapped, resized and copied.
- **Observe Sources:** periodically inspect a playlist/channel and queue new
  uploads, with new-upload-only, skip-backlog, rescan and pause controls.
  Sources and search history are included in backups (schema v2), which can
  also be copied to / restored from the clipboard for device-to-device transfer.
- **Saved downloads:** use "Save for later" in the download card, then
  queue items when convenient.
- **Update manager:** checks GitHub releases for yt-dlp (stable/nightly/
  master), ffmpeg and aria2c, installs yt-dlp through its own updater, and
  replaces static desktop helper binaries. Auto-update on startup is opt-in,
  and custom fork repositories can be added as update channels.
- Format lists can be sorted by size/container/codec/id and filtered to all,
  suggested, or smallest-per-resolution formats.
- **Terminal:** a raw yt-dlp command runner with template shortcuts; the URL is
  always appended after `--`. Playlist sheets support invert, select-between
  and reverse, and library/results/playlists show real thumbnails.
- **Media editing:** multiple download sections with optional forced
  keyframes, numeric ffmpeg crop, live-from-start recording and a configurable
  wait window for scheduled streams.
- Remaining preferences are wired up: clipboard URL check on resume, remembering
  the last download type, a configurable library quick action, and periodic
  cleanup of stale `.part` files.

## Architecture

```
lib/
  core/          theme tokens, theme, router, providers
  features/download/
    data/        desktop yt-dlp process service, Android native-channel service,
                 direct-HTTP fallback, binary resolver, JSON parsing, repository
    application/ Riverpod controller
    presentation/ screens, format/playlist pickers, download cards
  features/library/, features/settings/
  shared/        adaptive shell, connected button group, spring entrance
android/app/src/main/kotlin/com/ibro3/snarf/
  MainActivity.kt               platform channels (platform, link, engine)
  AndroidSnarfEngine.kt         bundled yt-dlp/ffmpeg/aria2c bridge
  DownloadForegroundService.kt  data-sync foreground service + progress
```

`SnarfService` is an interface implemented by `DesktopSnarfService` (`dart:io`
processes) and `AndroidSnarfService` (MethodChannel/EventChannel to the bundled
native engine). `DirectDownloadService` remains the Android fallback. The UI
and state layers are shared.

## Design decisions (M3 Expressive)

Values below are from the M3 references bundled with the m3-expressive skill;
anything not published by M3 is labelled as a design decision.

- **From M3:** corner radius scale uses 28dp for the URL container, 12dp for
  the nested field (`inner = outer − padding`, 28 − 16), 12dp for cards
  (`ContainerShape = CornerMedium`), 28dp top corners for bottom sheets, 16dp
  for side sheets, and `full` for buttons/progress. **My design decision:** 20dp
  vertical rhythm between the URL field and the action row.
- **From M3:** emphasized type is the exception, not the scale. Hand-built from
  exact tokens because Flutter's `Typography.material2021` has no emphasized
  variants: `display small` 36sp/44sp/0sp/Medium, `title medium` 16sp/24sp/
  0.15sp/Bold, `label large` 14sp/20sp/0.1sp/Bold.
- **From M3:** body surface is `surface`, navigation is `surface container` at
  every breakpoint; dividers use `outline variant`; small elements needing
  emphasis use the tertiary role.
- **From M3:** linear progress indicator track/active thickness is 4dp.
  **My design decision:** showing speed and ETA as `body small` text.
- **From M3:** spatial motion bounces, effects motion never overshoots.
  Flutter 3.50's `material_ui` exposes the real `Springs` tokens, so the hero
  entrance uses `Springs.expressiveDefaultSpatial` through a `SpringSimulation`.
  **My design decision:** a single one-shot 0.88→1 scale entrance; M3 publishes
  no per-component choreography timings.
- **My design decision:** the connected quality group is a local widget using
  M3's published 2dp gap and round→square selection shape, because Flutter's
  expressive button-group widget is not available yet. Its selection morph is
  driven by the real `Springs.expressiveDefaultSpatial` (shape) and
  `Springs.expressiveDefaultEffects` (color) tokens — no hand-authored duration.
- **From M3:** single-select format lists use radio buttons; multi-select
  playlist lists use checkboxes and a highlighted whole-row state. Modal bottom
  sheets use 28dp top corners, `surface container low`, a 640dp max width and a
  50%-height initial position with internal scrolling. **My design decision
  (not in M3):** the quality picker stays a bottom sheet by default on expanded
  windows; a 400dp side sheet is available as an opt-in at large widths, while
  the playlist picker still becomes a side sheet on expanded windows. **My design decision (not in M3):** library
  sorting sits next to the search field as an icon-only dropdown (Date / Name /
  Size, with semantic labels) plus a paired icon button that flips
  ascending/descending.
- **From M3:** navigation badges use the `error` role, a four-character maximum
  (`999+`), and are hidden once the destination is selected. Reordering offers
  a single-pointer alternative (Move up/down), which M3 requires for any drag.
- **From M3 (layout.md):** two-pane medium layouts are reserved for low-density
  content. **My design decision (not in M3):** Settings stays a single pane
  below the expanded breakpoint because its text fields and connected button
  groups are too dense for 50% columns at 600–839dp.
- **From M3 (layout.md):** a 24dp pane spacer may hold a drag handle that snaps
  to 360dp/412dp and persists the chosen width; a 48dp minimum target is
  required even when the visual icon is smaller. **My design decision:** tap to
  collapse/expand the supporting pane and an 8dp keyboard step for the handle.
- **From M3 (components/navigation.md):** the expanded navigation rail replaces
  the deprecated navigation drawer, and the flexible navigation bar replaces
  the baseline bar. **My design decision:** the rail auto-expands at ≥1600dp but
  can be pinned open/closed from a menu icon; the baseline `NavigationBar` is
  retained because `material_ui` 1.11.1 does not expose the flexible variant.
- **From M3:** the shape-morphing loading indicator is recommended for 200ms–5s
  waits. **My design decision:** the small `CircularProgressIndicator` inside
  the Inspect button remains because `material_ui` 1.11.1 does not ship the
  morphing indicator; both motion types still use the real `Springs` tokens.
- **From M3 (layout.md):** extra-large windows support a standard side sheet as
  a third pane (max 400dp). **My design decision:** the format picker side sheet
  is opt-in in Settings so the bottom-sheet-everywhere decision stays the
  default.
- **From M3 (layout.md):** RTL layouts mirror the navigation rail to the
  trailing edge and reverse linear progress (except Hebrew); media controls
  stay LTR. **My design decision:** only English and Spanish ship today, so
  this is documented for any future RTL locale.
- **My design decision (not in M3):** queue concurrency 1–3 (default 1), retry
  backoff of 2s then 4s, and OS notifications for completion/failure. M3
  publishes no values for download-manager behaviour.
- **My design decision (not in M3):** format presets map to yt-dlp selectors
  such as `bestvideo[height<=1080]+bestaudio/best`, and one preset is applied to
  a whole playlist batch instead of inspecting every entry.
- **My design decision (not in M3):** M3 has no loading-indicator token in
  Flutter's `material_ui`, so short inspections show a small
  `CircularProgressIndicator` in the button; M3 recommends its shape-morphing
  loading indicator for 200ms–5s waits. Springs are gated behind
  `MediaQuery.disableAnimations` because M3 publishes no reduce-motion rule.

### Brand & icon

- **From M3:** color is expressed as roles, not fixed hex values — one source
  color generates five key colors, tonal palettes, and accessible role pairs.
  Contrast levels are Standard (default), Medium (min 3:1) and High (7:1); text
  minimums are 3:1 large / 4.5:1 small. Region mapping is `surface` for the body
  and `surface container` for navigation at every breakpoint.
  **My design decision (not in M3):** Snarf's brand source color is the existing
  blue family, fed into Material Theme Builder as a single source color;
  secondary and tertiary are generated, not hand-picked. In-app UI uses color
  roles so dynamic color keeps working. The static app icon uses the generated
  light-theme role tones as literal colors because it is an image asset, not a
  themeable component.
- **From M3:** the corner-radius scale is 0 / 4 / 8 / 12 / 16 / 20 / 28 / 32 /
  48 / full; nested radii follow `inner = outer − padding`. Mixing round and
  square creates deliberate tension, and abstract shapes belong on decorative
  or image elements only, never text-heavy containers.
  **My design decision (not in M3):** the mark is a slanted "s" ribbon (echoing
  the old parallelogram "y") merged with a download arrow, inside a
  `CornerExtraLargeIncreased` (32dp) container. Rounded container against a
  sharp ribbon is intentional tension; valid because an app icon is a graphic.
  The ribbon is a custom logo mark, not one of M3's 35 shapes.
- **From M3:** Material Symbols use a 24dp grid with a 20dp × 20dp live area and
  2dp padding; optical sizes are 20 / 24 / 40 / 48dp; symbols are graphic, bold,
  geometric and face forward with consistent stroke weights and squared
  terminals (recommended stroke 2dp / regular 400, minimum weight 200 at 24dp).
  A 24dp symbol gets a 48dp target.
  **My design decision (not in M3):** M3 publishes no app-icon spec, so the 24dp
  keyline proportion is borrowed as the source grid and scaled to 256px
  (Linux) and Android mipmap densities. A filled treatment is used so the mark
  survives downscale to 24dp; verify legibility at 24dp and 48dp.
- **From M3:** motion uses spring tokens — `default spatial` damping 0.8 /
  stiffness 380 for shape and scale, `default effects` damping 1.0 / stiffness
  1600 for color and opacity (never overshoot). M3 publishes no stagger values
  or per-component choreography timings, and calls for one or two hero moments
  per product.
  **My design decision (not in M3):** the existing one-shot 0.88→1 scale
  entrance is Snarf's single hero moment; the logo itself is static.

## Releasing

Version comes from `pubspec.yaml` (currently 1.2.0+5). Android uses the
application ID `com.ibro3.snarf`.

```bash
./tool/check.sh                       # all format/analyze/test/codegen/build gates
./tool/package_linux.sh               # dist/snarf-<version>-linux-x64.tar.gz
flutter build apk --release --split-per-abi --flavor full \
  --target-platform android-arm64,android-x64
```

For F-Droid, use the `fdroid` flavor and disable runtime updates:

```bash
flutter build apk --release --flavor fdroid --dart-define=FDROID=true
```

See [`FDROID.md`](FDROID.md) for metadata, licensing, and reproducibility checks.

Release builds use the Android debug key for sideloading. For Play uploads,
copy `android/key.properties.example` to `android/key.properties`, fill in your
keystore details, and rebuild. Never commit `key.properties` or a `.jks` file.

Because the Android build links GPLv3 `youtubedl-android` libraries, the app is
distributed under **GPLv3** (`LICENSE`); release artifacts must include
`THIRD_PARTY_NOTICES.md`, which documents yt-dlp, ffmpeg, aria2c,
youtubedl-android, Flutter and the Dart packages. Desktop binaries are downloaded at setup time
and are not in the source repo; the Linux tarball is self-contained and ships
all three binaries plus their license texts.

## Known limitations
- Observe Sources use Dart timers and are re-armed on startup; checks do not
  run while the app is completely closed (no WorkManager/AlarmManager).
- Component updates for ffmpeg/aria2c are desktop-only: Android packages them
  as native libraries that cannot be replaced at runtime. yt-dlp can be
  updated through the native engine.
- Cookies are imported from clipboard/pasted Netscape-format text or a file
  path; there is no in-app browser login flow. Never share a backup that
  contains cookies.
- "Command" downloads append saved template arguments to a `best` selector;
  the separate Terminal screen runs raw arguments with an optional URL safely
  appended after `--`. Cut sections (multiple, with optional forced keyframes),
  numeric crop and live-stream waiting/recording are available in Settings →
  All options and the download card. The PO-token toggle remains an argument
  flag without a bundled server.
- Metered-network gating uses Android's ConnectivityManager and is a no-op on
  desktop.


- Android keeps the process alive with a foreground service while downloads
  are active and now posts a separate completion/failure alert through the
  platform notification channel. Aggressive OEM battery managers may still
  stop the service. Desktop has no service equivalent.
- Desktop notifications use the OS notification daemon (`notify-send`/libnotify
  on Linux) and fail silently if it is unavailable; Android posts its alerts
  through `NotificationManager` rather than `local_notifier`, which is
  desktop-only.
- Android downloads go to the app-specific external `Videos` folder and
  open/share via a FileProvider intent. Release APKs target `arm64-v8a` and
  `x86_64`; site extraction still depends on yt-dlp extractor availability and
  on the library's bundled Python runtime. Release APKs are substantially
  larger (~40–45 MB per split APK) because the Python runtime and native
  tools are bundled.
- The free `youtubedl-android` library uses Python's default HTTP stack and has
  no TLS-fingerprint impersonation, so some sites (notably YouTube) can fail
  with "No video formats found" on Android even though the same URL works on
  desktop. Settings → All options → Network exposes extractor arguments and a
  YouTube player-client preset (`web`, `android`, `mweb`, `tv_embedded`) that
  often works around this. Direct media URLs and less restrictive sites work
  normally.
- Site availability and format IDs depend on yt-dlp; use Settings → Manage
  updates. Static ffmpeg/aria2c binaries cannot self-update; the manager
  rechecks their versions and reports the bundled release.
- The playlist picker and library detail are routes above the shell, but their
  inner rename/delete confirmations remain local dialogs, so those
  specific dialogs cannot be deep-linked.
- Downloads are stored in `~/Videos` by default; files are deleted with their
  library entry (Undo restores the entry only).

## Quality gates

```bash
./tool/check.sh              # full gate (QUICK=1 skips release builds)
dart run tool/e2e_check.dart # real download with the bundled binaries
ARIA2C=1 dart run tool/e2e_check.dart  # same check via bundled aria2c
```
