import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/features/download/data/video_info.dart';

void main() {
  test('parses metadata and usable formats, skipping storyboards', () {
    final raw = jsonEncode({
      'id': 'abc123',
      'title': 'A test video',
      'channel': 'Example Channel',
      'thumbnail': 'https://example.test/thumb.jpg',
      'duration': 125.5,
      'formats': [
        {
          'format_id': '137',
          'ext': 'mp4',
          'height': 1080,
          'vcodec': 'avc1',
          'acodec': 'none',
          'filesize_approx': 1234567,
        },
        {'format_id': '140', 'ext': 'm4a', 'vcodec': 'none', 'acodec': 'mp4a'},
        {
          'format_id': 'sb0',
          'ext': 'mhtml',
          'vcodec': 'none',
          'acodec': 'none',
        },
      ],
    });

    final info = YtdlpJsonParser.parse(raw);

    expect(info.id, 'abc123');
    expect(info.title, 'A test video');
    expect(info.channel, 'Example Channel');
    expect(info.durationSeconds, 125.5);
    expect(info.formats, hasLength(2));
    expect(info.formats.first.label, '1080p');
    expect(info.formats.first.tier, 'video');
    expect(info.formats.last.label, 'Audio');
    expect(info.formats.last.tier, 'audio');
  });

  test('keeps direct media files even when codecs are null', () {
    final info = YtdlpJsonParser.parse(
      jsonEncode({
        'id': 'flower',
        'title': 'flower',
        'formats': [
          {'format_id': 'mp4', 'ext': 'mp4', 'vcodec': null, 'acodec': null},
        ],
      }),
    );
    expect(info.formats, hasLength(1));
    expect(info.formats.first.tier, 'best');
    expect(info.formats.first.extension, 'mp4');
  });

  test('falls back to a best format when no formats are returned', () {
    final info = YtdlpJsonParser.parse(
      jsonEncode({'id': 'x', 'title': 'Fallback', 'ext': 'webm'}),
    );
    expect(info.formats, hasLength(1));
    expect(info.formats.first.id, 'best');
    expect(info.formats.first.extension, 'webm');
  });
}
