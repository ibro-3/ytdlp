import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/core/url_validation.dart';

void main() {
  test('accepts http and https URLs', () {
    expect(UrlValidation.validate('https://example.test/watch?v=abc'), isNull);
    expect(UrlValidation.validate('  http://example.test/video  '), isNull);
  });

  test('rejects malformed and dangerous input', () {
    expect(UrlValidation.validate(''), isNotNull);
    expect(UrlValidation.validate('ftp://example.test/video'), isNotNull);
    expect(UrlValidation.validate('not a url'), isNotNull);
    expect(UrlValidation.validate('--list-formats'), isNotNull);
    expect(UrlValidation.validate('https://example.test/a\nb'), isNotNull);
    expect(UrlValidation.validate('https://'), isNotNull);
  });
}
