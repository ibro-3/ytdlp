import 'download_config.dart';
import 'yt_dlp_service.dart';

/// Pure argument builders so the command line can be tested without spawning
/// a process. `--` terminates option parsing: a URL can never be interpreted
/// as a yt-dlp flag.
///
/// Both engines use this builder: the desktop service runs the returned list
/// directly, and the Android service sends it over a method channel to the
/// bundled Python engine. Keeping one builder is what makes options behave
/// identically on both platforms.
abstract final class YtdlpArgs {
  /// Authentication/network flags shared by inspection and downloads.
  static List<String> inspectExtras(DownloadConfig config) {
    final network = config.network;
    return [
      if (network.cookiesPath.trim().isNotEmpty) ...[
        '--cookies',
        network.cookiesPath.trim(),
      ],
      if (network.cookiesFromBrowser.trim().isNotEmpty) ...[
        '--cookies-from-browser',
        network.cookiesFromBrowser.trim(),
      ],
      if (network.extractorArgs.trim().isNotEmpty)
        ...splitArgs(network.extractorArgs),
      if (network.proxy.trim().isNotEmpty) ...['--proxy', network.proxy.trim()],
      if (network.userAgent.trim().isNotEmpty) ...[
        '--add-headers',
        'User-Agent:${network.userAgent.trim()}',
      ],
      for (final line in network.headers.split(RegExp(r'\r?\n')))
        if (line.trim().isNotEmpty && line.contains(':')) ...[
          '--add-headers',
          line.trim(),
        ],
    ];
  }

  static List<String> inspect(
    String url, {
    String? extraArgs,
    DownloadConfig? config,
  }) => [
    '--no-playlist',
    '--dump-single-json',
    '--no-warnings',
    if (config != null) ...inspectExtras(config),
    if (extraArgs != null && extraArgs.trim().isNotEmpty)
      ...splitArgs(extraArgs),
    '--',
    url,
  ];

  /// Flat playlist inspection: one JSON object with an `entries` list. For a
  /// direct video URL yt-dlp still returns the usual single-video JSON, which
  /// the parser treats as zero entries.
  static List<String> inspectPlaylist(
    String url, {
    String? extraArgs,
    DownloadConfig? config,
  }) => [
    '--flat-playlist',
    '--dump-single-json',
    '--no-warnings',
    if (config != null) ...inspectExtras(config),
    if (extraArgs != null && extraArgs.trim().isNotEmpty)
      ...splitArgs(extraArgs),
    '--',
    url,
  ];

  /// Search queries use `--dump-json` because yt-dlp emits one JSON object per
  /// result, unlike the single object produced by `--dump-single-json`.
  static List<String> search(String searchUrl, {DownloadConfig? config}) => [
    '--no-warnings',
    '--dump-json',
    if (config != null) ...inspectExtras(config),
    '--',
    searchUrl,
  ];

  /// Splits a user-supplied argument string into tokens, honouring quotes so
  /// values such as `--match-filters "duration < 600"` survive intact.
  static List<String> splitArgs(String input) {
    final result = <String>[];
    final buffer = StringBuffer();
    String? quote;
    var escaping = false;
    var hasToken = false;
    for (final codeUnit in input.runes) {
      final char = String.fromCharCode(codeUnit);
      if (escaping) {
        buffer.write(char);
        escaping = false;
        hasToken = true;
        continue;
      }
      if (char == r'\' && quote != "'") {
        escaping = true;
        hasToken = true;
        continue;
      }
      if (quote != null) {
        if (char == quote) {
          quote = null;
        } else {
          buffer.write(char);
        }
        hasToken = true;
        continue;
      }
      if (char == '"' || char == "'") {
        quote = char;
        hasToken = true;
        continue;
      }
      if (char == ' ' || char == '\t' || char == '\n' || char == '\r') {
        if (hasToken) {
          result.add(buffer.toString());
          buffer.clear();
          hasToken = false;
        }
        continue;
      }
      buffer.write(char);
      hasToken = true;
    }
    if (hasToken) result.add(buffer.toString());
    return result;
  }

  static List<String> download(DownloadRequest request) {
    final config = request.config ?? DownloadConfig.fallback;
    final processing = config.processing;
    final network = config.network;
    final behavior = config.behavior;
    final args = <String>[
      '--no-playlist',
      '--newline',
      // Resume from the .part file when a paused download is restarted.
      '--continue',
      '--progress',
      '--progress-template',
      'PROGRESS|%(progress.status)s|%(progress.downloaded_bytes)s|'
          '%(progress.total_bytes)s|%(progress.speed)s|%(progress.eta)s',
      '--print',
      'after_move:filepath',
      if (behavior.abortOnError) '--abort-on-error',
      if (!behavior.overwrites) '--no-overwrites',
      if (request.updateYtDlp) '-U',
      '-f',
      config.effectiveFormat(request.formatId),
      '-o',
      request.fileNameTemplate,
    ];

    // ------------------------------------------------------------------
    // Processing
    // ------------------------------------------------------------------
    if (processing.embedMetadata) args.add('--embed-metadata');
    if (processing.writeDescription) args.add('--write-description');
    if (processing.writeInfoJson) args.add('--write-info-json');
    if (processing.splitChapters) args.add('--split-chapters');
    if (processing.mtime) args.add('--mtime');
    if (processing.embedSubs) args.add('--embed-subs');
    if (processing.writeSubs) args.add('--write-subs');
    if (processing.writeAutoSubs) args.add('--write-auto-subs');
    if (processing.subLangs.trim().isNotEmpty) {
      args.addAll(['--sub-langs', processing.subLangs.trim()]);
    }
    if (processing.subFormat.trim().isNotEmpty &&
        (processing.writeSubs || processing.writeAutoSubs)) {
      args.addAll(['--sub-format', processing.subFormat.trim()]);
    }
    if (processing.embedThumbnail) args.add('--embed-thumbnail');
    if (processing.writeThumbnail) args.add('--write-thumbnail');
    if (processing.thumbnailFormat.trim().isNotEmpty &&
        (processing.writeThumbnail || processing.embedThumbnail)) {
      args.addAll(['--convert-thumbnails', processing.thumbnailFormat.trim()]);
    }
    if (processing.addChapters) {
      args.addAll(['--sponsorblock-mark', 'all']);
    }
    for (final line in processing.downloadSections.split(RegExp(r'\r?\n'))) {
      final section = line.trim();
      if (section.isNotEmpty) {
        args.addAll(['--download-sections', section]);
      }
    }
    if (processing.forceKeyframesAtCuts &&
        processing.downloadSections.trim().isNotEmpty) {
      args.add('--force-keyframes-at-cuts');
    }
    // Crop is applied by an ffmpeg postprocessor. Only four non-negative
    // integers are accepted so user input can never become extra arguments.
    if (RegExp(r'^\d+:\d+:\d+:\d+$').hasMatch(processing.crop.trim())) {
      args.addAll([
        '--postprocessor-args',
        'ffmpeg:-vf crop=${processing.crop.trim()}',
      ]);
    }
    if (processing.liveFromStart) args.add('--live-from-start');
    if (processing.waitForVideo) {
      final min = processing.waitForVideoMinutes < 1
          ? 1
          : processing.waitForVideoMinutes;
      final max = processing.waitForVideoMaxMinutes < min
          ? min
          : processing.waitForVideoMaxMinutes;
      args.addAll(['--wait-for-video', '$min-$max']);
    }
    if (processing.sponsorBlock) {
      args.addAll([
        '--sponsorblock-remove',
        processing.sponsorBlockCategories.trim().isEmpty
            ? 'default'
            : processing.sponsorBlockCategories.trim(),
      ]);
      if (processing.sponsorBlockApi.trim().isNotEmpty) {
        args.addAll(['--sponsorblock-api', processing.sponsorBlockApi.trim()]);
      }
    }
    if (processing.audioFormat.trim().isNotEmpty) {
      args.addAll(['-x', '--audio-format', processing.audioFormat.trim()]);
    }
    if (processing.audioBitrate > 0) {
      args.addAll(['--audio-quality', '${processing.audioBitrate}k']);
    }
    if (processing.container.trim().isNotEmpty) {
      final flag = config.type == 'audio' ? '--audio-format' : '--remux-video';
      args.addAll([flag, processing.container.trim()]);
    } else if (processing.videoFormat.trim().isNotEmpty) {
      args.addAll([
        processing.remuxOnly ? '--remux-video' : '--recode-video',
        processing.videoFormat.trim(),
      ]);
    }

    // ------------------------------------------------------------------
    // Network / authentication
    // ------------------------------------------------------------------
    if (network.cookiesPath.trim().isNotEmpty) {
      args.addAll(['--cookies', network.cookiesPath.trim()]);
    }
    if (network.cookiesFromBrowser.trim().isNotEmpty) {
      args.addAll([
        '--cookies-from-browser',
        network.cookiesFromBrowser.trim(),
      ]);
    }
    if (network.username.trim().isNotEmpty) {
      args.addAll(['-u', network.username.trim()]);
    }
    if (network.password.trim().isNotEmpty) {
      args.addAll(['-p', network.password.trim()]);
    }
    if (network.videoPassword.trim().isNotEmpty) {
      args.addAll(['--video-password', network.videoPassword.trim()]);
    }
    if (network.extractorArgs.trim().isNotEmpty) {
      args.addAll(splitArgs(network.extractorArgs));
    }
    if (network.proxy.trim().isNotEmpty) {
      args.addAll(['--proxy', network.proxy.trim()]);
    }
    if (network.userAgent.trim().isNotEmpty) {
      args.addAll(['--add-headers', 'User-Agent:${network.userAgent.trim()}']);
    }
    for (final line in network.headers.split(RegExp(r'\r?\n'))) {
      final header = line.trim();
      if (header.isEmpty || header.startsWith('#')) continue;
      if (!header.contains(':')) continue;
      args.addAll(['--add-headers', header]);
    }
    if (network.limitRate.trim().isNotEmpty) {
      args.addAll(['--limit-rate', network.limitRate.trim()]);
    }
    if (network.bufferSize.trim().isNotEmpty) {
      args.addAll(['--buffer-size', network.bufferSize.trim()]);
    }
    if (network.socketTimeout > 0) {
      args.addAll(['--socket-timeout', '${network.socketTimeout}']);
    }
    if (network.concurrentFragments > 0) {
      args.addAll(['--concurrent-fragments', '${network.concurrentFragments}']);
    }
    if (network.sleepInterval > 0) {
      args.addAll(['--sleep-interval', '${network.sleepInterval}']);
    }
    if (network.maxSleepInterval >= network.sleepInterval &&
        network.maxSleepInterval > 0) {
      args.addAll(['--max-sleep-interval', '${network.maxSleepInterval}']);
    }
    if (network.maxDownloads > 0) {
      args.addAll(['--max-downloads', '${network.maxDownloads}']);
    }
    if (network.forceIpv4) args.add('--force-ipv4');
    if (network.geoBypass) args.add('--geo-bypass');
    if (network.matchFilters.trim().isNotEmpty) {
      args.addAll(['--match-filters', network.matchFilters.trim()]);
    }
    if (network.playlistItems.trim().isNotEmpty) {
      args.addAll(['--playlist-items', network.playlistItems.trim()]);
    }
    if (request.downloadArchive.trim().isNotEmpty) {
      args.addAll(['--download-archive', request.downloadArchive.trim()]);
    }

    if (request.ffmpegPath.isNotEmpty) {
      args.addAll(['--ffmpeg-location', request.ffmpegPath]);
    }
    if (request.useAria2c && request.aria2cPath.isNotEmpty) {
      args.addAll([
        '--downloader',
        request.aria2cPath.endsWith('.so') ? 'libaria2c.so' : 'aria2c',
        // yt-dlp refuses fragmented manifests through aria2c; keep those
        // formats on the native downloader explicitly.
        '--downloader',
        'dash,m3u8:native',
      ]);
      if (!request.aria2cPath.endsWith('.so')) {
        args.addAll([
          '--downloader-args',
          'aria2c:--console-log-level=error --show-console-readout=false '
              '--summary-interval=0',
        ]);
      }
    }

    // Command templates and hand-typed extra commands come last so they can
    // override generated options, as in ytdlnis.
    final extraArgs = request.config == null
        ? request.extraArgs
        : config.extraArgs.isNotEmpty
        ? config.extraArgs
        : request.extraArgs;
    if (extraArgs.trim().isNotEmpty) {
      args.addAll(splitArgs(extraArgs));
    }
    // PO token provider (Phase 5 flag).
    if (request.poTokenPort > 0) {
      args.addAll([
        '--extractor-args',
        'youtube:po_token=http://localhost:${request.poTokenPort}/po',
      ]);
    }
    // Always separate the user-supplied URL from options.
    args.addAll(['--', request.url]);
    return args;
  }
}
