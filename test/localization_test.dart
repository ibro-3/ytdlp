import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart' as cupertino_ui;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snarf/core/l10n.dart';
import 'package:snarf/l10n/app_localizations.dart';

Set<String> _keys(String path) {
  final decoded =
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
  return decoded.keys.where((key) => !key.startsWith('@')).toSet();
}

void main() {
  test('English and Spanish ARB files declare the same messages', () {
    final english = _keys('lib/l10n/app_en.arb');
    final spanish = _keys('lib/l10n/app_es.arb');
    expect(spanish.difference(english), isEmpty, reason: 'extra Spanish keys');
    expect(
      english.difference(spanish),
      isEmpty,
      reason: 'missing Spanish keys',
    );
  });

  test('plural messages use the correct locale forms', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final es = lookupAppLocalizations(const Locale('es'));
    expect(en.downloadsQueued(1), '1 download queued');
    expect(en.downloadsQueued(3), '3 downloads queued');
    expect(es.downloadsQueued(1), '1 descarga en cola');
    expect(es.downloadsQueued(3), '3 descargas en cola');
    expect(en.addToQueue(2), 'Add 2 to queue');
    expect(es.videosCount(1), '1 vídeo');
  });

  testWidgets('l10nOf falls back to English outside MaterialApp', (
    tester,
  ) async {
    late AppLocalizations strings;
    await tester.pumpWidget(
      Builder(
        builder: (context) {
          strings = l10nOf(context);
          return const SizedBox.shrink();
        },
      ),
    );
    expect(strings.download, 'Download');
  });

  testWidgets('MaterialApp locale selects localized messages', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          cupertino_ui.GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: (context) => Text(l10nOf(context).library)),
      ),
    );
    expect(find.text('Biblioteca'), findsOneWidget);
  });
}
