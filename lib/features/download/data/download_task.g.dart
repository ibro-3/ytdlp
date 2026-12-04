// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DownloadTask _$DownloadTaskFromJson(Map<String, dynamic> json) =>
    _DownloadTask(
      id: json['id'] as String,
      url: json['url'] as String,
      title: json['title'] as String,
      formatId: json['formatId'] as String,
      formatLabel: json['formatLabel'] as String?,
      formatExtension: json['formatExtension'] as String?,
      formatTier: json['formatTier'] as String?,
      status: $enumDecode(_$DownloadStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      playlistId: json['playlistId'] as String?,
      playlistTitle: json['playlistTitle'] as String?,
      playlistIndex: (json['playlistIndex'] as num?)?.toInt(),
      attempt: (json['attempt'] as num?)?.toInt() ?? 0,
      bytesDownloaded: (json['bytesDownloaded'] as num?)?.toInt(),
      totalBytes: (json['totalBytes'] as num?)?.toInt(),
      speedText: json['speedText'] as String?,
      speedSamples:
          (json['speedSamples'] as List<dynamic>?)
              ?.map((e) => (e as num).toDouble())
              .toList() ??
          const <double>[],
      etaSeconds: (json['etaSeconds'] as num?)?.toDouble(),
      filePath: json['filePath'] as String?,
      errorMessage: json['errorMessage'] as String?,
      extraArgs: json['extraArgs'] as String? ?? '',
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      filenameTemplate: json['filenameTemplate'] as String? ?? '',
      config: json['config'] == null
          ? null
          : DownloadConfig.fromJson(json['config'] as Map<String, dynamic>),
      saved: json['saved'] as bool? ?? false,
      companionTaskId: json['companionTaskId'] as String?,
    );

Map<String, dynamic> _$DownloadTaskToJson(_DownloadTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'title': instance.title,
      'formatId': instance.formatId,
      'formatLabel': instance.formatLabel,
      'formatExtension': instance.formatExtension,
      'formatTier': instance.formatTier,
      'status': _$DownloadStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'progress': instance.progress,
      'thumbnailUrl': instance.thumbnailUrl,
      'playlistId': instance.playlistId,
      'playlistTitle': instance.playlistTitle,
      'playlistIndex': instance.playlistIndex,
      'attempt': instance.attempt,
      'bytesDownloaded': instance.bytesDownloaded,
      'totalBytes': instance.totalBytes,
      'speedText': instance.speedText,
      'speedSamples': instance.speedSamples,
      'etaSeconds': instance.etaSeconds,
      'filePath': instance.filePath,
      'errorMessage': instance.errorMessage,
      'extraArgs': instance.extraArgs,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'filenameTemplate': instance.filenameTemplate,
      'config': instance.config,
      'saved': instance.saved,
      'companionTaskId': instance.companionTaskId,
    };

const _$DownloadStatusEnumMap = {
  DownloadStatus.queued: 'queued',
  DownloadStatus.downloading: 'downloading',
  DownloadStatus.paused: 'paused',
  DownloadStatus.completed: 'completed',
  DownloadStatus.failed: 'failed',
  DownloadStatus.canceled: 'canceled',
};
