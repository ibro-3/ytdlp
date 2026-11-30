import 'dart:io';

/// Finds an executable for one of the bundled engine tools.
///
/// Search order: an explicit path from Settings, a tool placed next to the
/// already-resolved yt-dlp executable, `bin/` in the current directory (used
/// during `flutter run` from the project root), then the system PATH.
Future<String?> resolveTool({
  required String name,
  required String configuredPath,
  String? siblingOf,
}) async {
  if (configuredPath.isNotEmpty &&
      await File(configuredPath).exists() &&
      isExecutableFile(configuredPath)) {
    return configuredPath;
  }
  if (siblingOf != null) {
    final sibling =
        '${binaryDirectory(siblingOf)}${Platform.pathSeparator}$name';
    if (await File(sibling).exists() && isExecutableFile(sibling)) {
      return sibling;
    }
  }
  final bundled = File(
    '${Directory.current.path}${Platform.pathSeparator}bin'
    '${Platform.pathSeparator}$name',
  );
  if (await bundled.exists() && isExecutableFile(bundled.path)) {
    return bundled.path;
  }
  final command = Platform.isWindows ? 'where' : 'which';
  try {
    final result = await Process.run(command, [name]);
    if (result.exitCode == 0) {
      final path = (result.stdout as String)
          .trim()
          .split(RegExp(r'\r?\n'))
          .first;
      if (path.isNotEmpty) return path;
    }
  } on Object {
    // `which`/`where` unavailable — fall through to null.
  }
  return null;
}

/// Directory containing [path], using the host platform's separator.
String binaryDirectory(String path) {
  final separator = Platform.isWindows ? r'\' : '/';
  final index = path.lastIndexOf(separator);
  return index < 0 ? '.' : path.substring(0, index);
}

bool isExecutableFile(String path) {
  if (Platform.isWindows) return true;
  return Process.runSync('test', ['-x', path]).exitCode == 0;
}
