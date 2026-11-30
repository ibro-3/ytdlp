// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'observe_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ObserveSource _$ObserveSourceFromJson(Map<String, dynamic> json) =>
    _ObserveSource(
      id: json['id'] as String,
      url: json['url'] as String,
      name: json['name'] as String,
      unit: json['unit'] as String? ?? 'hours',
      interval: (json['interval'] as num?)?.toInt() ?? 6,
      timeOfDay: json['timeOfDay'] as String? ?? '',
      weekdays:
          (json['weekdays'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
      dayOfMonth: (json['dayOfMonth'] as num?)?.toInt() ?? 0,
      startsAt: json['startsAt'] == null
          ? null
          : DateTime.parse(json['startsAt'] as String),
      endsAt: json['endsAt'] == null
          ? null
          : DateTime.parse(json['endsAt'] as String),
      maxRuns: (json['maxRuns'] as num?)?.toInt() ?? 0,
      getNewOnly: json['getNewOnly'] as bool? ?? true,
      syncWithSource: json['syncWithSource'] as bool? ?? false,
      retryMissing: json['retryMissing'] as bool? ?? false,
      paused: json['paused'] as bool? ?? false,
      processedIds:
          (json['processedIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      lastRun: json['lastRun'] == null
          ? null
          : DateTime.parse(json['lastRun'] as String),
      nextRun: json['nextRun'] == null
          ? null
          : DateTime.parse(json['nextRun'] as String),
      runCount: (json['runCount'] as num?)?.toInt() ?? 0,
      config: DownloadConfig.fromJson(json['config'] as Map<String, dynamic>),
      createdAt: (json['createdAt'] as num).toInt(),
    );

Map<String, dynamic> _$ObserveSourceToJson(_ObserveSource instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'name': instance.name,
      'unit': instance.unit,
      'interval': instance.interval,
      'timeOfDay': instance.timeOfDay,
      'weekdays': instance.weekdays,
      'dayOfMonth': instance.dayOfMonth,
      'startsAt': instance.startsAt?.toIso8601String(),
      'endsAt': instance.endsAt?.toIso8601String(),
      'maxRuns': instance.maxRuns,
      'getNewOnly': instance.getNewOnly,
      'syncWithSource': instance.syncWithSource,
      'retryMissing': instance.retryMissing,
      'paused': instance.paused,
      'processedIds': instance.processedIds,
      'lastRun': instance.lastRun?.toIso8601String(),
      'nextRun': instance.nextRun?.toIso8601String(),
      'runCount': instance.runCount,
      'config': instance.config,
      'createdAt': instance.createdAt,
    };
