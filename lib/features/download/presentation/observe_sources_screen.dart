import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/connected_button_group.dart';
import '../../settings/application/settings_controller.dart';
import '../application/observe_sources_controller.dart';
import '../data/download_config.dart';
import '../data/observe_source.dart';

/// Create/edit/pause sources that automatically download new playlist items.
class ObserveSourcesScreen extends ConsumerWidget {
  const ObserveSourcesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sources = ref.watch(observeSourcesProvider);
    final l10n = l10nOf(context);
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sourcesTitle),
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: l10n.newSource,
            icon: const Icon(Icons.add),
            onPressed: () => _edit(context, ref),
          ),
        ],
      ),
      body: sources.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.wideMargin),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_mode, size: 48, color: scheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      l10n.noSources,
                      style: theme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    FilledButton.icon(
                      onPressed: () => _edit(context, ref),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.newSource),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppTokens.compactMargin),
              itemCount: sources.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final source = sources[index];
                final controller = ref.read(observeSourcesProvider.notifier);
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.radiusLg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(
                              source.paused
                                  ? Icons.pause_circle_outline
                                  : Icons.auto_mode,
                              color: source.paused
                                  ? scheme.onSurfaceVariant
                                  : scheme.primary,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    source.name,
                                    style: AppType.titleMediumEmphasized,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    source.url,
                                    style: theme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: [
                            Chip(label: Text(l10n.sourceRuns(source.runCount))),
                            Chip(
                              label: Text(
                                l10n.sourceProcessed(
                                  source.processedIds.length,
                                ),
                              ),
                            ),
                            Chip(
                              label: Text(
                                source.nextRun == null
                                    ? l10n.sourcePaused
                                    : l10n.sourceNextRun(
                                        source.nextRun!.toLocal().toString(),
                                      ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => controller.check(source.id),
                              icon: const Icon(Icons.play_arrow),
                              label: Text(l10n.checkNow),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => controller.setPaused(
                                source.id,
                                !source.paused,
                              ),
                              icon: Icon(
                                source.paused ? Icons.play_arrow : Icons.pause,
                              ),
                              label: Text(
                                source.paused
                                    ? l10n.resumeSource
                                    : l10n.pauseSource,
                              ),
                            ),
                            OutlinedButton(
                              onPressed: () =>
                                  controller.skipBacklog(source.id),
                              child: Text(l10n.skipBacklog),
                            ),
                            OutlinedButton(
                              onPressed: () => controller.rescan(source.id),
                              child: Text(l10n.rescanSource),
                            ),
                            TextButton(
                              onPressed: () =>
                                  _edit(context, ref, source: source),
                              child: Text(l10n.editTemplate),
                            ),
                            TextButton(
                              onPressed: () => controller.delete(source.id),
                              child: Text(l10n.deleteCookie),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref, {
    ObserveSource? source,
  }) async {
    final l10n = l10nOf(context);
    final urlController = TextEditingController(text: source?.url ?? '');
    final nameController = TextEditingController(text: source?.name ?? '');
    final timeController = TextEditingController(text: source?.timeOfDay ?? '');
    var unit = source?.unit ?? 'hours';
    var interval = source?.interval ?? 6;
    var getNewOnly = source?.getNewOnly ?? true;
    var sync = source?.syncWithSource ?? false;
    var retry = source?.retryMissing ?? false;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(source == null ? l10n.newSource : l10n.sourceConfig),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: urlController,
                  decoration: InputDecoration(
                    labelText: l10n.sourceUrl,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: l10n.downloadTitleField,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                ConnectedButtonGroup<String>(
                  options: [
                    ('hours', l10n.sourceEveryHours),
                    ('days', l10n.sourceEveryDays),
                    ('weeks', l10n.sourceEveryWeeks),
                  ],
                  selected: unit,
                  onChanged: (v) => setState(() => unit = v),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: timeController,
                  decoration: InputDecoration(
                    labelText: l10n.windowStart,
                    hintText: '09:00',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  dense: true,
                  title: Text(l10n.sourceGetNewOnly),
                  value: getNewOnly,
                  onChanged: (v) => setState(() => getNewOnly = v),
                ),
                SwitchListTile(
                  dense: true,
                  title: Text(l10n.sourceSync),
                  value: sync,
                  onChanged: (v) => setState(() => sync = v),
                ),
                SwitchListTile(
                  dense: true,
                  title: Text(l10n.sourceRetryMissing),
                  value: retry,
                  onChanged: (v) => setState(() => retry = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                interval = interval < 1 ? 1 : interval;
                Navigator.of(context).pop(true);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    if (saved != true || !context.mounted) return;
    final controller = ref.read(observeSourcesProvider.notifier);
    final config = DownloadConfig.fromSettings(ref.read(settingsProvider));
    if (source != null) {
      await controller.update(
        source.copyWith(
          url: urlController.text.trim(),
          name: nameController.text.trim(),
          unit: unit,
          interval: interval,
          timeOfDay: timeController.text.trim(),
          getNewOnly: getNewOnly,
          syncWithSource: sync,
          retryMissing: retry,
        ),
      );
      return;
    }
    await controller.create(
      url: urlController.text.trim(),
      name: nameController.text.trim(),
      config: config,
      unit: unit,
      interval: interval,
      timeOfDay: timeController.text.trim(),
      getNewOnly: getNewOnly,
      syncWithSource: sync,
      retryMissing: retry,
    );
  }
}
