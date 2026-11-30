// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FormatOption _$FormatOptionFromJson(Map<String, dynamic> json) =>
    _FormatOption(
      id: json['id'] as String,
      label: json['label'] as String,
      extension: json['extension'] as String,
      tier: json['tier'] as String,
      height: (json['height'] as num?)?.toInt(),
      width: (json['width'] as num?)?.toInt(),
      fps: (json['fps'] as num?)?.toInt(),
      vcodec: json['vcodec'] as String?,
      acodec: json['acodec'] as String?,
      bitrateKbps: (json['bitrateKbps'] as num?)?.toInt(),
      note: json['note'] as String?,
      hasVideo: json['hasVideo'] as bool?,
      hasAudio: json['hasAudio'] as bool?,
      fileSizeBytes: (json['fileSizeBytes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FormatOptionToJson(_FormatOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'extension': instance.extension,
      'tier': instance.tier,
      'height': instance.height,
      'width': instance.width,
      'fps': instance.fps,
      'vcodec': instance.vcodec,
      'acodec': instance.acodec,
      'bitrateKbps': instance.bitrateKbps,
      'note': instance.note,
      'hasVideo': instance.hasVideo,
      'hasAudio': instance.hasAudio,
      'fileSizeBytes': instance.fileSizeBytes,
    };

_PlaylistEntry _$PlaylistEntryFromJson(Map<String, dynamic> json) =>
    _PlaylistEntry(
      id: json['id'] as String,
      title: json['title'] as String,
      url: json['url'] as String,
      durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
      thumbnailUrl: json['thumbnailUrl'] as String?,
    );

Map<String, dynamic> _$PlaylistEntryToJson(_PlaylistEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'url': instance.url,
      'durationSeconds': instance.durationSeconds,
      'thumbnailUrl': instance.thumbnailUrl,
    };

_PlaylistInfo _$PlaylistInfoFromJson(Map<String, dynamic> json) =>
    _PlaylistInfo(
      id: json['id'] as String,
      title: json['title'] as String,
      entries: (json['entries'] as List<dynamic>)
          .map((e) => PlaylistEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      url: json['url'] as String?,
      failedEntries:
          (json['failedEntries'] as List<dynamic>?)
              ?.map((e) => PlaylistEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PlaylistEntry>[],
    );

Map<String, dynamic> _$PlaylistInfoToJson(_PlaylistInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'entries': instance.entries,
      'url': instance.url,
      'failedEntries': instance.failedEntries,
    };

_VideoInfo _$VideoInfoFromJson(Map<String, dynamic> json) => _VideoInfo(
  id: json['id'] as String,
  title: json['title'] as String,
  channel: json['channel'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
  webUrl: json['webUrl'] as String?,
  durationSeconds: (json['durationSeconds'] as num?)?.toDouble(),
  formats: (json['formats'] as List<dynamic>)
      .map((e) => FormatOption.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VideoInfoToJson(_VideoInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'channel': instance.channel,
      'thumbnailUrl': instance.thumbnailUrl,
      'webUrl': instance.webUrl,
      'durationSeconds': instance.durationSeconds,
      'formats': instance.formats,
    };
