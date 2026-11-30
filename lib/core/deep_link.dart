import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

/// Native side sends URLs that arrive via a browser VIEW intent or a share
/// sheet through this channel. Cold-start links are consumed in `main()`
/// before the router is built; warm-start links arrive as `newLink` calls.
const MethodChannel _channel = MethodChannel('com.ibro3.snarf/link');

abstract final class IncomingLink {
  static String? initialUrl;

  static Future<String?> consumeInitial() async {
    try {
      final value = await _channel.invokeMethod<String>('consumePendingLink');
      if (value != null && value.trim().isNotEmpty) {
        initialUrl = value.trim();
      }
    } on Object {
      // Unsupported platform or no native handler yet.
    }
    return initialUrl;
  }
}

/// Builds a route that pre-fills the download form with [url].
String downloadRouteFor(String url) =>
    Uri(path: '/download', queryParameters: {'url': url}).toString();

final incomingLinkProvider = StreamProvider<String>((ref) {
  final controller = StreamController<String>.broadcast();
  _channel.setMethodCallHandler((call) async {
    if (call.method == 'newLink') {
      final url = call.arguments;
      if (url is String && url.trim().isNotEmpty) controller.add(url.trim());
    }
  });
  ref.onDispose(() {
    _channel.setMethodCallHandler(null);
    controller.close();
  });
  return controller.stream;
});
