// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DownloadConfig _$DownloadConfigFromJson(Map<String, dynamic> json) =>
    _DownloadConfig(
      type: json['type'] as String? ?? 'video',
      formatId: json['formatId'] as String? ?? '',
      audioFormatId: json['audioFormatId'] as String? ?? '',
      container: json['container'] as String? ?? '',
      title: json['title'] as String? ?? '',
      author: json['author'] as String? ?? '',
      filenameTemplate: json['filenameTemplate'] as String? ?? '',
      incognito: json['incognito'] as bool? ?? false,
      extraArgs: json['extraArgs'] as String? ?? '',
      processing: ProcessingSettings.fromJson(
        json['processing'] as Map<String, dynamic>,
      ),
      network: NetworkSettings.fromJson(
        json['network'] as Map<String, dynamic>,
      ),
      behavior: json['behavior'] == null
          ? const BehaviorSettings()
          : BehaviorSettings.fromJson(json['behavior'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DownloadConfigToJson(_DownloadConfig instance) =>
    <String, dynamic>{
      'type': instance.type,
      'formatId': instance.formatId,
      'audioFormatId': instance.audioFormatId,
      'container': instance.container,
      'title': instance.title,
      'author': instance.author,
      'filenameTemplate': instance.filenameTemplate,
      'incognito': instance.incognito,
      'extraArgs': instance.extraArgs,
      'processing': instance.processing,
      'network': instance.network,
      'behavior': instance.behavior,
    };
