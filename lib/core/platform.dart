import 'dart:io';

import 'package:flutter/services.dart';

/// Bridge to the small Android host helper in `MainActivity.kt`.
abstract final class AppPlatform {
  static const MethodChannel _channel = MethodChannel(
    'com.ibro3.snarf/platform',
  );

  static bool get isAndroid => Platform.isAndroid;

  /// True when the active Android network is metered (e.g. mobile data).
  /// Desktop always reports false.
  static Future<bool> isMeteredNetwork() async {
    if (!isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('isMetered') ?? false;
    } on Object {
      return false;
    }
  }

  /// Opens a downloaded file with an external player through a FileProvider.
  static Future<bool> openFile(String path) async {
    try {
      return await _channel.invokeMethod<bool>('openFile', {'path': path}) ??
          false;
    } on Object {
      return false;
    }
  }

  /// Starts the Android foreground session so the Dart download loop keeps
  /// running while the app is in the background. No-op on desktop.
  static Future<void> startBackgroundSession({required String title}) async {
    if (!isAndroid) return;
    try {
      await _channel.invokeMethod<void>('startBackgroundSession', {
        'title': title,
      });
    } on Object {
      // A platform that refuses foreground service must not break downloads.
    }
  }

  static Future<void> updateBackgroundSession({
    required String title,
    required String content,
    required int progress,
  }) async {
    if (!isAndroid) return;
    try {
      await _channel.invokeMethod<void>('updateBackgroundSession', {
        'title': title,
        'content': content,
        'progress': progress,
      });
    } on Object {
      // ignore transient channel failures
    }
  }

  static Future<void> stopBackgroundSession() async {
    if (!isAndroid) return;
    try {
      await _channel.invokeMethod<void>('stopBackgroundSession');
    } on Object {
      // ignore transient channel failures
    }
  }

  /// Shares a file through the system chooser. On Android this uses a
  /// FileProvider URI; on desktop it opens the containing folder.
  static Future<bool> shareFile(String path) async {
    if (isAndroid) {
      try {
        return await _channel.invokeMethod<bool>('shareFile', {'path': path}) ??
            false;
      } on Object {
        return false;
      }
    }
    final command = switch (Platform.operatingSystem) {
      'linux' => 'xdg-open',
      'macos' => 'open',
      'windows' => 'explorer',
      _ => null,
    };
    if (command == null) return false;
    try {
      final directory = File(path).parent.path;
      await Process.start(command, [
        directory,
      ], mode: ProcessStartMode.detached);
      return true;
    } on Object {
      return false;
    }
  }
}
