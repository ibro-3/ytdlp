import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/core/url_validation.dart';
import 'package:snarf/features/download/data/download_config.dart';
import 'package:snarf/features/download/data/download_log_service.dart';
import 'package:snarf/features/download/data/observe_source.dart';
import 'package:snarf/features/download/data/observe_source_repository.dart';
import 'package:snarf/features/download/data/yt_dlp_args.dart';
import 'package:snarf/features/download/data/yt_dlp_service.dart';
import 'package:snarf/features/settings/data/app_settings.dart';
import 'package:snarf/features/settings/data/cookie_repository.dart';
import 'package:snarf/features/settings/data/update_service.dart';

void main() {
  group('shared option builder', () {
    DownloadRequest request(DownloadConfig config) => DownloadRequest(
      taskId: 'task',
      url: 'https://example.test/v',
      formatId: 'best',
      outputDirectory: '/tmp',
      binaryPath: '/bin/yt-dlp',
      config: config,
    );

    test('processing options are translated to real yt-dlp flags', () {
      const config = DownloadConfig(
        processing: ProcessingSettings(
          embedMetadata: true,
          embedSubs: true,
          writeSubs: true,
          subLangs: 'en,es',
          subFormat: 'srt',
          embedThumbnail: true,
          addChapters: true,
          sponsorBlock: true,
          sponsorBlockCategories: 'sponsor,intro',
          audioFormat: 'mp3',
          audioBitrate: 192,
        ),
        network: NetworkSettings(),
      );
      final args = YtdlpArgs.download(request(config));
      expect(
        args,
        containsAll([
          '--embed-metadata',
          '--embed-subs',
          '--write-subs',
          '--embed-thumbnail',
          '--sponsorblock-remove',
          '--sponsorblock-mark',
          '-x',
          '--audio-format',
          'mp3',
          '--audio-quality',
          '192k',
        ]),
      );
      expect(args[args.indexOf('--sub-langs') + 1], 'en,es');
      expect(args[args.indexOf('--sponsorblock-remove') + 1], 'sponsor,intro');
      expect(args.indexOf('--'), args.length - 2);
      expect(args.last, 'https://example.test/v');
    });

    test('network options reach both inspection and download', () {
      const config = DownloadConfig(
        processing: ProcessingSettings(),
        network: NetworkSettings(
          useCookies: true,
          cookiesPath: '/tmp/cookies.txt',
          proxy: 'socks5://127.0.0.1:9050',
          userAgent: 'TestAgent',
          headers: 'Referer: https://example.test',
          limitRate: '1M',
          socketTimeout: 20,
          forceIpv4: true,
          geoBypass: true,
        ),
      );
      final args = YtdlpArgs.download(request(config));
      expect(
        args,
        containsAll([
          '--cookies',
          '/tmp/cookies.txt',
          '--proxy',
          'socks5://127.0.0.1:9050',
          '--add-headers',
          'User-Agent:TestAgent',
          '--add-headers',
          'Referer: https://example.test',
          '--limit-rate',
          '1M',
          '--socket-timeout',
          '20',
          '--force-ipv4',
          '--geo-bypass',
        ]),
      );
      expect(
        YtdlpArgs.inspect('https://example.test/v', config: config),
        contains('/tmp/cookies.txt'),
      );
    });

    test('quoted extra args stay a single token and can override flags', () {
      const config = DownloadConfig(
        processing: ProcessingSettings(),
        network: NetworkSettings(),
        extraArgs: '--match-filters "duration < 600" --socket-timeout 5',
      );
      final args = YtdlpArgs.download(request(config));
      expect(args, contains('--match-filters'));
      expect(args, contains('duration < 600'));
      expect(args.indexOf('--socket-timeout'), args.length - 4);
      expect(args.indexOf('--'), args.length - 2);
    });

    test('sections, crop and live-stream options are forwarded safely', () {
      const config = DownloadConfig(
        processing: ProcessingSettings(
          downloadSections: '*00:00:10-00:00:30\n*01:00-inf',
          forceKeyframesAtCuts: true,
          crop: '1280:720:0:60',
          liveFromStart: true,
          waitForVideo: true,
          waitForVideoMinutes: 5,
          waitForVideoMaxMinutes: 8,
        ),
        network: NetworkSettings(),
      );
      final args = YtdlpArgs.download(request(config));
      expect(
        args,
        containsAll([
          '--download-sections',
          '*00:00:10-00:00:30',
          '--download-sections',
          '*01:00-inf',
          '--force-keyframes-at-cuts',
          '--postprocessor-args',
          'ffmpeg:-vf crop=1280:720:0:60',
          '--live-from-start',
          '--wait-for-video',
          '5-8',
        ]),
      );
      // Malformed crop input must never become an ffmpeg argument.
      const unsafe = DownloadConfig(
        processing: ProcessingSettings(crop: '1:2; rm -rf /'),
        network: NetworkSettings(),
      );
      expect(
        YtdlpArgs.download(request(unsafe)),
        isNot(contains(contains('crop=1:2;'))),
      );
    });

    test('extractor args, credentials and chapter splitting are forwarded', () {
      const config = DownloadConfig(
        processing: ProcessingSettings(
          writeInfoJson: true,
          splitChapters: true,
        ),
        network: NetworkSettings(
          cookiesFromBrowser: 'firefox',
          username: 'user',
          password: 'secret',
          videoPassword: 'clip',
          extractorArgs: 'youtube:player_client=web',
        ),
        behavior: BehaviorSettings(abortOnError: true, overwrites: true),
      );
      final args = YtdlpArgs.download(request(config));
      expect(
        args,
        containsAll([
          '--write-info-json',
          '--split-chapters',
          '--abort-on-error',
          '--cookies-from-browser',
          'firefox',
          '-u',
          'user',
          '-p',
          'secret',
          '--video-password',
          'clip',
          'youtube:player_client=web',
        ]),
      );
      expect(args, isNot(contains('--no-overwrites')));
      expect(
        YtdlpArgs.inspect('https://example.test/v', config: config),
        contains('youtube:player_client=web'),
      );
    });

    test('download archive is passed when configured', () {
      const call = DownloadRequest(
        taskId: 'task',
        url: 'https://example.test/v',
        formatId: 'best',
        outputDirectory: '/tmp',
        binaryPath: '/bin/yt-dlp',
        downloadArchive: '/tmp/archive.txt',
      );
      expect(
        YtdlpArgs.download(call),
        containsAll(['--download-archive', '/tmp/archive.txt']),
      );
    });
  });

  group('search input', () {
    test('batch splits lines and builds prefixed search URLs', () {
      expect(UrlValidation.splitBatch('a\r\n  b  \n\nc'), ['a', 'b', 'c']);
      expect(
        UrlValidation.searchUrl('lofi hip hop', count: 5),
        'ytsearch5:lofi hip hop',
      );
      expect(
        UrlValidation.searchUrl('lofi', engine: 'soundcloud', count: 3),
        'scsearch3:lofi',
      );
      expect(
        YtdlpArgs.search('ytsearch5:lofi'),
        containsAll(['--dump-json', '--', 'ytsearch5:lofi']),
      );
    });
  });

  group('config snapshot', () {
    test('global settings are copied into a new download', () {
      const settings = AppSettings(
        filenameTemplate: '%(title)s [%(id)s].%(ext)s',
        incognitoMode: true,
        behavior: BehaviorSettings(preferredDownloadType: 'audio'),
        processing: ProcessingSettings(embedMetadata: true),
        network: NetworkSettings(proxy: 'http://proxy'),
      );
      final config = DownloadConfig.fromSettings(settings);
      expect(config.type, 'audio');
      expect(config.incognito, isTrue);
      expect(config.filenameTemplate, '%(title)s [%(id)s].%(ext)s');
      expect(config.processing.embedMetadata, isTrue);
      expect(config.network.proxy, 'http://proxy');
    });
  });

  group('persistence', () {
    late Directory dir;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('ytdlp-parity-');
    });

    tearDown(() {
      dir.deleteSync(recursive: true);
    });

    test('cookies are stored, read and deleted', () async {
      final repo = CookieRepository(directoryFactory: () async => dir);
      final profile = await repo.save(
        name: 'YouTube',
        content: '# Netscape HTTP Cookie File\n.youtube.com\tTRUE\t/\tFALSE\t0\tname\tvalue\n',
      );
      expect(await repo.read(profile), contains('youtube.com'));
      expect(
        CookieRepository.looksLikeCookies('# Netscape HTTP Cookie File'),
        isTrue,
      );
      await repo.delete(profile);
      expect(await repo.read(profile), isNull);
    });

    test('logs are written and listed', () async {
      final repo = DownloadLogService(directoryFactory: () async => dir);
      await repo.write('task-1', 'ERROR: boom');
      final files = await repo.list();
      expect(files, hasLength(1));
      expect(await files.first.readAsString(), contains('boom'));
    });

    test('observed sources survive a JSON round trip', () async {
      final repo = ObserveSourceRepository(directoryFactory: () async => dir);
      final source = ObserveSource(
        id: 'source-1',
        url: 'https://example.test/playlist',
        name: 'Test',
        interval: 12,
        processedIds: const ['a', 'b'],
        config: DownloadConfig(
          formatId: 'bestaudio/best',
          processing: const ProcessingSettings(),
          network: const NetworkSettings(),
        ),
        createdAt: 1,
      );
      await repo.save([source]);
      final loaded = await repo.load();
      expect(loaded, hasLength(1));
      expect(loaded.first.processedIds, ['a', 'b']);
      expect(loaded.first.config.formatId, 'bestaudio/best');
      expect(loaded.first.period, const Duration(hours: 12));
    });
  });

  group('update manager helpers', () {
    test('channels map to the correct yt-dlp release repos', () {
      final service = UpdateService();
      expect(service.repoFor('yt-dlp', 'stable'), 'yt-dlp/yt-dlp');
      expect(
        service.repoFor('yt-dlp', 'nightly'),
        'yt-dlp/yt-dlp-nightly-builds',
      );
      expect(
        service.repoFor('yt-dlp', 'master'),
        'yt-dlp/yt-dlp-master-builds',
      );
      expect(
        service.repoFor('yt-dlp', 'myfork', [
          UpdateChannel(name: 'myfork', repo: 'me/yt-dlp-fork'),
        ]),
        'me/yt-dlp-fork',
      );
    });

    test('version comparison ignores prefixes and suffixes', () {
      expect(UpdateService.compare('2026.11.23', '2026.9.1'), greaterThan(0));
      expect(UpdateService.compare('1.2.0+5', '1.2.1'), lessThan(0));
      expect(UpdateService.compare('v2.1', '2.1.0'), 0);
    });
  });
}
