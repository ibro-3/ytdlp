// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadTask {

 String get id; String get url; String get title; String get formatId; String? get formatLabel; String? get formatExtension; String? get formatTier; DownloadStatus get status; DateTime get createdAt; double get progress; String? get thumbnailUrl; String? get playlistId; String? get playlistTitle; int? get playlistIndex;/// Number of automatic retry attempts already made.
 int get attempt; int? get bytesDownloaded; int? get totalBytes; String? get speedText;/// Recent download speed samples in bytes/second for a trend sparkline.
/// Capped at 60 samples.
 List<double> get speedSamples; double? get etaSeconds; String? get filePath; String? get errorMessage;/// Extra yt-dlp arguments from the format picker (Phase 1).
 String get extraArgs;/// Scheduled start time (Phase 1 - scheduling feature).
 DateTime? get scheduledAt;/// Filename template override (Phase 1 - filename template feature).
 String get filenameTemplate;/// Full per-download configuration snapshot. Null for legacy tasks.
 DownloadConfig? get config;/// Saved for later (ytdlnis "Saved Downloads").
 bool get saved;/// Related download created by "also download as audio".
 String? get companionTaskId;
/// Create a copy of DownloadTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadTaskCopyWith<DownloadTask> get copyWith => _$DownloadTaskCopyWithImpl<DownloadTask>(this as DownloadTask, _$identity);

  /// Serializes this DownloadTask to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadTask;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadTask&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.formatId, _this.formatId) || other.formatId == _this.formatId)&&(identical(other.formatLabel, _this.formatLabel) || other.formatLabel == _this.formatLabel)&&(identical(other.formatExtension, _this.formatExtension) || other.formatExtension == _this.formatExtension)&&(identical(other.formatTier, _this.formatTier) || other.formatTier == _this.formatTier)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.playlistId, _this.playlistId) || other.playlistId == _this.playlistId)&&(identical(other.playlistTitle, _this.playlistTitle) || other.playlistTitle == _this.playlistTitle)&&(identical(other.playlistIndex, _this.playlistIndex) || other.playlistIndex == _this.playlistIndex)&&(identical(other.attempt, _this.attempt) || other.attempt == _this.attempt)&&(identical(other.bytesDownloaded, _this.bytesDownloaded) || other.bytesDownloaded == _this.bytesDownloaded)&&(identical(other.totalBytes, _this.totalBytes) || other.totalBytes == _this.totalBytes)&&(identical(other.speedText, _this.speedText) || other.speedText == _this.speedText)&&const DeepCollectionEquality().equals(other.speedSamples, _this.speedSamples)&&(identical(other.etaSeconds, _this.etaSeconds) || other.etaSeconds == _this.etaSeconds)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.extraArgs, _this.extraArgs) || other.extraArgs == _this.extraArgs)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.filenameTemplate, _this.filenameTemplate) || other.filenameTemplate == _this.filenameTemplate)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.companionTaskId, _this.companionTaskId) || other.companionTaskId == _this.companionTaskId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadTask;
  return Object.hashAll([runtimeType,_this.id,_this.url,_this.title,_this.formatId,_this.formatLabel,_this.formatExtension,_this.formatTier,_this.status,_this.createdAt,_this.progress,_this.thumbnailUrl,_this.playlistId,_this.playlistTitle,_this.playlistIndex,_this.attempt,_this.bytesDownloaded,_this.totalBytes,_this.speedText,const DeepCollectionEquality().hash(_this.speedSamples),_this.etaSeconds,_this.filePath,_this.errorMessage,_this.extraArgs,_this.scheduledAt,_this.filenameTemplate,_this.config,_this.saved,_this.companionTaskId]);
}

@override
String toString() {
  final _this = this as DownloadTask;
  return 'DownloadTask(id: ${_this.id}, url: ${_this.url}, title: ${_this.title}, formatId: ${_this.formatId}, formatLabel: ${_this.formatLabel}, formatExtension: ${_this.formatExtension}, formatTier: ${_this.formatTier}, status: ${_this.status}, createdAt: ${_this.createdAt}, progress: ${_this.progress}, thumbnailUrl: ${_this.thumbnailUrl}, playlistId: ${_this.playlistId}, playlistTitle: ${_this.playlistTitle}, playlistIndex: ${_this.playlistIndex}, attempt: ${_this.attempt}, bytesDownloaded: ${_this.bytesDownloaded}, totalBytes: ${_this.totalBytes}, speedText: ${_this.speedText}, speedSamples: ${_this.speedSamples}, etaSeconds: ${_this.etaSeconds}, filePath: ${_this.filePath}, errorMessage: ${_this.errorMessage}, extraArgs: ${_this.extraArgs}, scheduledAt: ${_this.scheduledAt}, filenameTemplate: ${_this.filenameTemplate}, config: ${_this.config}, saved: ${_this.saved}, companionTaskId: ${_this.companionTaskId})';
}


}

/// @nodoc
abstract mixin class $DownloadTaskCopyWith<$Res>  {
  factory $DownloadTaskCopyWith(DownloadTask value, $Res Function(DownloadTask) _then) = _$DownloadTaskCopyWithImpl;
@useResult
$Res call({
 String id, String url, String title, String formatId, String? formatLabel, String? formatExtension, String? formatTier, DownloadStatus status, DateTime createdAt, double progress, String? thumbnailUrl, String? playlistId, String? playlistTitle, int? playlistIndex, int attempt, int? bytesDownloaded, int? totalBytes, String? speedText, List<double> speedSamples, double? etaSeconds, String? filePath, String? errorMessage, String extraArgs, DateTime? scheduledAt, String filenameTemplate, DownloadConfig? config, bool saved, String? companionTaskId
});


$DownloadConfigCopyWith<$Res>? get config;

}
/// @nodoc
class _$DownloadTaskCopyWithImpl<$Res>
    implements $DownloadTaskCopyWith<$Res> {
  _$DownloadTaskCopyWithImpl(this._self, this._then);

  final DownloadTask _self;
  final $Res Function(DownloadTask) _then;

/// Create a copy of DownloadTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,Object? title = null,Object? formatId = null,Object? formatLabel = freezed,Object? formatExtension = freezed,Object? formatTier = freezed,Object? status = null,Object? createdAt = null,Object? progress = null,Object? thumbnailUrl = freezed,Object? playlistId = freezed,Object? playlistTitle = freezed,Object? playlistIndex = freezed,Object? attempt = null,Object? bytesDownloaded = freezed,Object? totalBytes = freezed,Object? speedText = freezed,Object? speedSamples = null,Object? etaSeconds = freezed,Object? filePath = freezed,Object? errorMessage = freezed,Object? extraArgs = null,Object? scheduledAt = freezed,Object? filenameTemplate = null,Object? config = freezed,Object? saved = null,Object? companionTaskId = freezed,}) {
  return _then(DownloadTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,formatId: null == formatId ? _self.formatId : formatId // ignore: cast_nullable_to_non_nullable
as String,formatLabel: freezed == formatLabel ? _self.formatLabel : formatLabel // ignore: cast_nullable_to_non_nullable
as String?,formatExtension: freezed == formatExtension ? _self.formatExtension : formatExtension // ignore: cast_nullable_to_non_nullable
as String?,formatTier: freezed == formatTier ? _self.formatTier : formatTier // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DownloadStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as String?,playlistTitle: freezed == playlistTitle ? _self.playlistTitle : playlistTitle // ignore: cast_nullable_to_non_nullable
as String?,playlistIndex: freezed == playlistIndex ? _self.playlistIndex : playlistIndex // ignore: cast_nullable_to_non_nullable
as int?,attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,bytesDownloaded: freezed == bytesDownloaded ? _self.bytesDownloaded : bytesDownloaded // ignore: cast_nullable_to_non_nullable
as int?,totalBytes: freezed == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int?,speedText: freezed == speedText ? _self.speedText : speedText // ignore: cast_nullable_to_non_nullable
as String?,speedSamples: null == speedSamples ? _self.speedSamples : speedSamples // ignore: cast_nullable_to_non_nullable
as List<double>,etaSeconds: freezed == etaSeconds ? _self.etaSeconds : etaSeconds // ignore: cast_nullable_to_non_nullable
as double?,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,extraArgs: null == extraArgs ? _self.extraArgs : extraArgs // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,filenameTemplate: null == filenameTemplate ? _self.filenameTemplate : filenameTemplate // ignore: cast_nullable_to_non_nullable
as String,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as DownloadConfig?,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,companionTaskId: freezed == companionTaskId ? _self.companionTaskId : companionTaskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DownloadTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $DownloadConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloadTask].
extension DownloadTaskPatterns on DownloadTask {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadTask() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadTask value)  $default,){
final _that = this;
switch (_that) {
case _DownloadTask():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadTask value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadTask() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String url,  String title,  String formatId,  String? formatLabel,  String? formatExtension,  String? formatTier,  DownloadStatus status,  DateTime createdAt,  double progress,  String? thumbnailUrl,  String? playlistId,  String? playlistTitle,  int? playlistIndex,  int attempt,  int? bytesDownloaded,  int? totalBytes,  String? speedText,  List<double> speedSamples,  double? etaSeconds,  String? filePath,  String? errorMessage,  String extraArgs,  DateTime? scheduledAt,  String filenameTemplate,  DownloadConfig? config,  bool saved,  String? companionTaskId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadTask() when $default != null:
return $default(_that.id,_that.url,_that.title,_that.formatId,_that.formatLabel,_that.formatExtension,_that.formatTier,_that.status,_that.createdAt,_that.progress,_that.thumbnailUrl,_that.playlistId,_that.playlistTitle,_that.playlistIndex,_that.attempt,_that.bytesDownloaded,_that.totalBytes,_that.speedText,_that.speedSamples,_that.etaSeconds,_that.filePath,_that.errorMessage,_that.extraArgs,_that.scheduledAt,_that.filenameTemplate,_that.config,_that.saved,_that.companionTaskId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String url,  String title,  String formatId,  String? formatLabel,  String? formatExtension,  String? formatTier,  DownloadStatus status,  DateTime createdAt,  double progress,  String? thumbnailUrl,  String? playlistId,  String? playlistTitle,  int? playlistIndex,  int attempt,  int? bytesDownloaded,  int? totalBytes,  String? speedText,  List<double> speedSamples,  double? etaSeconds,  String? filePath,  String? errorMessage,  String extraArgs,  DateTime? scheduledAt,  String filenameTemplate,  DownloadConfig? config,  bool saved,  String? companionTaskId)  $default,) {final _that = this;
switch (_that) {
case _DownloadTask():
return $default(_that.id,_that.url,_that.title,_that.formatId,_that.formatLabel,_that.formatExtension,_that.formatTier,_that.status,_that.createdAt,_that.progress,_that.thumbnailUrl,_that.playlistId,_that.playlistTitle,_that.playlistIndex,_that.attempt,_that.bytesDownloaded,_that.totalBytes,_that.speedText,_that.speedSamples,_that.etaSeconds,_that.filePath,_that.errorMessage,_that.extraArgs,_that.scheduledAt,_that.filenameTemplate,_that.config,_that.saved,_that.companionTaskId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String url,  String title,  String formatId,  String? formatLabel,  String? formatExtension,  String? formatTier,  DownloadStatus status,  DateTime createdAt,  double progress,  String? thumbnailUrl,  String? playlistId,  String? playlistTitle,  int? playlistIndex,  int attempt,  int? bytesDownloaded,  int? totalBytes,  String? speedText,  List<double> speedSamples,  double? etaSeconds,  String? filePath,  String? errorMessage,  String extraArgs,  DateTime? scheduledAt,  String filenameTemplate,  DownloadConfig? config,  bool saved,  String? companionTaskId)?  $default,) {final _that = this;
switch (_that) {
case _DownloadTask() when $default != null:
return $default(_that.id,_that.url,_that.title,_that.formatId,_that.formatLabel,_that.formatExtension,_that.formatTier,_that.status,_that.createdAt,_that.progress,_that.thumbnailUrl,_that.playlistId,_that.playlistTitle,_that.playlistIndex,_that.attempt,_that.bytesDownloaded,_that.totalBytes,_that.speedText,_that.speedSamples,_that.etaSeconds,_that.filePath,_that.errorMessage,_that.extraArgs,_that.scheduledAt,_that.filenameTemplate,_that.config,_that.saved,_that.companionTaskId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadTask implements DownloadTask {
  const _DownloadTask({required this.id, required this.url, required this.title, required this.formatId, this.formatLabel, this.formatExtension, this.formatTier, required this.status, required this.createdAt, this.progress = 0.0, this.thumbnailUrl, this.playlistId, this.playlistTitle, this.playlistIndex, this.attempt = 0, this.bytesDownloaded, this.totalBytes, this.speedText,  List<double> speedSamples = const <double>[], this.etaSeconds, this.filePath, this.errorMessage, this.extraArgs = '', this.scheduledAt, this.filenameTemplate = '', this.config, this.saved = false, this.companionTaskId}): _speedSamples = speedSamples;
  factory _DownloadTask.fromJson(Map<String, dynamic> json) => _$DownloadTaskFromJson(json);

@override final  String id;
@override final  String url;
@override final  String title;
@override final  String formatId;
@override final  String? formatLabel;
@override final  String? formatExtension;
@override final  String? formatTier;
@override final  DownloadStatus status;
@override final  DateTime createdAt;
@override@JsonKey() final  double progress;
@override final  String? thumbnailUrl;
@override final  String? playlistId;
@override final  String? playlistTitle;
@override final  int? playlistIndex;
/// Number of automatic retry attempts already made.
@override@JsonKey() final  int attempt;
@override final  int? bytesDownloaded;
@override final  int? totalBytes;
@override final  String? speedText;
/// Recent download speed samples in bytes/second for a trend sparkline.
/// Capped at 60 samples.
 final  List<double> _speedSamples;
/// Recent download speed samples in bytes/second for a trend sparkline.
/// Capped at 60 samples.
@override@JsonKey() List<double> get speedSamples {
  if (_speedSamples is EqualUnmodifiableListView) return _speedSamples;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_speedSamples);
}

@override final  double? etaSeconds;
@override final  String? filePath;
@override final  String? errorMessage;
/// Extra yt-dlp arguments from the format picker (Phase 1).
@override@JsonKey() final  String extraArgs;
/// Scheduled start time (Phase 1 - scheduling feature).
@override final  DateTime? scheduledAt;
/// Filename template override (Phase 1 - filename template feature).
@override@JsonKey() final  String filenameTemplate;
/// Full per-download configuration snapshot. Null for legacy tasks.
@override final  DownloadConfig? config;
/// Saved for later (ytdlnis "Saved Downloads").
@override@JsonKey() final  bool saved;
/// Related download created by "also download as audio".
@override final  String? companionTaskId;

/// Create a copy of DownloadTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadTaskCopyWith<_DownloadTask> get copyWith => __$DownloadTaskCopyWithImpl<_DownloadTask>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadTaskToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadTask&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.title, title) || other.title == title)&&(identical(other.formatId, formatId) || other.formatId == formatId)&&(identical(other.formatLabel, formatLabel) || other.formatLabel == formatLabel)&&(identical(other.formatExtension, formatExtension) || other.formatExtension == formatExtension)&&(identical(other.formatTier, formatTier) || other.formatTier == formatTier)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.playlistTitle, playlistTitle) || other.playlistTitle == playlistTitle)&&(identical(other.playlistIndex, playlistIndex) || other.playlistIndex == playlistIndex)&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.bytesDownloaded, bytesDownloaded) || other.bytesDownloaded == bytesDownloaded)&&(identical(other.totalBytes, totalBytes) || other.totalBytes == totalBytes)&&(identical(other.speedText, speedText) || other.speedText == speedText)&&const DeepCollectionEquality().equals(other.speedSamples, _speedSamples)&&(identical(other.etaSeconds, etaSeconds) || other.etaSeconds == etaSeconds)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.extraArgs, extraArgs) || other.extraArgs == extraArgs)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.filenameTemplate, filenameTemplate) || other.filenameTemplate == filenameTemplate)&&(identical(other.config, config) || other.config == config)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.companionTaskId, companionTaskId) || other.companionTaskId == companionTaskId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,url,title,formatId,formatLabel,formatExtension,formatTier,status,createdAt,progress,thumbnailUrl,playlistId,playlistTitle,playlistIndex,attempt,bytesDownloaded,totalBytes,speedText,const DeepCollectionEquality().hash(_speedSamples),etaSeconds,filePath,errorMessage,extraArgs,scheduledAt,filenameTemplate,config,saved,companionTaskId]);
}

@override
String toString() {
    return 'DownloadTask(id: $id, url: $url, title: $title, formatId: $formatId, formatLabel: $formatLabel, formatExtension: $formatExtension, formatTier: $formatTier, status: $status, createdAt: $createdAt, progress: $progress, thumbnailUrl: $thumbnailUrl, playlistId: $playlistId, playlistTitle: $playlistTitle, playlistIndex: $playlistIndex, attempt: $attempt, bytesDownloaded: $bytesDownloaded, totalBytes: $totalBytes, speedText: $speedText, speedSamples: $speedSamples, etaSeconds: $etaSeconds, filePath: $filePath, errorMessage: $errorMessage, extraArgs: $extraArgs, scheduledAt: $scheduledAt, filenameTemplate: $filenameTemplate, config: $config, saved: $saved, companionTaskId: $companionTaskId)';
}


}

/// @nodoc
abstract mixin class _$DownloadTaskCopyWith<$Res> implements $DownloadTaskCopyWith<$Res> {
  factory _$DownloadTaskCopyWith(_DownloadTask value, $Res Function(_DownloadTask) _then) = __$DownloadTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String url, String title, String formatId, String? formatLabel, String? formatExtension, String? formatTier, DownloadStatus status, DateTime createdAt, double progress, String? thumbnailUrl, String? playlistId, String? playlistTitle, int? playlistIndex, int attempt, int? bytesDownloaded, int? totalBytes, String? speedText, List<double> speedSamples, double? etaSeconds, String? filePath, String? errorMessage, String extraArgs, DateTime? scheduledAt, String filenameTemplate, DownloadConfig? config, bool saved, String? companionTaskId
});


@override $DownloadConfigCopyWith<$Res>? get config;

}
/// @nodoc
class __$DownloadTaskCopyWithImpl<$Res>
    implements _$DownloadTaskCopyWith<$Res> {
  __$DownloadTaskCopyWithImpl(this._self, this._then);

  final _DownloadTask _self;
  final $Res Function(_DownloadTask) _then;

/// Create a copy of DownloadTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,Object? title = null,Object? formatId = null,Object? formatLabel = freezed,Object? formatExtension = freezed,Object? formatTier = freezed,Object? status = null,Object? createdAt = null,Object? progress = null,Object? thumbnailUrl = freezed,Object? playlistId = freezed,Object? playlistTitle = freezed,Object? playlistIndex = freezed,Object? attempt = null,Object? bytesDownloaded = freezed,Object? totalBytes = freezed,Object? speedText = freezed,Object? speedSamples = null,Object? etaSeconds = freezed,Object? filePath = freezed,Object? errorMessage = freezed,Object? extraArgs = null,Object? scheduledAt = freezed,Object? filenameTemplate = null,Object? config = freezed,Object? saved = null,Object? companionTaskId = freezed,}) {
  return _then(_DownloadTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,formatId: null == formatId ? _self.formatId : formatId // ignore: cast_nullable_to_non_nullable
as String,formatLabel: freezed == formatLabel ? _self.formatLabel : formatLabel // ignore: cast_nullable_to_non_nullable
as String?,formatExtension: freezed == formatExtension ? _self.formatExtension : formatExtension // ignore: cast_nullable_to_non_nullable
as String?,formatTier: freezed == formatTier ? _self.formatTier : formatTier // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DownloadStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as String?,playlistTitle: freezed == playlistTitle ? _self.playlistTitle : playlistTitle // ignore: cast_nullable_to_non_nullable
as String?,playlistIndex: freezed == playlistIndex ? _self.playlistIndex : playlistIndex // ignore: cast_nullable_to_non_nullable
as int?,attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,bytesDownloaded: freezed == bytesDownloaded ? _self.bytesDownloaded : bytesDownloaded // ignore: cast_nullable_to_non_nullable
as int?,totalBytes: freezed == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int?,speedText: freezed == speedText ? _self.speedText : speedText // ignore: cast_nullable_to_non_nullable
as String?,speedSamples: null == speedSamples ? _self._speedSamples : speedSamples // ignore: cast_nullable_to_non_nullable
as List<double>,etaSeconds: freezed == etaSeconds ? _self.etaSeconds : etaSeconds // ignore: cast_nullable_to_non_nullable
as double?,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,extraArgs: null == extraArgs ? _self.extraArgs : extraArgs // ignore: cast_nullable_to_non_nullable
as String,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,filenameTemplate: null == filenameTemplate ? _self.filenameTemplate : filenameTemplate // ignore: cast_nullable_to_non_nullable
as String,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as DownloadConfig?,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,companionTaskId: freezed == companionTaskId ? _self.companionTaskId : companionTaskId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DownloadTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $DownloadConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc
mixin _$DownloadProgress {

 String get taskId; double get progress; int? get bytesDownloaded; int? get totalBytes; String? get speedText; double? get etaSeconds; bool get isFinished; String? get filePath;
/// Create a copy of DownloadProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadProgressCopyWith<DownloadProgress> get copyWith => _$DownloadProgressCopyWithImpl<DownloadProgress>(this as DownloadProgress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DownloadProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadProgress&&(identical(other.taskId, _this.taskId) || other.taskId == _this.taskId)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.bytesDownloaded, _this.bytesDownloaded) || other.bytesDownloaded == _this.bytesDownloaded)&&(identical(other.totalBytes, _this.totalBytes) || other.totalBytes == _this.totalBytes)&&(identical(other.speedText, _this.speedText) || other.speedText == _this.speedText)&&(identical(other.etaSeconds, _this.etaSeconds) || other.etaSeconds == _this.etaSeconds)&&(identical(other.isFinished, _this.isFinished) || other.isFinished == _this.isFinished)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath));
}


@override
int get hashCode {
  final _this = this as DownloadProgress;
  return Object.hash(runtimeType,_this.taskId,_this.progress,_this.bytesDownloaded,_this.totalBytes,_this.speedText,_this.etaSeconds,_this.isFinished,_this.filePath);
}

@override
String toString() {
  final _this = this as DownloadProgress;
  return 'DownloadProgress(taskId: ${_this.taskId}, progress: ${_this.progress}, bytesDownloaded: ${_this.bytesDownloaded}, totalBytes: ${_this.totalBytes}, speedText: ${_this.speedText}, etaSeconds: ${_this.etaSeconds}, isFinished: ${_this.isFinished}, filePath: ${_this.filePath})';
}


}

/// @nodoc
abstract mixin class $DownloadProgressCopyWith<$Res>  {
  factory $DownloadProgressCopyWith(DownloadProgress value, $Res Function(DownloadProgress) _then) = _$DownloadProgressCopyWithImpl;
@useResult
$Res call({
 String taskId, double progress, int? bytesDownloaded, int? totalBytes, String? speedText, double? etaSeconds, bool isFinished, String? filePath
});




}
/// @nodoc
class _$DownloadProgressCopyWithImpl<$Res>
    implements $DownloadProgressCopyWith<$Res> {
  _$DownloadProgressCopyWithImpl(this._self, this._then);

  final DownloadProgress _self;
  final $Res Function(DownloadProgress) _then;

/// Create a copy of DownloadProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? progress = null,Object? bytesDownloaded = freezed,Object? totalBytes = freezed,Object? speedText = freezed,Object? etaSeconds = freezed,Object? isFinished = null,Object? filePath = freezed,}) {
  return _then(DownloadProgress(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,bytesDownloaded: freezed == bytesDownloaded ? _self.bytesDownloaded : bytesDownloaded // ignore: cast_nullable_to_non_nullable
as int?,totalBytes: freezed == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int?,speedText: freezed == speedText ? _self.speedText : speedText // ignore: cast_nullable_to_non_nullable
as String?,etaSeconds: freezed == etaSeconds ? _self.etaSeconds : etaSeconds // ignore: cast_nullable_to_non_nullable
as double?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadProgress].
extension DownloadProgressPatterns on DownloadProgress {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadProgress() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadProgress value)  $default,){
final _that = this;
switch (_that) {
case _DownloadProgress():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadProgress value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadProgress() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  double progress,  int? bytesDownloaded,  int? totalBytes,  String? speedText,  double? etaSeconds,  bool isFinished,  String? filePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadProgress() when $default != null:
return $default(_that.taskId,_that.progress,_that.bytesDownloaded,_that.totalBytes,_that.speedText,_that.etaSeconds,_that.isFinished,_that.filePath);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  double progress,  int? bytesDownloaded,  int? totalBytes,  String? speedText,  double? etaSeconds,  bool isFinished,  String? filePath)  $default,) {final _that = this;
switch (_that) {
case _DownloadProgress():
return $default(_that.taskId,_that.progress,_that.bytesDownloaded,_that.totalBytes,_that.speedText,_that.etaSeconds,_that.isFinished,_that.filePath);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  double progress,  int? bytesDownloaded,  int? totalBytes,  String? speedText,  double? etaSeconds,  bool isFinished,  String? filePath)?  $default,) {final _that = this;
switch (_that) {
case _DownloadProgress() when $default != null:
return $default(_that.taskId,_that.progress,_that.bytesDownloaded,_that.totalBytes,_that.speedText,_that.etaSeconds,_that.isFinished,_that.filePath);case _:
  return null;

}
}

}

/// @nodoc


class _DownloadProgress implements DownloadProgress {
  const _DownloadProgress({required this.taskId, required this.progress, this.bytesDownloaded, this.totalBytes, this.speedText, this.etaSeconds, this.isFinished = false, this.filePath});
  

@override final  String taskId;
@override final  double progress;
@override final  int? bytesDownloaded;
@override final  int? totalBytes;
@override final  String? speedText;
@override final  double? etaSeconds;
@override@JsonKey() final  bool isFinished;
@override final  String? filePath;

/// Create a copy of DownloadProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadProgressCopyWith<_DownloadProgress> get copyWith => __$DownloadProgressCopyWithImpl<_DownloadProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadProgress&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.bytesDownloaded, bytesDownloaded) || other.bytesDownloaded == bytesDownloaded)&&(identical(other.totalBytes, totalBytes) || other.totalBytes == totalBytes)&&(identical(other.speedText, speedText) || other.speedText == speedText)&&(identical(other.etaSeconds, etaSeconds) || other.etaSeconds == etaSeconds)&&(identical(other.isFinished, isFinished) || other.isFinished == isFinished)&&(identical(other.filePath, filePath) || other.filePath == filePath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,taskId,progress,bytesDownloaded,totalBytes,speedText,etaSeconds,isFinished,filePath);
}

@override
String toString() {
    return 'DownloadProgress(taskId: $taskId, progress: $progress, bytesDownloaded: $bytesDownloaded, totalBytes: $totalBytes, speedText: $speedText, etaSeconds: $etaSeconds, isFinished: $isFinished, filePath: $filePath)';
}


}

/// @nodoc
abstract mixin class _$DownloadProgressCopyWith<$Res> implements $DownloadProgressCopyWith<$Res> {
  factory _$DownloadProgressCopyWith(_DownloadProgress value, $Res Function(_DownloadProgress) _then) = __$DownloadProgressCopyWithImpl;
@override @useResult
$Res call({
 String taskId, double progress, int? bytesDownloaded, int? totalBytes, String? speedText, double? etaSeconds, bool isFinished, String? filePath
});




}
/// @nodoc
class __$DownloadProgressCopyWithImpl<$Res>
    implements _$DownloadProgressCopyWith<$Res> {
  __$DownloadProgressCopyWithImpl(this._self, this._then);

  final _DownloadProgress _self;
  final $Res Function(_DownloadProgress) _then;

/// Create a copy of DownloadProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? progress = null,Object? bytesDownloaded = freezed,Object? totalBytes = freezed,Object? speedText = freezed,Object? etaSeconds = freezed,Object? isFinished = null,Object? filePath = freezed,}) {
  return _then(_DownloadProgress(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,bytesDownloaded: freezed == bytesDownloaded ? _self.bytesDownloaded : bytesDownloaded // ignore: cast_nullable_to_non_nullable
as int?,totalBytes: freezed == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int?,speedText: freezed == speedText ? _self.speedText : speedText // ignore: cast_nullable_to_non_nullable
as String?,etaSeconds: freezed == etaSeconds ? _self.etaSeconds : etaSeconds // ignore: cast_nullable_to_non_nullable
as double?,isFinished: null == isFinished ? _self.isFinished : isFinished // ignore: cast_nullable_to_non_nullable
as bool,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
