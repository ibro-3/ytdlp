import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_tokens.dart';

/// Browse raw yt-dlp logs. Logs are written for every failed download and,
/// optionally, for successful ones in Settings → All options.
class LogsScreen extends ConsumerWidget {
  const LogsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = l10nOf(context);
    final scheme = Theme.of(context).colorScheme;
    final service = ref.read(downloadLogServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.logsTitle),
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: l10n.clearResults,
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () async {
              for (final file in await service.list()) {
                await service.delete(file);
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l10n.logsCleared)));
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<File>>(
        future: service.list(),
        builder: (context, snapshot) {
          final files = snapshot.data ?? const <File>[];
          if (files.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.wideMargin),
                child: Text(
                  l10n.noLogs,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppTokens.compactMargin),
            itemCount: files.length,
            separatorBuilder: (_, _) => const SizedBox(height: 4),
            itemBuilder: (context, index) {
              final file = files[index];
              return ListTile(
                leading: Icon(Icons.article_outlined, color: scheme.primary),
                title: Text(
                  file.uri.pathSegments.last,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  file.lastModifiedSync().toLocal().toString(),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                onTap: () => _showLog(context, file, l10n.logWrap),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await service.delete(file);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showLog(
    BuildContext context,
    File file,
    String wrapLabel,
  ) async {
    final content = await file.readAsString();
    if (!context.mounted) return;
    var wrap = false;
    var fontSize = 12.0;
    showDialog<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(file.uri.pathSegments.last),
          content: SizedBox(
            width: double.maxFinite,
            height: MediaQuery.sizeOf(context).height * 0.6,
            child: Column(
              children: [
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () => setState(() => wrap = !wrap),
                      icon: const Icon(Icons.wrap_text),
                      label: Text(wrapLabel),
                    ),
                    IconButton(
                      icon: const Icon(Icons.text_increase),
                      onPressed: () => setState(() => fontSize += 1),
                    ),
                    IconButton(
                      icon: const Icon(Icons.text_decrease),
                      onPressed: () => setState(() => fontSize -= 1),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.copy_all_outlined),
                      onPressed: () =>
                          Clipboard.setData(ClipboardData(text: content)),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: SelectableText(
                      content,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: fontSize,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10nOf(context).cancel),
            ),
          ],
        ),
      ),
    );
  }
}
