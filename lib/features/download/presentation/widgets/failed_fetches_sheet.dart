import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../shared/spring_in.dart';
import '../../data/video_info.dart';

/// Badge shown in the toolbar when a playlist has entries that failed to
/// fetch metadata.
/// "My design decision (not in M3)": the badge uses the error role to draw
/// attention; the count is announced for screen readers.
class FailedFetchesBadge extends StatelessWidget {
  const FailedFetchesBadge({
    super.key,
    required this.count,
    required this.onTap,
  });

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = l10nOf(context);
    return Semantics(
      label: l10n.failedFetches(count),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, color: scheme.error, size: 20),
              const SizedBox(width: 4),
              Badge(
                label: Text('$count'),
                backgroundColor: scheme.error,
                child: Icon(Icons.playlist_play, color: scheme.error),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet listing each failed entry with retry actions.
/// From M3 (containment.md): 28dp top corners, surfaceContainerLow,
/// max-width 640dp, drag handle.
Future<void> showFailedFetchesSheet(
  BuildContext context, {
  required PlaylistInfo playlist,
  required void Function(PlaylistEntry) onRetry,
  required VoidCallback onRetryAll,
}) {
  final scheme = Theme.of(context).colorScheme;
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
      child: FailedFetchesSheet(
        playlist: playlist,
        onRetry: onRetry,
        onRetryAll: onRetryAll,
      ),
    ),
  );
}

class FailedFetchesSheet extends StatelessWidget {
  const FailedFetchesSheet({
    super.key,
    required this.playlist,
    required this.onRetry,
    required this.onRetryAll,
  });

  final PlaylistInfo playlist;
  final void Function(PlaylistEntry) onRetry;
  final VoidCallback onRetryAll;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final failed = playlist.failedEntries;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.failedFetches(failed.length),
                    style: AppType.titleLargeEmphasized.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: onRetryAll,
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retryAll),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: failed.length,
              separatorBuilder: (_, _) =>
                  Divider(color: scheme.outlineVariant, height: 1),
              itemBuilder: (context, index) {
                final entry = failed[index];
                // "My design decision (not in M3)": 50ms stagger per row.
                return SpringIn(
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: scheme.tertiaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppTokens.thumbnailRadius,
                        ),
                      ),
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: scheme.onTertiaryContainer,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      entry.title,
                      style: theme.titleSmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    subtitle: Text(
                      entry.url.isEmpty ? l10n.failed : entry.url,
                      style: theme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.refresh, size: 20),
                      tooltip: l10n.retryDownload,
                      onPressed: () => onRetry(entry),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.downloadFetched),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
