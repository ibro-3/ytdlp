import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/format.dart';
import '../core/l10n.dart';
import '../core/theme/app_tokens.dart';
import '../core/url_validation.dart';
import '../features/download/application/download_controller.dart';
import '../features/download/data/video_info.dart';
import '../features/settings/application/settings_controller.dart';
import 'spring_in.dart';

/// Shared-link card shown as a bottom sheet when a URL arrives via a share
/// intent. From M3 (containment.md): 28dp top corners, surfaceContainerLow,
/// drag handle, max-width 640dp, height capped at 50% with internal scrolling.
/// "My design decision (not in M3)": the card dismisses when a download starts.
Future<void> showShareCard(
  BuildContext context,
  WidgetRef ref,
  String url,
) async {
  final scheme = Theme.of(context).colorScheme;
  final l10n = l10nOf(context);
  final controller = ref.read(downloadControllerProvider.notifier);
  final settings = ref.read(settingsProvider);

  // Validate before showing the card. Surface the reason instead of silently
  // dropping a share intent.
  final invalid = UrlValidation.validate(url, l10n: l10n);
  if (invalid != null) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(invalid)));
    }
    return;
  }

  // Inspect for title/thumbnail (best effort). The card still opens with the
  // raw URL, but the user is told why no metadata is available.
  VideoInfo? info;
  var inspectFailed = false;
  try {
    await controller.inspect(url, playlist: false);
    info = ref.read(downloadControllerProvider).inspected;
  } on Object {
    inspectFailed = true;
  }

  if (!context.mounted) return;
  if (inspectFailed) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.shareInspectFailed)));
  }

  final title = info?.title ?? url;
  final thumbnailUrl = info?.thumbnailUrl;
  final channel = info?.channel;
  final durationSeconds = info?.durationSeconds;

  return showModalBottomSheet<void>(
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
        maxHeight:
            MediaQuery.sizeOf(context).height *
            AppTokens.modalSheetInitialHeightFactor,
      ),
      child: _ShareCardContent(
        url: url,
        title: title,
        thumbnailUrl: thumbnailUrl,
        channel: channel,
        durationSeconds: durationSeconds,
        quickMode: settings.quickDownloadMode,
        filenameTemplate: settings.filenameTemplate,
        onDownload: (format, label) async {
          final settings = ref.read(settingsProvider);
          final taskId = await controller.start(
            url: url,
            format: format,
            title: title,
            thumbnailUrl: thumbnailUrl,
            filenameTemplate: settings.filenameTemplate,
          );
          if (taskId != null && context.mounted) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(l10nOf(context).downloadStarted),
                  action: SnackBarAction(
                    label: l10nOf(context).undo,
                    onPressed: () => unawaited(controller.cancel(taskId)),
                  ),
                ),
              );
          }
        },
      ),
    ),
  );
}

class _ShareCardContent extends StatelessWidget {
  const _ShareCardContent({
    required this.url,
    required this.title,
    this.thumbnailUrl,
    this.channel,
    this.durationSeconds,
    required this.quickMode,
    required this.filenameTemplate,
    required this.onDownload,
  });

  final String url;
  final String title;
  final String? thumbnailUrl;
  final String? channel;
  final double? durationSeconds;
  final bool quickMode;
  final String filenameTemplate;
  final void Function(FormatOption format, String label) onDownload;

  @override
  Widget build(BuildContext context) {
    final l10n = l10nOf(context);

    // The single hero moment of the product (M3: one or two per product):
    // an inspected result gets an expressive metadata card; a failed
    // inspection falls back to a compact row.
    final hasMetadata =
        channel != null || durationSeconds != null || thumbnailUrl != null;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hasMetadata)
              _InspectedMetadataCard(
                title: title,
                url: url,
                channel: channel,
                duration: durationSeconds == null
                    ? null
                    : AppFormat.duration(durationSeconds!, l10n),
                thumbnailUrl: thumbnailUrl,
              )
            else
              _CompactLinkRow(
                title: title,
                url: url,
                thumbnailUrl: thumbnailUrl,
              ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: () => onDownload(
                      const FormatOption(
                        id: 'bestaudio/best',
                        label: 'Audio',
                        extension: 'm4a',
                        tier: 'audio',
                      ),
                      l10n.shareCardAudio,
                    ),
                    icon: const Icon(Icons.audiotrack),
                    label: Text(l10n.shareCardAudio),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => onDownload(
                      const FormatOption(
                        id: 'bestvideo+bestaudio/best',
                        label: 'Video',
                        extension: 'mp4',
                        tier: 'best',
                      ),
                      l10n.shareCardVideo,
                    ),
                    icon: const Icon(Icons.movie_outlined),
                    label: Text(l10n.shareCardVideo),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The product's single hero moment (M3: one or two per product): an
/// inspected-result card that combines several expressive tactics to make the
/// most important information on this screen sing.
///
/// From M3 (`shape.md`): "break from the surrounding shape style to draw
/// attention" — surrounding cards use 12dp (`radiusMd`), this hero uses the
/// 28dp step (`radiusXl`). Optical roundness: `inner = outer − padding`, so a
/// 16dp padding gives inner elements 12dp.
/// From M3 (`tokens.md`): `headline small emphasized` = 24sp / 32sp / 0sp /
/// Medium. From M3 (`color.md`): tertiary is for small elements needing
/// special emphasis; metadata text uses `on surface variant`.
/// My design decision (not in M3): a single spatial-spring entrance; M3
/// publishes no stagger or choreography timings.
class _InspectedMetadataCard extends StatelessWidget {
  const _InspectedMetadataCard({
    required this.title,
    required this.url,
    this.channel,
    this.duration,
    this.thumbnailUrl,
  });

  final String title;
  final String url;
  final String? channel;
  final String? duration;
  final String? thumbnailUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);

    return SpringIn(
      child: Container(
        padding: const EdgeInsets.all(AppTokens.radiusLg),
        decoration: BoxDecoration(
          color: scheme.surfaceContainer,
          borderRadius: BorderRadius.circular(AppTokens.radiusXl),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: AppTokens.thumbnailSizeLarge,
              height: AppTokens.thumbnailSizeLarge,
              decoration: BoxDecoration(
                color: scheme.tertiaryContainer,
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
              ),
              clipBehavior: Clip.antiAlias,
              child: thumbnailUrl != null
                  ? Image.network(
                      thumbnailUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.movie_outlined,
                        color: scheme.onTertiaryContainer,
                      ),
                    )
                  : Icon(Icons.link, color: scheme.onTertiaryContainer),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppType.headlineSmallEmphasized.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    [channel ?? l10n.unknownChannel, ?duration].join(' · '),
                    style: theme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    url,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fallback link row when inspection yields no metadata. From M3
/// (`components/containment.md`): a compact card with a 12dp container radius.
class _CompactLinkRow extends StatelessWidget {
  const _CompactLinkRow({
    required this.title,
    required this.url,
    this.thumbnailUrl,
  });

  final String title;
  final String url;
  final String? thumbnailUrl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppTokens.radiusLg),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppTokens.thumbnailSizeMedium,
            height: AppTokens.thumbnailSizeMedium,
            decoration: BoxDecoration(
              color: scheme.tertiaryContainer,
              borderRadius: BorderRadius.circular(AppTokens.thumbnailRadius),
            ),
            clipBehavior: Clip.antiAlias,
            child: thumbnailUrl != null
                ? Image.network(
                    thumbnailUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Icon(
                      Icons.movie_outlined,
                      color: scheme.onTertiaryContainer,
                    ),
                  )
                : Icon(Icons.link, color: scheme.onTertiaryContainer),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.titleMediumEmphasized.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  url,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
