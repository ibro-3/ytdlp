import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/state_view.dart';
import '../../../shared/confirm.dart';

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
            tooltip: l10n.clearLogs,
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () async {
              final confirmed = await showConfirmDialog(
                context,
                title: l10n.clearLogs,
                message: l10n.clearLogsBody,
                confirmLabel: l10n.clear,
                cancelLabel: l10n.cancel,
                destructive: true,
                icon: Icons.delete_sweep_outlined,
              );
              if (!confirmed || !context.mounted) return;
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
          if (snapshot.hasError) {
            return StateView.error(
              title: l10n.loadFailed,
              icon: Icons.error_outline,
            );
          }
          final files = snapshot.data ?? const <File>[];
          if (files.isEmpty) {
            return StateView.empty(
              title: l10n.noLogs,
              icon: Icons.article_outlined,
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
                  tooltip: l10n.delete,
                  onPressed: () async {
                    final confirmed = await showConfirmDialog(
                      context,
                      title: l10n.delete,
                      message: l10n.confirmDelete,
                      confirmLabel: l10n.delete,
                      cancelLabel: l10n.cancel,
                      destructive: true,
                    );
                    if (confirmed) await service.delete(file);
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
                      tooltip: l10nOf(context).increaseFontSize,
                      onPressed: () => setState(() => fontSize += 1),
                    ),
                    IconButton(
                      icon: const Icon(Icons.text_decrease),
                      tooltip: l10nOf(context).decreaseFontSize,
                      onPressed: () => setState(() => fontSize -= 1),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.copy_all_outlined),
                      tooltip: l10nOf(context).copy,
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
