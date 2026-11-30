import 'download_task.dart';

/// Parses one line emitted by our custom yt-dlp progress template.
///
/// Template:
/// `PROGRESS|%(progress.status)s|%(progress.downloaded_bytes)s|`
/// `%(progress.total_bytes)s|%(progress.speed)s|%(progress.eta)s`
///
/// `yt-dlp` prints the final filepath on a separate stdout line, which the
/// service treats as the completed file path.
DownloadProgress? parseProgressLine(String line, String taskId) {
  if (!line.startsWith('PROGRESS|')) return null;
  final parts = line.split('|');
  if (parts.length < 6) return null;
  final status = parts[1].trim();
  final downloaded = _intOrNull(parts[2]);
  final total = _intOrNull(parts[3]);
  final speed = parts[4].trim();
  final eta = _doubleOrNull(parts[5]);
  final progress = (downloaded != null && total != null && total > 0)
      ? (downloaded / total).clamp(0.0, 1.0)
      : 0.0;
  return DownloadProgress(
    taskId: taskId,
    progress: progress,
    bytesDownloaded: downloaded,
    totalBytes: total,
    speedText: speed.isEmpty || speed == 'None' ? null : speed,
    etaSeconds: eta,
    isFinished: status == 'finished',
  );
}

int? _intOrNull(String value) {
  final text = value.trim();
  if (text.isEmpty || text == 'None') return null;
  return int.tryParse(text);
}

double? _doubleOrNull(String value) {
  final text = value.trim();
  if (text.isEmpty || text == 'None') return null;
  return double.tryParse(text);
}
