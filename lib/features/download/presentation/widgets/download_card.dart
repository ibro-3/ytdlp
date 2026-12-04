import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../shared/connected_button_group.dart';
import '../../../settings/application/settings_controller.dart';
import '../../data/download_config.dart';
import '../../data/video_info.dart';
import 'format_picker.dart';

/// Result of the configuration sheet: the snapshot to store on the task.
class DownloadPlan {
  const DownloadPlan({
    required this.config,
    required this.format,
    this.save = false,
    this.scheduledAt,
  });

  final DownloadConfig config;
  final FormatOption format;
  final bool save;
  final DateTime? scheduledAt;
}

/// Opens the ytdlnis-style download card as an M3 modal bottom sheet.
/// Returns null when the user cancels.
Future<DownloadPlan?> showDownloadCard(
  BuildContext context, {
  required VideoInfo info,
  required DownloadConfig initial,
  required FormatOption format,
}) {
  final scheme = Theme.of(context).colorScheme;
  return showModalBottomSheet<DownloadPlan>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: scheme.surfaceContainerLow,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppTokens.bottomSheetRadius),
      ),
    ),
    constraints: const BoxConstraints(maxWidth: AppTokens.sheetMaxWidth),
    builder: (context) => ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      child: DownloadCardSheet(
        info: info,
        initial: initial,
        initialFormat: format,
      ),
    ),
  );
}

class DownloadCardSheet extends ConsumerStatefulWidget {
  const DownloadCardSheet({
    super.key,
    required this.info,
    required this.initial,
    required this.initialFormat,
  });

  final VideoInfo info;
  final DownloadConfig initial;
  final FormatOption initialFormat;

  @override
  ConsumerState<DownloadCardSheet> createState() => _DownloadCardSheetState();
}

class _DownloadCardSheetState extends ConsumerState<DownloadCardSheet> {
  late DownloadConfig _config;
  late FormatOption _format;
  DateTime? _scheduledAt;
  final Set<String> _templates = <String>{};

  @override
  void initState() {
    super.initState();
    _config = widget.initial;
    _format = widget.initialFormat;
    if (_config.extraArgs.trim().isEmpty) {
      final preferred = ref
          .read(settingsProvider)
          .commandTemplates
          .where((t) => t.id.isNotEmpty && t.args.contains('-U'))
          .toList();
      // The "preferred" template is marked by an empty label suffix in the
      // editor; users normally select templates explicitly from this sheet.
      if (preferred.length == 1) _templates.add(preferred.first.id);
    }
  }

  Future<void> _pickFormat() async {
    final picked = await showFormatPicker(
      context,
      widget.info,
      selected: _format,
      onExtraArgsChanged: (value) =>
          setState(() => _config = _config.copyWith(extraArgs: value)),
    );
    if (picked != null && mounted) {
      setState(() {
        _format = picked;
        _config = _config.copyWith(formatId: picked.id);
      });
    }
  }

  Future<void> _pickSchedule() async {
    final l10n = l10nOf(context);
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(hours: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now.add(const Duration(hours: 1))),
    );
    if (time == null || !mounted) return;
    final scheduled = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (!scheduled.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.scheduleInPast)));
      return;
    }
    setState(() => _scheduledAt = scheduled);
  }

  Future<void> _finish({required bool save}) async {
    final settings = ref.read(settingsProvider);
    if (settings.behavior.rememberDownloadType &&
        settings.behavior.preferredDownloadType != _config.type) {
      await ref
          .read(settingsProvider.notifier)
          .update(
            (s) => s.copyWith(
              behavior: s.behavior.copyWith(
                preferredDownloadType: _config.type,
              ),
            ),
          );
    }
    final templateArgs = settings.commandTemplates
        .where((t) => _templates.contains(t.id))
        .map((t) => t.args.trim())
        .where((args) => args.isNotEmpty)
        .join(' ');
    final extra = [
      templateArgs,
      _config.extraArgs.trim(),
    ].where((s) => s.isNotEmpty).join(' ');
    if (!mounted) return;
    Navigator.of(context).pop(
      DownloadPlan(
        config: _config.copyWith(
          extraArgs: extra,
          formatId: _config.type == 'command' ? 'best' : _config.formatId,
        ),
        format: _config.type == 'command'
            ? _format.copyWith(id: 'best', label: 'best')
            : _format,
        save: save,
        scheduledAt: _scheduledAt,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final settings = ref.watch(settingsProvider);
    final processing = _config.processing;
    final network = _config.network;
    final visible = settings.behavior.downloadCardSections;

    Widget switchTile({
      required String title,
      required bool value,
      required ValueChanged<bool> onChanged,
      String? subtitle,
    }) {
      return SwitchListTile(
        dense: true,
        title: Text(title, style: theme.bodyMedium),
        subtitle: subtitle == null
            ? null
            : Text(subtitle, style: theme.bodySmall),
        value: value,
        onChanged: onChanged,
      );
    }

    Widget field({
      required String label,
      required String value,
      required ValueChanged<String> onChanged,
      int maxLines = 1,
    }) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: TextField(
          controller: TextEditingController(text: value),
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
            isDense: true,
          ),
          onChanged: onChanged,
        ),
      );
    }

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
            child: Text(
              widget.info.title,
              style: AppType.titleLargeEmphasized.copyWith(
                color: scheme.onSurface,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ConnectedButtonGroup<String>(
              options: [
                ('audio', l10n.typeAudio),
                ('video', l10n.typeVideo),
                ('command', l10n.typeCommand),
              ],
              selected: _config.type,
              onChanged: (value) =>
                  setState(() => _config = _config.copyWith(type: value)),
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              children: [
                field(
                  label: l10n.downloadTitleField,
                  value: _config.title,
                  onChanged: (v) =>
                      setState(() => _config = _config.copyWith(title: v)),
                ),
                field(
                  label: l10n.downloadAuthorField,
                  value: _config.author,
                  onChanged: (v) =>
                      setState(() => _config = _config.copyWith(author: v)),
                ),
                if (_config.type != 'command') ...[
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.high_quality_outlined,
                      color: scheme.primary,
                    ),
                    title: Text(l10n.quality),
                    subtitle: Text(
                      l10n.qualityValue(_format.label, _format.extension),
                    ),
                    trailing: TextButton(
                      onPressed: _pickFormat,
                      child: Text(l10n.change),
                    ),
                  ),
                  if (visible.contains('container') || visible.isEmpty) ...[
                    DropdownButtonFormField<String>(
                      initialValue: _config.container.isEmpty
                          ? null
                          : _config.container,
                      decoration: InputDecoration(
                        labelText: l10n.downloadContainer,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        for (final option in <String>[
                          '',
                          if (_config.type == 'audio') ...[
                            'mp3',
                            'm4a',
                            'aac',
                            'flac',
                            'opus',
                            'wav',
                          ] else ...[
                            'mp4',
                            'webm',
                            'mkv',
                            'mov',
                          ],
                        ])
                          DropdownMenuItem(
                            value: option,
                            child: Text(option.isEmpty ? l10n.system : option),
                          ),
                      ],
                      onChanged: (value) => setState(
                        () =>
                            _config = _config.copyWith(container: value ?? ''),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
                if (_config.type == 'command') ...[
                  Text(l10n.templatesSection, style: theme.titleSmall),
                  if (settings.commandTemplates.isEmpty)
                    Text(l10n.noTemplates, style: theme.bodySmall)
                  else
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final template in settings.commandTemplates)
                          FilterChip(
                            label: Text(template.label),
                            selected: _templates.contains(template.id),
                            onSelected: (selected) => setState(() {
                              if (selected) {
                                _templates.add(template.id);
                              } else {
                                _templates.remove(template.id);
                              }
                            }),
                          ),
                      ],
                    ),
                  const SizedBox(height: 12),
                ],
                if (visible.contains('adjustAudio') ||
                    visible.contains('adjustVideo') ||
                    visible.isEmpty) ...[
                  switchTile(
                    title: l10n.embedMetadataOption,
                    value: processing.embedMetadata,
                    onChanged: (v) => setState(
                      () => _config = _config.copyWith(
                        processing: processing.copyWith(embedMetadata: v),
                      ),
                    ),
                  ),
                  switchTile(
                    title: l10n.embedSubsOption,
                    value: processing.embedSubs,
                    onChanged: (v) => setState(
                      () => _config = _config.copyWith(
                        processing: processing.copyWith(embedSubs: v),
                      ),
                    ),
                  ),
                  switchTile(
                    title: l10n.writeSubsOption,
                    value: processing.writeSubs,
                    onChanged: (v) => setState(
                      () => _config = _config.copyWith(
                        processing: processing.copyWith(writeSubs: v),
                      ),
                    ),
                  ),
                  if (_config.type == 'video')
                    switchTile(
                      title: l10n.addChaptersOption,
                      value: processing.addChapters,
                      onChanged: (v) => setState(
                        () => _config = _config.copyWith(
                          processing: processing.copyWith(addChapters: v),
                        ),
                      ),
                    ),
                  if (_config.type == 'video') ...[
                    field(
                      label: l10n.downloadSections,
                      value: processing.downloadSections,
                      maxLines: 2,
                      onChanged: (v) => setState(
                        () => _config = _config.copyWith(
                          processing: processing.copyWith(downloadSections: v),
                        ),
                      ),
                    ),
                    field(
                      label: l10n.cropSetting,
                      value: processing.crop,
                      onChanged: (v) => setState(
                        () => _config = _config.copyWith(
                          processing: processing.copyWith(crop: v),
                        ),
                      ),
                    ),
                  ],
                  switchTile(
                    title: l10n.embedThumbnailOption,
                    value: processing.embedThumbnail,
                    onChanged: (v) => setState(
                      () => _config = _config.copyWith(
                        processing: processing.copyWith(embedThumbnail: v),
                      ),
                    ),
                  ),
                  switchTile(
                    title: l10n.sponsorBlockOption,
                    value: processing.sponsorBlock,
                    onChanged: (v) => setState(
                      () => _config = _config.copyWith(
                        processing: processing.copyWith(sponsorBlock: v),
                      ),
                    ),
                  ),
                ],
                ExpansionTile(
                  title: Text(l10n.networkOptions),
                  leading: const Icon(Icons.public_outlined),
                  children: [
                    field(
                      label: l10n.cookieProfile,
                      value: network.cookiesPath,
                      onChanged: (v) => setState(
                        () => _config = _config.copyWith(
                          network: network.copyWith(cookiesPath: v),
                        ),
                      ),
                    ),
                    field(
                      label: l10n.proxyUrl,
                      value: network.proxy,
                      onChanged: (v) => setState(
                        () => _config = _config.copyWith(
                          network: network.copyWith(proxy: v),
                        ),
                      ),
                    ),
                    field(
                      label: l10n.limitRate,
                      value: network.limitRate,
                      onChanged: (v) => setState(
                        () => _config = _config.copyWith(
                          network: network.copyWith(limitRate: v),
                        ),
                      ),
                    ),
                  ],
                ),
                field(
                  label: l10n.extraArgs,
                  value: _config.extraArgs,
                  maxLines: 2,
                  onChanged: (v) =>
                      setState(() => _config = _config.copyWith(extraArgs: v)),
                ),
                if (_scheduledAt != null)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.schedule, color: scheme.primary),
                    title: Text(
                      l10n.scheduledFor(_scheduledAt!.toLocal().toString(), ''),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: l10n.clearSchedule,
                      onPressed: () => setState(() => _scheduledAt = null),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
            child: Row(
              children: [
                IconButton.filledTonal(
                  tooltip: l10n.scheduleDownload,
                  icon: const Icon(Icons.schedule),
                  onPressed: _pickSchedule,
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: l10n.saveForLater,
                  icon: const Icon(Icons.bookmark_border),
                  onPressed: () => _finish(save: true),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () => _finish(save: false),
                  icon: const Icon(Icons.download),
                  label: Text(l10n.download),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
