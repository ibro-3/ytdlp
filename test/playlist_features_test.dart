import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/core/url_validation.dart';
import 'package:snarf/features/download/data/video_info.dart';
import 'package:snarf/features/download/data/yt_dlp_args.dart';

void main() {
  test('parses a flat playlist with entries', () {
    final json = jsonEncode({
      'id': 'PL123',
      'title': 'My playlist',
      '_type': 'playlist',
      'entries': [
        {
          'id': 'aaa',
          'title': 'First video',
          'url': 'https://www.youtube.com/watch?v=aaa',
          'duration': 125,
          'thumbnail': 'https://img.test/aaa.jpg',
        },
        {'id': 'bbb', 'title': 'Second', 'url': 'https://example.test/bbb'},
      ],
    });

    final playlist = YtdlpJsonParser.parsePlaylist(json);
    expect(playlist.id, 'PL123');
    expect(playlist.title, 'My playlist');
    expect(playlist.entries, hasLength(2));
    expect(playlist.entries.first.title, 'First video');
    expect(playlist.entries.first.durationSeconds, 125);
    expect(playlist.entries.first.thumbnailUrl, 'https://img.test/aaa.jpg');
  });

  test('keeps no entries for a direct video JSON', () {
    final json = jsonEncode({'id': 'vid', 'title': 'Video', 'ext': 'mp4'});
    final playlist = YtdlpJsonParser.parsePlaylist(json);
    expect(playlist.entries, isEmpty);
  });

  test('captures extended format metadata', () {
    final json = jsonEncode({
      'id': 'vid',
      'title': 'Video',
      'formats': [
        {
          'format_id': '137',
          'ext': 'mp4',
          'vcodec': 'avc1',
          'acodec': 'none',
          'height': 1080,
          'width': 1920,
          'fps': 30,
          'tbr': 5000,
          'filesize_approx': 1024 * 1024 * 50,
          'format_note': '1080p',
        },
      ],
    });

    final info = YtdlpJsonParser.parse(json);
    final format = info.formats.single;
    expect(format.height, 1080);
    expect(format.width, 1920);
    expect(format.fps, 30);
    expect(format.vcodec, 'avc1');
    expect(format.bitrateKbps, 5000);
    expect(format.fileSizeBytes, 1024 * 1024 * 50);
    expect(format.isVideoOnly, isTrue);
    expect(format.isAudioOnly, isFalse);
  });

  test('playlist inspection args terminate options with --', () {
    final args = YtdlpArgs.inspectPlaylist('https://example.test/list');
    expect(args, contains('--flat-playlist'));
    expect(args, contains('--dump-single-json'));
    expect(args.last, 'https://example.test/list');
    expect(args[args.length - 2], '--');
  });

  test('playlist heuristic recognizes common playlist links', () {
    expect(
      UrlValidation.looksLikePlaylist(
        'https://www.youtube.com/playlist?list=PL123',
      ),
      isTrue,
    );
    expect(
      UrlValidation.looksLikePlaylist('https://www.youtube.com/watch?v=abc'),
      isFalse,
    );
  });
}
