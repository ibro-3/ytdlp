import 'package:material_ui/material_ui.dart';

import '../../../../core/format.dart';
import '../../../../core/l10n.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../shared/speed_sparkline.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/download_task.dart';

class ActiveDownloadCard extends StatelessWidget {
  const ActiveDownloadCard({
    super.key,
    required this.task,
    required this.index,
    required this.onCancel,
    required this.onRetry,
    required this.onPause,
    required this.onResume,
    this.onMoveUp,
    this.onMoveDown,
    this.onSchedule,
    this.onUnschedule,
    this.onDelete,
  });

  final DownloadTask task;
  final int index;
  final VoidCallback onCancel;
  final VoidCallback onRetry;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback? onSchedule;
  final VoidCallback? onUnschedule;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final l10n = l10nOf(context);
    final disableAnimations = MediaQuery.of(context).disableAnimations;

    // "My design decision (not in M3)": swipe left retries, swipe right
    // deletes. On reduce-motion devices swipe is disabled and the menu
    // remains the keyboard-accessible alternative.
    final card = Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.radiusLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  label: l10n.reorderDownload,
                  child: ReorderableDragStartListener(
                    index: index,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        bottom: 8,
                        right: 8,
                      ),
                      child: Icon(
                        Icons.drag_indicator,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.tertiaryContainer,
                    borderRadius: BorderRadius.circular(
                      AppTokens.thumbnailRadius,
                    ),
                  ),
                  child: Icon(
                    _isActive
                        ? Icons.downloading_rounded
                        : Icons.broken_image_outlined,
                    color: scheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppType.titleMediumEmphasized.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _subtitle(l10n),
                        style: theme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (task.status == DownloadStatus.paused)
                  IconButton(
                    tooltip: l10n.resumeDownload,
                    icon: const Icon(Icons.play_arrow),
                    onPressed: onResume,
                  )
                else if (_isActive)
                  IconButton(
                    tooltip: l10n.pauseDownload,
                    icon: const Icon(Icons.pause),
                    onPressed: onPause,
                  )
                else
                  IconButton(
                    tooltip: l10n.retryDownload,
                    icon: const Icon(Icons.replay),
                    onPressed: onRetry,
                  ),
                if (_isActive)
                  IconButton(
                    tooltip: l10n.cancelDownload,
                    icon: const Icon(Icons.close),
                    onPressed: onCancel,
                  ),
                if (task.status == DownloadStatus.queued && onSchedule != null)
                  IconButton(
                    tooltip: task.scheduledAt == null
                        ? l10n.scheduleDownload
                        : l10n.scheduleDownloadSubtitle,
                    icon: Icon(
                      task.scheduledAt == null
                          ? Icons.schedule
                          : Icons.schedule_outlined,
                    ),
                    onPressed: task.scheduledAt == null
                        ? onSchedule
                        : onUnschedule,
                  ),
                PopupMenuButton<String>(
                  tooltip: l10n.moreActions,
                  onSelected: (value) {
                    switch (value) {
                      case 'up':
                        onMoveUp?.call();
                      case 'down':
                        onMoveDown?.call();
                      case 'delete':
                        onDelete?.call();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'up',
                      enabled: onMoveUp != null,
                      child: Text(l10n.moveUp),
                    ),
                    PopupMenuItem(
                      value: 'down',
                      enabled: onMoveDown != null,
                      child: Text(l10n.moveDown),
                    ),
                    if (onDelete != null)
                      PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
                  ],
                ),
              ],
            ),
            if (_isActive) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: AppTokens.radiusFull,
                child: SizedBox(
                  height: AppTokens.progressThickness,
                  child: LinearProgressIndicator(
                    value: task.progress > 0 ? task.progress : null,
                    minHeight: AppTokens.progressThickness,
                  ),
                ),
              ),
              if (task.speedSamples.length >= 2) ...[
                const SizedBox(height: 8),
                SpeedSparkline(
                  samples: task.speedSamples,
                  height: 24,
                  color: scheme.primary,
                ),
              ],
            ],
          ],
        ),
      ),
    );

    if (disableAnimations || onDelete == null) return card;

    return Semantics(
      label: '${l10n.swipeRetry}. ${l10n.swipeDelete}',
      child: Dismissible(
        key: ValueKey('dismiss_${task.id}'),
        direction: DismissDirection.horizontal,
        dismissThresholds: const {
          DismissDirection.startToEnd: 0.4,
          DismissDirection.endToStart: 0.4,
        },
        // Background labels must match the action below: startToEnd deletes,
        // endToStart retries. Alignment is directional so RTL mirrors it.
        background: _swipeBackground(
          scheme,
          l10n.swipeDelete,
          Icons.delete,
          AlignmentDirectional.centerStart,
        ),
        secondaryBackground: _swipeBackground(
          scheme,
          l10n.swipeRetry,
          Icons.refresh,
          AlignmentDirectional.centerEnd,
        ),
        // Swipe left (endToStart) retries, swipe right (startToEnd) deletes.
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.endToStart) {
            onRetry();
            return false;
          }
          onDelete!();
          return false;
        },
        child: card,
      ),
    );
  }

  bool get _isActive =>
      task.status == DownloadStatus.downloading ||
      task.status == DownloadStatus.queued;

  Widget _swipeBackground(
    ColorScheme scheme,
    String label,
    IconData icon,
    AlignmentGeometry alignment,
  ) {
    return Container(
      color: scheme.primaryContainer,
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: scheme.onPrimaryContainer, size: 24),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: scheme.onPrimaryContainer)),
        ],
      ),
    );
  }

  String _subtitle(AppLocalizations l10n) {
    switch (task.status) {
      case DownloadStatus.downloading:
        final bits = <String>['${(task.progress * 100).round()}%'];
        if (task.speedText != null) {
          bits.add(AppFormat.speed(task.speedText!, l10n));
        }
        if (task.etaSeconds != null) {
          bits.add(AppFormat.eta(task.etaSeconds!.round(), l10n));
        }
        return bits.join(' · ');
      case DownloadStatus.queued:
        if (task.scheduledAt != null) {
          final dt = task.scheduledAt!.toLocal();
          final date =
              '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
          final time =
              '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
          return l10n.scheduledFor(date, time);
        }
        return task.attempt > 0
            ? l10n.queuedRetry(task.attempt, task.errorMessage ?? '')
            : l10n.queued;
      case DownloadStatus.paused:
        return l10n.pausedStatus((task.progress * 100).round());
      case DownloadStatus.failed:
        return task.errorMessage ?? l10n.failed;
      case DownloadStatus.canceled:
        return l10n.canceled;
      case DownloadStatus.completed:
        return l10n.completed;
    }
  }
}
