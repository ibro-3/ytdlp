import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'app_settings.dart';

/// Stores Netscape-format cookies files in the app support directory.
/// They are deliberately private: cookies grant access to user accounts and
/// are excluded from logs; users are warned before exporting them.
class CookieRepository {
  CookieRepository({this.directoryFactory});

  final Future<Directory> Function()? directoryFactory;

  Future<Directory> _cookiesDir() async {
    final root = directoryFactory != null
        ? await directoryFactory!()
        : await getApplicationSupportDirectory();
    final dir = Directory(p.join(root.path, 'cookies'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<CookieProfile> save({
    required String name,
    required String content,
    String userAgent = '',
  }) {
    final profile = CookieProfile(
      id: const Uuid().v4(),
      name: name,
      fileName: 'cookies-${DateTime.now().millisecondsSinceEpoch}.txt',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      userAgent: userAgent,
    );
    return saveWithProfile(profile, content);
  }

  Future<CookieProfile> saveWithProfile(
    CookieProfile profile,
    String content,
  ) async {
    final dir = await _cookiesDir();
    await File(p.join(dir.path, profile.fileName)).writeAsString(content);
    return profile;
  }

  Future<String> pathFor(CookieProfile profile) async {
    final dir = await _cookiesDir();
    return p.join(dir.path, profile.fileName);
  }

  Future<String?> read(CookieProfile profile) async {
    try {
      return await File(await pathFor(profile)).readAsString();
    } on Object {
      return null;
    }
  }

  Future<void> delete(CookieProfile profile) async {
    try {
      await File(await pathFor(profile)).delete();
    } on Object {
      // Already removed externally; still drop the profile from settings.
    }
  }

  /// Validates the bare minimum of the Netscape cookies.txt format so a
  /// random paste cannot be stored as a "cookie file".
  static bool looksLikeCookies(String text) => text
      .split(RegExp(r'\r?\n'))
      .any(
        (line) =>
            line.startsWith('# Netscape HTTP Cookie File') ||
            (line.startsWith(RegExp(r'^[.\w-]+\s')) &&
                line.contains(RegExp(r'\t(TRUE|FALSE)\t'))),
      );
}
