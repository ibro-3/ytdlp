// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommandTemplate {

 String get id; String get label; String get args; int get createdAt; int get updatedAt;
/// Create a copy of CommandTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommandTemplateCopyWith<CommandTemplate> get copyWith => _$CommandTemplateCopyWithImpl<CommandTemplate>(this as CommandTemplate, _$identity);

  /// Serializes this CommandTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommandTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommandTemplate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.args, _this.args) || other.args == _this.args)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommandTemplate;
  return Object.hash(runtimeType,_this.id,_this.label,_this.args,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CommandTemplate;
  return 'CommandTemplate(id: ${_this.id}, label: ${_this.label}, args: ${_this.args}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CommandTemplateCopyWith<$Res>  {
  factory $CommandTemplateCopyWith(CommandTemplate value, $Res Function(CommandTemplate) _then) = _$CommandTemplateCopyWithImpl;
@useResult
$Res call({
 String id, String label, String args, int createdAt, int updatedAt
});




}
/// @nodoc
class _$CommandTemplateCopyWithImpl<$Res>
    implements $CommandTemplateCopyWith<$Res> {
  _$CommandTemplateCopyWithImpl(this._self, this._then);

  final CommandTemplate _self;
  final $Res Function(CommandTemplate) _then;

/// Create a copy of CommandTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? args = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(CommandTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,args: null == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CommandTemplate].
extension CommandTemplatePatterns on CommandTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommandTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommandTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommandTemplate value)  $default,){
final _that = this;
switch (_that) {
case _CommandTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommandTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _CommandTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String args,  int createdAt,  int updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommandTemplate() when $default != null:
return $default(_that.id,_that.label,_that.args,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String args,  int createdAt,  int updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CommandTemplate():
return $default(_that.id,_that.label,_that.args,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String args,  int createdAt,  int updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CommandTemplate() when $default != null:
return $default(_that.id,_that.label,_that.args,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommandTemplate implements CommandTemplate {
  const _CommandTemplate({this.id = '', this.label = '', this.args = '', required this.createdAt, required this.updatedAt});
  factory _CommandTemplate.fromJson(Map<String, dynamic> json) => _$CommandTemplateFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  String label;
@override@JsonKey() final  String args;
@override final  int createdAt;
@override final  int updatedAt;

/// Create a copy of CommandTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommandTemplateCopyWith<_CommandTemplate> get copyWith => __$CommandTemplateCopyWithImpl<_CommandTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommandTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommandTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.args, args) || other.args == args)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,args,createdAt,updatedAt);
}

@override
String toString() {
    return 'CommandTemplate(id: $id, label: $label, args: $args, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CommandTemplateCopyWith<$Res> implements $CommandTemplateCopyWith<$Res> {
  factory _$CommandTemplateCopyWith(_CommandTemplate value, $Res Function(_CommandTemplate) _then) = __$CommandTemplateCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String args, int createdAt, int updatedAt
});




}
/// @nodoc
class __$CommandTemplateCopyWithImpl<$Res>
    implements _$CommandTemplateCopyWith<$Res> {
  __$CommandTemplateCopyWithImpl(this._self, this._then);

  final _CommandTemplate _self;
  final $Res Function(_CommandTemplate) _then;

/// Create a copy of CommandTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? args = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_CommandTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,args: null == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ProcessingSettings {

 bool get embedMetadata; bool get writeDescription; bool get writeInfoJson; bool get splitChapters; bool get mtime; bool get embedSubs; bool get writeSubs; bool get writeAutoSubs; String get subLangs; String get subFormat; bool get embedThumbnail; bool get writeThumbnail; String get thumbnailFormat; bool get addChapters; String get downloadSections; bool get forceKeyframesAtCuts; String get crop; bool get liveFromStart; bool get waitForVideo; int get waitForVideoMinutes; int get waitForVideoMaxMinutes; bool get sponsorBlock; String get sponsorBlockCategories; String get sponsorBlockApi; String get audioFormat; int get audioBitrate; String get videoFormat; String get container; bool get remuxOnly; bool get alsoDownloadAudio;
/// Create a copy of ProcessingSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProcessingSettingsCopyWith<ProcessingSettings> get copyWith => _$ProcessingSettingsCopyWithImpl<ProcessingSettings>(this as ProcessingSettings, _$identity);

  /// Serializes this ProcessingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProcessingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProcessingSettings&&(identical(other.embedMetadata, _this.embedMetadata) || other.embedMetadata == _this.embedMetadata)&&(identical(other.writeDescription, _this.writeDescription) || other.writeDescription == _this.writeDescription)&&(identical(other.writeInfoJson, _this.writeInfoJson) || other.writeInfoJson == _this.writeInfoJson)&&(identical(other.splitChapters, _this.splitChapters) || other.splitChapters == _this.splitChapters)&&(identical(other.mtime, _this.mtime) || other.mtime == _this.mtime)&&(identical(other.embedSubs, _this.embedSubs) || other.embedSubs == _this.embedSubs)&&(identical(other.writeSubs, _this.writeSubs) || other.writeSubs == _this.writeSubs)&&(identical(other.writeAutoSubs, _this.writeAutoSubs) || other.writeAutoSubs == _this.writeAutoSubs)&&(identical(other.subLangs, _this.subLangs) || other.subLangs == _this.subLangs)&&(identical(other.subFormat, _this.subFormat) || other.subFormat == _this.subFormat)&&(identical(other.embedThumbnail, _this.embedThumbnail) || other.embedThumbnail == _this.embedThumbnail)&&(identical(other.writeThumbnail, _this.writeThumbnail) || other.writeThumbnail == _this.writeThumbnail)&&(identical(other.thumbnailFormat, _this.thumbnailFormat) || other.thumbnailFormat == _this.thumbnailFormat)&&(identical(other.addChapters, _this.addChapters) || other.addChapters == _this.addChapters)&&(identical(other.downloadSections, _this.downloadSections) || other.downloadSections == _this.downloadSections)&&(identical(other.forceKeyframesAtCuts, _this.forceKeyframesAtCuts) || other.forceKeyframesAtCuts == _this.forceKeyframesAtCuts)&&(identical(other.crop, _this.crop) || other.crop == _this.crop)&&(identical(other.liveFromStart, _this.liveFromStart) || other.liveFromStart == _this.liveFromStart)&&(identical(other.waitForVideo, _this.waitForVideo) || other.waitForVideo == _this.waitForVideo)&&(identical(other.waitForVideoMinutes, _this.waitForVideoMinutes) || other.waitForVideoMinutes == _this.waitForVideoMinutes)&&(identical(other.waitForVideoMaxMinutes, _this.waitForVideoMaxMinutes) || other.waitForVideoMaxMinutes == _this.waitForVideoMaxMinutes)&&(identical(other.sponsorBlock, _this.sponsorBlock) || other.sponsorBlock == _this.sponsorBlock)&&(identical(other.sponsorBlockCategories, _this.sponsorBlockCategories) || other.sponsorBlockCategories == _this.sponsorBlockCategories)&&(identical(other.sponsorBlockApi, _this.sponsorBlockApi) || other.sponsorBlockApi == _this.sponsorBlockApi)&&(identical(other.audioFormat, _this.audioFormat) || other.audioFormat == _this.audioFormat)&&(identical(other.audioBitrate, _this.audioBitrate) || other.audioBitrate == _this.audioBitrate)&&(identical(other.videoFormat, _this.videoFormat) || other.videoFormat == _this.videoFormat)&&(identical(other.container, _this.container) || other.container == _this.container)&&(identical(other.remuxOnly, _this.remuxOnly) || other.remuxOnly == _this.remuxOnly)&&(identical(other.alsoDownloadAudio, _this.alsoDownloadAudio) || other.alsoDownloadAudio == _this.alsoDownloadAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProcessingSettings;
  return Object.hashAll([runtimeType,_this.embedMetadata,_this.writeDescription,_this.writeInfoJson,_this.splitChapters,_this.mtime,_this.embedSubs,_this.writeSubs,_this.writeAutoSubs,_this.subLangs,_this.subFormat,_this.embedThumbnail,_this.writeThumbnail,_this.thumbnailFormat,_this.addChapters,_this.downloadSections,_this.forceKeyframesAtCuts,_this.crop,_this.liveFromStart,_this.waitForVideo,_this.waitForVideoMinutes,_this.waitForVideoMaxMinutes,_this.sponsorBlock,_this.sponsorBlockCategories,_this.sponsorBlockApi,_this.audioFormat,_this.audioBitrate,_this.videoFormat,_this.container,_this.remuxOnly,_this.alsoDownloadAudio]);
}

@override
String toString() {
  final _this = this as ProcessingSettings;
  return 'ProcessingSettings(embedMetadata: ${_this.embedMetadata}, writeDescription: ${_this.writeDescription}, writeInfoJson: ${_this.writeInfoJson}, splitChapters: ${_this.splitChapters}, mtime: ${_this.mtime}, embedSubs: ${_this.embedSubs}, writeSubs: ${_this.writeSubs}, writeAutoSubs: ${_this.writeAutoSubs}, subLangs: ${_this.subLangs}, subFormat: ${_this.subFormat}, embedThumbnail: ${_this.embedThumbnail}, writeThumbnail: ${_this.writeThumbnail}, thumbnailFormat: ${_this.thumbnailFormat}, addChapters: ${_this.addChapters}, downloadSections: ${_this.downloadSections}, forceKeyframesAtCuts: ${_this.forceKeyframesAtCuts}, crop: ${_this.crop}, liveFromStart: ${_this.liveFromStart}, waitForVideo: ${_this.waitForVideo}, waitForVideoMinutes: ${_this.waitForVideoMinutes}, waitForVideoMaxMinutes: ${_this.waitForVideoMaxMinutes}, sponsorBlock: ${_this.sponsorBlock}, sponsorBlockCategories: ${_this.sponsorBlockCategories}, sponsorBlockApi: ${_this.sponsorBlockApi}, audioFormat: ${_this.audioFormat}, audioBitrate: ${_this.audioBitrate}, videoFormat: ${_this.videoFormat}, container: ${_this.container}, remuxOnly: ${_this.remuxOnly}, alsoDownloadAudio: ${_this.alsoDownloadAudio})';
}


}

/// @nodoc
abstract mixin class $ProcessingSettingsCopyWith<$Res>  {
  factory $ProcessingSettingsCopyWith(ProcessingSettings value, $Res Function(ProcessingSettings) _then) = _$ProcessingSettingsCopyWithImpl;
@useResult
$Res call({
 bool embedMetadata, bool writeDescription, bool writeInfoJson, bool splitChapters, bool mtime, bool embedSubs, bool writeSubs, bool writeAutoSubs, String subLangs, String subFormat, bool embedThumbnail, bool writeThumbnail, String thumbnailFormat, bool addChapters, String downloadSections, bool forceKeyframesAtCuts, String crop, bool liveFromStart, bool waitForVideo, int waitForVideoMinutes, int waitForVideoMaxMinutes, bool sponsorBlock, String sponsorBlockCategories, String sponsorBlockApi, String audioFormat, int audioBitrate, String videoFormat, String container, bool remuxOnly, bool alsoDownloadAudio
});




}
/// @nodoc
class _$ProcessingSettingsCopyWithImpl<$Res>
    implements $ProcessingSettingsCopyWith<$Res> {
  _$ProcessingSettingsCopyWithImpl(this._self, this._then);

  final ProcessingSettings _self;
  final $Res Function(ProcessingSettings) _then;

/// Create a copy of ProcessingSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? embedMetadata = null,Object? writeDescription = null,Object? writeInfoJson = null,Object? splitChapters = null,Object? mtime = null,Object? embedSubs = null,Object? writeSubs = null,Object? writeAutoSubs = null,Object? subLangs = null,Object? subFormat = null,Object? embedThumbnail = null,Object? writeThumbnail = null,Object? thumbnailFormat = null,Object? addChapters = null,Object? downloadSections = null,Object? forceKeyframesAtCuts = null,Object? crop = null,Object? liveFromStart = null,Object? waitForVideo = null,Object? waitForVideoMinutes = null,Object? waitForVideoMaxMinutes = null,Object? sponsorBlock = null,Object? sponsorBlockCategories = null,Object? sponsorBlockApi = null,Object? audioFormat = null,Object? audioBitrate = null,Object? videoFormat = null,Object? container = null,Object? remuxOnly = null,Object? alsoDownloadAudio = null,}) {
  return _then(ProcessingSettings(
embedMetadata: null == embedMetadata ? _self.embedMetadata : embedMetadata // ignore: cast_nullable_to_non_nullable
as bool,writeDescription: null == writeDescription ? _self.writeDescription : writeDescription // ignore: cast_nullable_to_non_nullable
as bool,writeInfoJson: null == writeInfoJson ? _self.writeInfoJson : writeInfoJson // ignore: cast_nullable_to_non_nullable
as bool,splitChapters: null == splitChapters ? _self.splitChapters : splitChapters // ignore: cast_nullable_to_non_nullable
as bool,mtime: null == mtime ? _self.mtime : mtime // ignore: cast_nullable_to_non_nullable
as bool,embedSubs: null == embedSubs ? _self.embedSubs : embedSubs // ignore: cast_nullable_to_non_nullable
as bool,writeSubs: null == writeSubs ? _self.writeSubs : writeSubs // ignore: cast_nullable_to_non_nullable
as bool,writeAutoSubs: null == writeAutoSubs ? _self.writeAutoSubs : writeAutoSubs // ignore: cast_nullable_to_non_nullable
as bool,subLangs: null == subLangs ? _self.subLangs : subLangs // ignore: cast_nullable_to_non_nullable
as String,subFormat: null == subFormat ? _self.subFormat : subFormat // ignore: cast_nullable_to_non_nullable
as String,embedThumbnail: null == embedThumbnail ? _self.embedThumbnail : embedThumbnail // ignore: cast_nullable_to_non_nullable
as bool,writeThumbnail: null == writeThumbnail ? _self.writeThumbnail : writeThumbnail // ignore: cast_nullable_to_non_nullable
as bool,thumbnailFormat: null == thumbnailFormat ? _self.thumbnailFormat : thumbnailFormat // ignore: cast_nullable_to_non_nullable
as String,addChapters: null == addChapters ? _self.addChapters : addChapters // ignore: cast_nullable_to_non_nullable
as bool,downloadSections: null == downloadSections ? _self.downloadSections : downloadSections // ignore: cast_nullable_to_non_nullable
as String,forceKeyframesAtCuts: null == forceKeyframesAtCuts ? _self.forceKeyframesAtCuts : forceKeyframesAtCuts // ignore: cast_nullable_to_non_nullable
as bool,crop: null == crop ? _self.crop : crop // ignore: cast_nullable_to_non_nullable
as String,liveFromStart: null == liveFromStart ? _self.liveFromStart : liveFromStart // ignore: cast_nullable_to_non_nullable
as bool,waitForVideo: null == waitForVideo ? _self.waitForVideo : waitForVideo // ignore: cast_nullable_to_non_nullable
as bool,waitForVideoMinutes: null == waitForVideoMinutes ? _self.waitForVideoMinutes : waitForVideoMinutes // ignore: cast_nullable_to_non_nullable
as int,waitForVideoMaxMinutes: null == waitForVideoMaxMinutes ? _self.waitForVideoMaxMinutes : waitForVideoMaxMinutes // ignore: cast_nullable_to_non_nullable
as int,sponsorBlock: null == sponsorBlock ? _self.sponsorBlock : sponsorBlock // ignore: cast_nullable_to_non_nullable
as bool,sponsorBlockCategories: null == sponsorBlockCategories ? _self.sponsorBlockCategories : sponsorBlockCategories // ignore: cast_nullable_to_non_nullable
as String,sponsorBlockApi: null == sponsorBlockApi ? _self.sponsorBlockApi : sponsorBlockApi // ignore: cast_nullable_to_non_nullable
as String,audioFormat: null == audioFormat ? _self.audioFormat : audioFormat // ignore: cast_nullable_to_non_nullable
as String,audioBitrate: null == audioBitrate ? _self.audioBitrate : audioBitrate // ignore: cast_nullable_to_non_nullable
as int,videoFormat: null == videoFormat ? _self.videoFormat : videoFormat // ignore: cast_nullable_to_non_nullable
as String,container: null == container ? _self.container : container // ignore: cast_nullable_to_non_nullable
as String,remuxOnly: null == remuxOnly ? _self.remuxOnly : remuxOnly // ignore: cast_nullable_to_non_nullable
as bool,alsoDownloadAudio: null == alsoDownloadAudio ? _self.alsoDownloadAudio : alsoDownloadAudio // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProcessingSettings].
extension ProcessingSettingsPatterns on ProcessingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProcessingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProcessingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProcessingSettings value)  $default,){
final _that = this;
switch (_that) {
case _ProcessingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProcessingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ProcessingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool embedMetadata,  bool writeDescription,  bool writeInfoJson,  bool splitChapters,  bool mtime,  bool embedSubs,  bool writeSubs,  bool writeAutoSubs,  String subLangs,  String subFormat,  bool embedThumbnail,  bool writeThumbnail,  String thumbnailFormat,  bool addChapters,  String downloadSections,  bool forceKeyframesAtCuts,  String crop,  bool liveFromStart,  bool waitForVideo,  int waitForVideoMinutes,  int waitForVideoMaxMinutes,  bool sponsorBlock,  String sponsorBlockCategories,  String sponsorBlockApi,  String audioFormat,  int audioBitrate,  String videoFormat,  String container,  bool remuxOnly,  bool alsoDownloadAudio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProcessingSettings() when $default != null:
return $default(_that.embedMetadata,_that.writeDescription,_that.writeInfoJson,_that.splitChapters,_that.mtime,_that.embedSubs,_that.writeSubs,_that.writeAutoSubs,_that.subLangs,_that.subFormat,_that.embedThumbnail,_that.writeThumbnail,_that.thumbnailFormat,_that.addChapters,_that.downloadSections,_that.forceKeyframesAtCuts,_that.crop,_that.liveFromStart,_that.waitForVideo,_that.waitForVideoMinutes,_that.waitForVideoMaxMinutes,_that.sponsorBlock,_that.sponsorBlockCategories,_that.sponsorBlockApi,_that.audioFormat,_that.audioBitrate,_that.videoFormat,_that.container,_that.remuxOnly,_that.alsoDownloadAudio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool embedMetadata,  bool writeDescription,  bool writeInfoJson,  bool splitChapters,  bool mtime,  bool embedSubs,  bool writeSubs,  bool writeAutoSubs,  String subLangs,  String subFormat,  bool embedThumbnail,  bool writeThumbnail,  String thumbnailFormat,  bool addChapters,  String downloadSections,  bool forceKeyframesAtCuts,  String crop,  bool liveFromStart,  bool waitForVideo,  int waitForVideoMinutes,  int waitForVideoMaxMinutes,  bool sponsorBlock,  String sponsorBlockCategories,  String sponsorBlockApi,  String audioFormat,  int audioBitrate,  String videoFormat,  String container,  bool remuxOnly,  bool alsoDownloadAudio)  $default,) {final _that = this;
switch (_that) {
case _ProcessingSettings():
return $default(_that.embedMetadata,_that.writeDescription,_that.writeInfoJson,_that.splitChapters,_that.mtime,_that.embedSubs,_that.writeSubs,_that.writeAutoSubs,_that.subLangs,_that.subFormat,_that.embedThumbnail,_that.writeThumbnail,_that.thumbnailFormat,_that.addChapters,_that.downloadSections,_that.forceKeyframesAtCuts,_that.crop,_that.liveFromStart,_that.waitForVideo,_that.waitForVideoMinutes,_that.waitForVideoMaxMinutes,_that.sponsorBlock,_that.sponsorBlockCategories,_that.sponsorBlockApi,_that.audioFormat,_that.audioBitrate,_that.videoFormat,_that.container,_that.remuxOnly,_that.alsoDownloadAudio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool embedMetadata,  bool writeDescription,  bool writeInfoJson,  bool splitChapters,  bool mtime,  bool embedSubs,  bool writeSubs,  bool writeAutoSubs,  String subLangs,  String subFormat,  bool embedThumbnail,  bool writeThumbnail,  String thumbnailFormat,  bool addChapters,  String downloadSections,  bool forceKeyframesAtCuts,  String crop,  bool liveFromStart,  bool waitForVideo,  int waitForVideoMinutes,  int waitForVideoMaxMinutes,  bool sponsorBlock,  String sponsorBlockCategories,  String sponsorBlockApi,  String audioFormat,  int audioBitrate,  String videoFormat,  String container,  bool remuxOnly,  bool alsoDownloadAudio)?  $default,) {final _that = this;
switch (_that) {
case _ProcessingSettings() when $default != null:
return $default(_that.embedMetadata,_that.writeDescription,_that.writeInfoJson,_that.splitChapters,_that.mtime,_that.embedSubs,_that.writeSubs,_that.writeAutoSubs,_that.subLangs,_that.subFormat,_that.embedThumbnail,_that.writeThumbnail,_that.thumbnailFormat,_that.addChapters,_that.downloadSections,_that.forceKeyframesAtCuts,_that.crop,_that.liveFromStart,_that.waitForVideo,_that.waitForVideoMinutes,_that.waitForVideoMaxMinutes,_that.sponsorBlock,_that.sponsorBlockCategories,_that.sponsorBlockApi,_that.audioFormat,_that.audioBitrate,_that.videoFormat,_that.container,_that.remuxOnly,_that.alsoDownloadAudio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProcessingSettings implements ProcessingSettings {
  const _ProcessingSettings({this.embedMetadata = false, this.writeDescription = false, this.writeInfoJson = false, this.splitChapters = false, this.mtime = false, this.embedSubs = false, this.writeSubs = false, this.writeAutoSubs = false, this.subLangs = '', this.subFormat = 'vtt', this.embedThumbnail = false, this.writeThumbnail = false, this.thumbnailFormat = '', this.addChapters = false, this.downloadSections = '', this.forceKeyframesAtCuts = false, this.crop = '', this.liveFromStart = false, this.waitForVideo = false, this.waitForVideoMinutes = 5, this.waitForVideoMaxMinutes = 10, this.sponsorBlock = false, this.sponsorBlockCategories = '', this.sponsorBlockApi = '', this.audioFormat = '', this.audioBitrate = 0, this.videoFormat = '', this.container = '', this.remuxOnly = false, this.alsoDownloadAudio = false});
  factory _ProcessingSettings.fromJson(Map<String, dynamic> json) => _$ProcessingSettingsFromJson(json);

@override@JsonKey() final  bool embedMetadata;
@override@JsonKey() final  bool writeDescription;
@override@JsonKey() final  bool writeInfoJson;
@override@JsonKey() final  bool splitChapters;
@override@JsonKey() final  bool mtime;
@override@JsonKey() final  bool embedSubs;
@override@JsonKey() final  bool writeSubs;
@override@JsonKey() final  bool writeAutoSubs;
@override@JsonKey() final  String subLangs;
@override@JsonKey() final  String subFormat;
@override@JsonKey() final  bool embedThumbnail;
@override@JsonKey() final  bool writeThumbnail;
@override@JsonKey() final  String thumbnailFormat;
@override@JsonKey() final  bool addChapters;
@override@JsonKey() final  String downloadSections;
@override@JsonKey() final  bool forceKeyframesAtCuts;
@override@JsonKey() final  String crop;
@override@JsonKey() final  bool liveFromStart;
@override@JsonKey() final  bool waitForVideo;
@override@JsonKey() final  int waitForVideoMinutes;
@override@JsonKey() final  int waitForVideoMaxMinutes;
@override@JsonKey() final  bool sponsorBlock;
@override@JsonKey() final  String sponsorBlockCategories;
@override@JsonKey() final  String sponsorBlockApi;
@override@JsonKey() final  String audioFormat;
@override@JsonKey() final  int audioBitrate;
@override@JsonKey() final  String videoFormat;
@override@JsonKey() final  String container;
@override@JsonKey() final  bool remuxOnly;
@override@JsonKey() final  bool alsoDownloadAudio;

/// Create a copy of ProcessingSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProcessingSettingsCopyWith<_ProcessingSettings> get copyWith => __$ProcessingSettingsCopyWithImpl<_ProcessingSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProcessingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProcessingSettings&&(identical(other.embedMetadata, embedMetadata) || other.embedMetadata == embedMetadata)&&(identical(other.writeDescription, writeDescription) || other.writeDescription == writeDescription)&&(identical(other.writeInfoJson, writeInfoJson) || other.writeInfoJson == writeInfoJson)&&(identical(other.splitChapters, splitChapters) || other.splitChapters == splitChapters)&&(identical(other.mtime, mtime) || other.mtime == mtime)&&(identical(other.embedSubs, embedSubs) || other.embedSubs == embedSubs)&&(identical(other.writeSubs, writeSubs) || other.writeSubs == writeSubs)&&(identical(other.writeAutoSubs, writeAutoSubs) || other.writeAutoSubs == writeAutoSubs)&&(identical(other.subLangs, subLangs) || other.subLangs == subLangs)&&(identical(other.subFormat, subFormat) || other.subFormat == subFormat)&&(identical(other.embedThumbnail, embedThumbnail) || other.embedThumbnail == embedThumbnail)&&(identical(other.writeThumbnail, writeThumbnail) || other.writeThumbnail == writeThumbnail)&&(identical(other.thumbnailFormat, thumbnailFormat) || other.thumbnailFormat == thumbnailFormat)&&(identical(other.addChapters, addChapters) || other.addChapters == addChapters)&&(identical(other.downloadSections, downloadSections) || other.downloadSections == downloadSections)&&(identical(other.forceKeyframesAtCuts, forceKeyframesAtCuts) || other.forceKeyframesAtCuts == forceKeyframesAtCuts)&&(identical(other.crop, crop) || other.crop == crop)&&(identical(other.liveFromStart, liveFromStart) || other.liveFromStart == liveFromStart)&&(identical(other.waitForVideo, waitForVideo) || other.waitForVideo == waitForVideo)&&(identical(other.waitForVideoMinutes, waitForVideoMinutes) || other.waitForVideoMinutes == waitForVideoMinutes)&&(identical(other.waitForVideoMaxMinutes, waitForVideoMaxMinutes) || other.waitForVideoMaxMinutes == waitForVideoMaxMinutes)&&(identical(other.sponsorBlock, sponsorBlock) || other.sponsorBlock == sponsorBlock)&&(identical(other.sponsorBlockCategories, sponsorBlockCategories) || other.sponsorBlockCategories == sponsorBlockCategories)&&(identical(other.sponsorBlockApi, sponsorBlockApi) || other.sponsorBlockApi == sponsorBlockApi)&&(identical(other.audioFormat, audioFormat) || other.audioFormat == audioFormat)&&(identical(other.audioBitrate, audioBitrate) || other.audioBitrate == audioBitrate)&&(identical(other.videoFormat, videoFormat) || other.videoFormat == videoFormat)&&(identical(other.container, container) || other.container == container)&&(identical(other.remuxOnly, remuxOnly) || other.remuxOnly == remuxOnly)&&(identical(other.alsoDownloadAudio, alsoDownloadAudio) || other.alsoDownloadAudio == alsoDownloadAudio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,embedMetadata,writeDescription,writeInfoJson,splitChapters,mtime,embedSubs,writeSubs,writeAutoSubs,subLangs,subFormat,embedThumbnail,writeThumbnail,thumbnailFormat,addChapters,downloadSections,forceKeyframesAtCuts,crop,liveFromStart,waitForVideo,waitForVideoMinutes,waitForVideoMaxMinutes,sponsorBlock,sponsorBlockCategories,sponsorBlockApi,audioFormat,audioBitrate,videoFormat,container,remuxOnly,alsoDownloadAudio]);
}

@override
String toString() {
    return 'ProcessingSettings(embedMetadata: $embedMetadata, writeDescription: $writeDescription, writeInfoJson: $writeInfoJson, splitChapters: $splitChapters, mtime: $mtime, embedSubs: $embedSubs, writeSubs: $writeSubs, writeAutoSubs: $writeAutoSubs, subLangs: $subLangs, subFormat: $subFormat, embedThumbnail: $embedThumbnail, writeThumbnail: $writeThumbnail, thumbnailFormat: $thumbnailFormat, addChapters: $addChapters, downloadSections: $downloadSections, forceKeyframesAtCuts: $forceKeyframesAtCuts, crop: $crop, liveFromStart: $liveFromStart, waitForVideo: $waitForVideo, waitForVideoMinutes: $waitForVideoMinutes, waitForVideoMaxMinutes: $waitForVideoMaxMinutes, sponsorBlock: $sponsorBlock, sponsorBlockCategories: $sponsorBlockCategories, sponsorBlockApi: $sponsorBlockApi, audioFormat: $audioFormat, audioBitrate: $audioBitrate, videoFormat: $videoFormat, container: $container, remuxOnly: $remuxOnly, alsoDownloadAudio: $alsoDownloadAudio)';
}


}

/// @nodoc
abstract mixin class _$ProcessingSettingsCopyWith<$Res> implements $ProcessingSettingsCopyWith<$Res> {
  factory _$ProcessingSettingsCopyWith(_ProcessingSettings value, $Res Function(_ProcessingSettings) _then) = __$ProcessingSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool embedMetadata, bool writeDescription, bool writeInfoJson, bool splitChapters, bool mtime, bool embedSubs, bool writeSubs, bool writeAutoSubs, String subLangs, String subFormat, bool embedThumbnail, bool writeThumbnail, String thumbnailFormat, bool addChapters, String downloadSections, bool forceKeyframesAtCuts, String crop, bool liveFromStart, bool waitForVideo, int waitForVideoMinutes, int waitForVideoMaxMinutes, bool sponsorBlock, String sponsorBlockCategories, String sponsorBlockApi, String audioFormat, int audioBitrate, String videoFormat, String container, bool remuxOnly, bool alsoDownloadAudio
});




}
/// @nodoc
class __$ProcessingSettingsCopyWithImpl<$Res>
    implements _$ProcessingSettingsCopyWith<$Res> {
  __$ProcessingSettingsCopyWithImpl(this._self, this._then);

  final _ProcessingSettings _self;
  final $Res Function(_ProcessingSettings) _then;

/// Create a copy of ProcessingSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? embedMetadata = null,Object? writeDescription = null,Object? writeInfoJson = null,Object? splitChapters = null,Object? mtime = null,Object? embedSubs = null,Object? writeSubs = null,Object? writeAutoSubs = null,Object? subLangs = null,Object? subFormat = null,Object? embedThumbnail = null,Object? writeThumbnail = null,Object? thumbnailFormat = null,Object? addChapters = null,Object? downloadSections = null,Object? forceKeyframesAtCuts = null,Object? crop = null,Object? liveFromStart = null,Object? waitForVideo = null,Object? waitForVideoMinutes = null,Object? waitForVideoMaxMinutes = null,Object? sponsorBlock = null,Object? sponsorBlockCategories = null,Object? sponsorBlockApi = null,Object? audioFormat = null,Object? audioBitrate = null,Object? videoFormat = null,Object? container = null,Object? remuxOnly = null,Object? alsoDownloadAudio = null,}) {
  return _then(_ProcessingSettings(
embedMetadata: null == embedMetadata ? _self.embedMetadata : embedMetadata // ignore: cast_nullable_to_non_nullable
as bool,writeDescription: null == writeDescription ? _self.writeDescription : writeDescription // ignore: cast_nullable_to_non_nullable
as bool,writeInfoJson: null == writeInfoJson ? _self.writeInfoJson : writeInfoJson // ignore: cast_nullable_to_non_nullable
as bool,splitChapters: null == splitChapters ? _self.splitChapters : splitChapters // ignore: cast_nullable_to_non_nullable
as bool,mtime: null == mtime ? _self.mtime : mtime // ignore: cast_nullable_to_non_nullable
as bool,embedSubs: null == embedSubs ? _self.embedSubs : embedSubs // ignore: cast_nullable_to_non_nullable
as bool,writeSubs: null == writeSubs ? _self.writeSubs : writeSubs // ignore: cast_nullable_to_non_nullable
as bool,writeAutoSubs: null == writeAutoSubs ? _self.writeAutoSubs : writeAutoSubs // ignore: cast_nullable_to_non_nullable
as bool,subLangs: null == subLangs ? _self.subLangs : subLangs // ignore: cast_nullable_to_non_nullable
as String,subFormat: null == subFormat ? _self.subFormat : subFormat // ignore: cast_nullable_to_non_nullable
as String,embedThumbnail: null == embedThumbnail ? _self.embedThumbnail : embedThumbnail // ignore: cast_nullable_to_non_nullable
as bool,writeThumbnail: null == writeThumbnail ? _self.writeThumbnail : writeThumbnail // ignore: cast_nullable_to_non_nullable
as bool,thumbnailFormat: null == thumbnailFormat ? _self.thumbnailFormat : thumbnailFormat // ignore: cast_nullable_to_non_nullable
as String,addChapters: null == addChapters ? _self.addChapters : addChapters // ignore: cast_nullable_to_non_nullable
as bool,downloadSections: null == downloadSections ? _self.downloadSections : downloadSections // ignore: cast_nullable_to_non_nullable
as String,forceKeyframesAtCuts: null == forceKeyframesAtCuts ? _self.forceKeyframesAtCuts : forceKeyframesAtCuts // ignore: cast_nullable_to_non_nullable
as bool,crop: null == crop ? _self.crop : crop // ignore: cast_nullable_to_non_nullable
as String,liveFromStart: null == liveFromStart ? _self.liveFromStart : liveFromStart // ignore: cast_nullable_to_non_nullable
as bool,waitForVideo: null == waitForVideo ? _self.waitForVideo : waitForVideo // ignore: cast_nullable_to_non_nullable
as bool,waitForVideoMinutes: null == waitForVideoMinutes ? _self.waitForVideoMinutes : waitForVideoMinutes // ignore: cast_nullable_to_non_nullable
as int,waitForVideoMaxMinutes: null == waitForVideoMaxMinutes ? _self.waitForVideoMaxMinutes : waitForVideoMaxMinutes // ignore: cast_nullable_to_non_nullable
as int,sponsorBlock: null == sponsorBlock ? _self.sponsorBlock : sponsorBlock // ignore: cast_nullable_to_non_nullable
as bool,sponsorBlockCategories: null == sponsorBlockCategories ? _self.sponsorBlockCategories : sponsorBlockCategories // ignore: cast_nullable_to_non_nullable
as String,sponsorBlockApi: null == sponsorBlockApi ? _self.sponsorBlockApi : sponsorBlockApi // ignore: cast_nullable_to_non_nullable
as String,audioFormat: null == audioFormat ? _self.audioFormat : audioFormat // ignore: cast_nullable_to_non_nullable
as String,audioBitrate: null == audioBitrate ? _self.audioBitrate : audioBitrate // ignore: cast_nullable_to_non_nullable
as int,videoFormat: null == videoFormat ? _self.videoFormat : videoFormat // ignore: cast_nullable_to_non_nullable
as String,container: null == container ? _self.container : container // ignore: cast_nullable_to_non_nullable
as String,remuxOnly: null == remuxOnly ? _self.remuxOnly : remuxOnly // ignore: cast_nullable_to_non_nullable
as bool,alsoDownloadAudio: null == alsoDownloadAudio ? _self.alsoDownloadAudio : alsoDownloadAudio // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NetworkSettings {

 bool get useCookies; String get cookiesPath; String get cookiesFromBrowser; String get username; String get password; String get videoPassword; String get extractorArgs; String get proxy; String get userAgent; String get headers; String get limitRate; String get bufferSize; int get socketTimeout; int get concurrentFragments; int get sleepInterval; int get maxSleepInterval; int get maxDownloads; bool get forceIpv4; bool get geoBypass; String get matchFilters; String get playlistItems;
/// Create a copy of NetworkSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkSettingsCopyWith<NetworkSettings> get copyWith => _$NetworkSettingsCopyWithImpl<NetworkSettings>(this as NetworkSettings, _$identity);

  /// Serializes this NetworkSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NetworkSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkSettings&&(identical(other.useCookies, _this.useCookies) || other.useCookies == _this.useCookies)&&(identical(other.cookiesPath, _this.cookiesPath) || other.cookiesPath == _this.cookiesPath)&&(identical(other.cookiesFromBrowser, _this.cookiesFromBrowser) || other.cookiesFromBrowser == _this.cookiesFromBrowser)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.videoPassword, _this.videoPassword) || other.videoPassword == _this.videoPassword)&&(identical(other.extractorArgs, _this.extractorArgs) || other.extractorArgs == _this.extractorArgs)&&(identical(other.proxy, _this.proxy) || other.proxy == _this.proxy)&&(identical(other.userAgent, _this.userAgent) || other.userAgent == _this.userAgent)&&(identical(other.headers, _this.headers) || other.headers == _this.headers)&&(identical(other.limitRate, _this.limitRate) || other.limitRate == _this.limitRate)&&(identical(other.bufferSize, _this.bufferSize) || other.bufferSize == _this.bufferSize)&&(identical(other.socketTimeout, _this.socketTimeout) || other.socketTimeout == _this.socketTimeout)&&(identical(other.concurrentFragments, _this.concurrentFragments) || other.concurrentFragments == _this.concurrentFragments)&&(identical(other.sleepInterval, _this.sleepInterval) || other.sleepInterval == _this.sleepInterval)&&(identical(other.maxSleepInterval, _this.maxSleepInterval) || other.maxSleepInterval == _this.maxSleepInterval)&&(identical(other.maxDownloads, _this.maxDownloads) || other.maxDownloads == _this.maxDownloads)&&(identical(other.forceIpv4, _this.forceIpv4) || other.forceIpv4 == _this.forceIpv4)&&(identical(other.geoBypass, _this.geoBypass) || other.geoBypass == _this.geoBypass)&&(identical(other.matchFilters, _this.matchFilters) || other.matchFilters == _this.matchFilters)&&(identical(other.playlistItems, _this.playlistItems) || other.playlistItems == _this.playlistItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NetworkSettings;
  return Object.hashAll([runtimeType,_this.useCookies,_this.cookiesPath,_this.cookiesFromBrowser,_this.username,_this.password,_this.videoPassword,_this.extractorArgs,_this.proxy,_this.userAgent,_this.headers,_this.limitRate,_this.bufferSize,_this.socketTimeout,_this.concurrentFragments,_this.sleepInterval,_this.maxSleepInterval,_this.maxDownloads,_this.forceIpv4,_this.geoBypass,_this.matchFilters,_this.playlistItems]);
}

@override
String toString() {
  final _this = this as NetworkSettings;
  return 'NetworkSettings(useCookies: ${_this.useCookies}, cookiesPath: ${_this.cookiesPath}, cookiesFromBrowser: ${_this.cookiesFromBrowser}, username: ${_this.username}, password: ${_this.password}, videoPassword: ${_this.videoPassword}, extractorArgs: ${_this.extractorArgs}, proxy: ${_this.proxy}, userAgent: ${_this.userAgent}, headers: ${_this.headers}, limitRate: ${_this.limitRate}, bufferSize: ${_this.bufferSize}, socketTimeout: ${_this.socketTimeout}, concurrentFragments: ${_this.concurrentFragments}, sleepInterval: ${_this.sleepInterval}, maxSleepInterval: ${_this.maxSleepInterval}, maxDownloads: ${_this.maxDownloads}, forceIpv4: ${_this.forceIpv4}, geoBypass: ${_this.geoBypass}, matchFilters: ${_this.matchFilters}, playlistItems: ${_this.playlistItems})';
}


}

/// @nodoc
abstract mixin class $NetworkSettingsCopyWith<$Res>  {
  factory $NetworkSettingsCopyWith(NetworkSettings value, $Res Function(NetworkSettings) _then) = _$NetworkSettingsCopyWithImpl;
@useResult
$Res call({
 bool useCookies, String cookiesPath, String cookiesFromBrowser, String username, String password, String videoPassword, String extractorArgs, String proxy, String userAgent, String headers, String limitRate, String bufferSize, int socketTimeout, int concurrentFragments, int sleepInterval, int maxSleepInterval, int maxDownloads, bool forceIpv4, bool geoBypass, String matchFilters, String playlistItems
});




}
/// @nodoc
class _$NetworkSettingsCopyWithImpl<$Res>
    implements $NetworkSettingsCopyWith<$Res> {
  _$NetworkSettingsCopyWithImpl(this._self, this._then);

  final NetworkSettings _self;
  final $Res Function(NetworkSettings) _then;

/// Create a copy of NetworkSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? useCookies = null,Object? cookiesPath = null,Object? cookiesFromBrowser = null,Object? username = null,Object? password = null,Object? videoPassword = null,Object? extractorArgs = null,Object? proxy = null,Object? userAgent = null,Object? headers = null,Object? limitRate = null,Object? bufferSize = null,Object? socketTimeout = null,Object? concurrentFragments = null,Object? sleepInterval = null,Object? maxSleepInterval = null,Object? maxDownloads = null,Object? forceIpv4 = null,Object? geoBypass = null,Object? matchFilters = null,Object? playlistItems = null,}) {
  return _then(NetworkSettings(
useCookies: null == useCookies ? _self.useCookies : useCookies // ignore: cast_nullable_to_non_nullable
as bool,cookiesPath: null == cookiesPath ? _self.cookiesPath : cookiesPath // ignore: cast_nullable_to_non_nullable
as String,cookiesFromBrowser: null == cookiesFromBrowser ? _self.cookiesFromBrowser : cookiesFromBrowser // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,videoPassword: null == videoPassword ? _self.videoPassword : videoPassword // ignore: cast_nullable_to_non_nullable
as String,extractorArgs: null == extractorArgs ? _self.extractorArgs : extractorArgs // ignore: cast_nullable_to_non_nullable
as String,proxy: null == proxy ? _self.proxy : proxy // ignore: cast_nullable_to_non_nullable
as String,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as String,limitRate: null == limitRate ? _self.limitRate : limitRate // ignore: cast_nullable_to_non_nullable
as String,bufferSize: null == bufferSize ? _self.bufferSize : bufferSize // ignore: cast_nullable_to_non_nullable
as String,socketTimeout: null == socketTimeout ? _self.socketTimeout : socketTimeout // ignore: cast_nullable_to_non_nullable
as int,concurrentFragments: null == concurrentFragments ? _self.concurrentFragments : concurrentFragments // ignore: cast_nullable_to_non_nullable
as int,sleepInterval: null == sleepInterval ? _self.sleepInterval : sleepInterval // ignore: cast_nullable_to_non_nullable
as int,maxSleepInterval: null == maxSleepInterval ? _self.maxSleepInterval : maxSleepInterval // ignore: cast_nullable_to_non_nullable
as int,maxDownloads: null == maxDownloads ? _self.maxDownloads : maxDownloads // ignore: cast_nullable_to_non_nullable
as int,forceIpv4: null == forceIpv4 ? _self.forceIpv4 : forceIpv4 // ignore: cast_nullable_to_non_nullable
as bool,geoBypass: null == geoBypass ? _self.geoBypass : geoBypass // ignore: cast_nullable_to_non_nullable
as bool,matchFilters: null == matchFilters ? _self.matchFilters : matchFilters // ignore: cast_nullable_to_non_nullable
as String,playlistItems: null == playlistItems ? _self.playlistItems : playlistItems // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NetworkSettings].
extension NetworkSettingsPatterns on NetworkSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NetworkSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NetworkSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NetworkSettings value)  $default,){
final _that = this;
switch (_that) {
case _NetworkSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NetworkSettings value)?  $default,){
final _that = this;
switch (_that) {
case _NetworkSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool useCookies,  String cookiesPath,  String cookiesFromBrowser,  String username,  String password,  String videoPassword,  String extractorArgs,  String proxy,  String userAgent,  String headers,  String limitRate,  String bufferSize,  int socketTimeout,  int concurrentFragments,  int sleepInterval,  int maxSleepInterval,  int maxDownloads,  bool forceIpv4,  bool geoBypass,  String matchFilters,  String playlistItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NetworkSettings() when $default != null:
return $default(_that.useCookies,_that.cookiesPath,_that.cookiesFromBrowser,_that.username,_that.password,_that.videoPassword,_that.extractorArgs,_that.proxy,_that.userAgent,_that.headers,_that.limitRate,_that.bufferSize,_that.socketTimeout,_that.concurrentFragments,_that.sleepInterval,_that.maxSleepInterval,_that.maxDownloads,_that.forceIpv4,_that.geoBypass,_that.matchFilters,_that.playlistItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool useCookies,  String cookiesPath,  String cookiesFromBrowser,  String username,  String password,  String videoPassword,  String extractorArgs,  String proxy,  String userAgent,  String headers,  String limitRate,  String bufferSize,  int socketTimeout,  int concurrentFragments,  int sleepInterval,  int maxSleepInterval,  int maxDownloads,  bool forceIpv4,  bool geoBypass,  String matchFilters,  String playlistItems)  $default,) {final _that = this;
switch (_that) {
case _NetworkSettings():
return $default(_that.useCookies,_that.cookiesPath,_that.cookiesFromBrowser,_that.username,_that.password,_that.videoPassword,_that.extractorArgs,_that.proxy,_that.userAgent,_that.headers,_that.limitRate,_that.bufferSize,_that.socketTimeout,_that.concurrentFragments,_that.sleepInterval,_that.maxSleepInterval,_that.maxDownloads,_that.forceIpv4,_that.geoBypass,_that.matchFilters,_that.playlistItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool useCookies,  String cookiesPath,  String cookiesFromBrowser,  String username,  String password,  String videoPassword,  String extractorArgs,  String proxy,  String userAgent,  String headers,  String limitRate,  String bufferSize,  int socketTimeout,  int concurrentFragments,  int sleepInterval,  int maxSleepInterval,  int maxDownloads,  bool forceIpv4,  bool geoBypass,  String matchFilters,  String playlistItems)?  $default,) {final _that = this;
switch (_that) {
case _NetworkSettings() when $default != null:
return $default(_that.useCookies,_that.cookiesPath,_that.cookiesFromBrowser,_that.username,_that.password,_that.videoPassword,_that.extractorArgs,_that.proxy,_that.userAgent,_that.headers,_that.limitRate,_that.bufferSize,_that.socketTimeout,_that.concurrentFragments,_that.sleepInterval,_that.maxSleepInterval,_that.maxDownloads,_that.forceIpv4,_that.geoBypass,_that.matchFilters,_that.playlistItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NetworkSettings implements NetworkSettings {
  const _NetworkSettings({this.useCookies = false, this.cookiesPath = '', this.cookiesFromBrowser = '', this.username = '', this.password = '', this.videoPassword = '', this.extractorArgs = '', this.proxy = '', this.userAgent = '', this.headers = '', this.limitRate = '', this.bufferSize = '', this.socketTimeout = 0, this.concurrentFragments = 0, this.sleepInterval = 0, this.maxSleepInterval = 0, this.maxDownloads = 0, this.forceIpv4 = false, this.geoBypass = false, this.matchFilters = '', this.playlistItems = ''});
  factory _NetworkSettings.fromJson(Map<String, dynamic> json) => _$NetworkSettingsFromJson(json);

@override@JsonKey() final  bool useCookies;
@override@JsonKey() final  String cookiesPath;
@override@JsonKey() final  String cookiesFromBrowser;
@override@JsonKey() final  String username;
@override@JsonKey() final  String password;
@override@JsonKey() final  String videoPassword;
@override@JsonKey() final  String extractorArgs;
@override@JsonKey() final  String proxy;
@override@JsonKey() final  String userAgent;
@override@JsonKey() final  String headers;
@override@JsonKey() final  String limitRate;
@override@JsonKey() final  String bufferSize;
@override@JsonKey() final  int socketTimeout;
@override@JsonKey() final  int concurrentFragments;
@override@JsonKey() final  int sleepInterval;
@override@JsonKey() final  int maxSleepInterval;
@override@JsonKey() final  int maxDownloads;
@override@JsonKey() final  bool forceIpv4;
@override@JsonKey() final  bool geoBypass;
@override@JsonKey() final  String matchFilters;
@override@JsonKey() final  String playlistItems;

/// Create a copy of NetworkSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NetworkSettingsCopyWith<_NetworkSettings> get copyWith => __$NetworkSettingsCopyWithImpl<_NetworkSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NetworkSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NetworkSettings&&(identical(other.useCookies, useCookies) || other.useCookies == useCookies)&&(identical(other.cookiesPath, cookiesPath) || other.cookiesPath == cookiesPath)&&(identical(other.cookiesFromBrowser, cookiesFromBrowser) || other.cookiesFromBrowser == cookiesFromBrowser)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password)&&(identical(other.videoPassword, videoPassword) || other.videoPassword == videoPassword)&&(identical(other.extractorArgs, extractorArgs) || other.extractorArgs == extractorArgs)&&(identical(other.proxy, proxy) || other.proxy == proxy)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent)&&(identical(other.headers, headers) || other.headers == headers)&&(identical(other.limitRate, limitRate) || other.limitRate == limitRate)&&(identical(other.bufferSize, bufferSize) || other.bufferSize == bufferSize)&&(identical(other.socketTimeout, socketTimeout) || other.socketTimeout == socketTimeout)&&(identical(other.concurrentFragments, concurrentFragments) || other.concurrentFragments == concurrentFragments)&&(identical(other.sleepInterval, sleepInterval) || other.sleepInterval == sleepInterval)&&(identical(other.maxSleepInterval, maxSleepInterval) || other.maxSleepInterval == maxSleepInterval)&&(identical(other.maxDownloads, maxDownloads) || other.maxDownloads == maxDownloads)&&(identical(other.forceIpv4, forceIpv4) || other.forceIpv4 == forceIpv4)&&(identical(other.geoBypass, geoBypass) || other.geoBypass == geoBypass)&&(identical(other.matchFilters, matchFilters) || other.matchFilters == matchFilters)&&(identical(other.playlistItems, playlistItems) || other.playlistItems == playlistItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,useCookies,cookiesPath,cookiesFromBrowser,username,password,videoPassword,extractorArgs,proxy,userAgent,headers,limitRate,bufferSize,socketTimeout,concurrentFragments,sleepInterval,maxSleepInterval,maxDownloads,forceIpv4,geoBypass,matchFilters,playlistItems]);
}

@override
String toString() {
    return 'NetworkSettings(useCookies: $useCookies, cookiesPath: $cookiesPath, cookiesFromBrowser: $cookiesFromBrowser, username: $username, password: $password, videoPassword: $videoPassword, extractorArgs: $extractorArgs, proxy: $proxy, userAgent: $userAgent, headers: $headers, limitRate: $limitRate, bufferSize: $bufferSize, socketTimeout: $socketTimeout, concurrentFragments: $concurrentFragments, sleepInterval: $sleepInterval, maxSleepInterval: $maxSleepInterval, maxDownloads: $maxDownloads, forceIpv4: $forceIpv4, geoBypass: $geoBypass, matchFilters: $matchFilters, playlistItems: $playlistItems)';
}


}

/// @nodoc
abstract mixin class _$NetworkSettingsCopyWith<$Res> implements $NetworkSettingsCopyWith<$Res> {
  factory _$NetworkSettingsCopyWith(_NetworkSettings value, $Res Function(_NetworkSettings) _then) = __$NetworkSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool useCookies, String cookiesPath, String cookiesFromBrowser, String username, String password, String videoPassword, String extractorArgs, String proxy, String userAgent, String headers, String limitRate, String bufferSize, int socketTimeout, int concurrentFragments, int sleepInterval, int maxSleepInterval, int maxDownloads, bool forceIpv4, bool geoBypass, String matchFilters, String playlistItems
});




}
/// @nodoc
class __$NetworkSettingsCopyWithImpl<$Res>
    implements _$NetworkSettingsCopyWith<$Res> {
  __$NetworkSettingsCopyWithImpl(this._self, this._then);

  final _NetworkSettings _self;
  final $Res Function(_NetworkSettings) _then;

/// Create a copy of NetworkSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? useCookies = null,Object? cookiesPath = null,Object? cookiesFromBrowser = null,Object? username = null,Object? password = null,Object? videoPassword = null,Object? extractorArgs = null,Object? proxy = null,Object? userAgent = null,Object? headers = null,Object? limitRate = null,Object? bufferSize = null,Object? socketTimeout = null,Object? concurrentFragments = null,Object? sleepInterval = null,Object? maxSleepInterval = null,Object? maxDownloads = null,Object? forceIpv4 = null,Object? geoBypass = null,Object? matchFilters = null,Object? playlistItems = null,}) {
  return _then(_NetworkSettings(
useCookies: null == useCookies ? _self.useCookies : useCookies // ignore: cast_nullable_to_non_nullable
as bool,cookiesPath: null == cookiesPath ? _self.cookiesPath : cookiesPath // ignore: cast_nullable_to_non_nullable
as String,cookiesFromBrowser: null == cookiesFromBrowser ? _self.cookiesFromBrowser : cookiesFromBrowser // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,videoPassword: null == videoPassword ? _self.videoPassword : videoPassword // ignore: cast_nullable_to_non_nullable
as String,extractorArgs: null == extractorArgs ? _self.extractorArgs : extractorArgs // ignore: cast_nullable_to_non_nullable
as String,proxy: null == proxy ? _self.proxy : proxy // ignore: cast_nullable_to_non_nullable
as String,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,headers: null == headers ? _self.headers : headers // ignore: cast_nullable_to_non_nullable
as String,limitRate: null == limitRate ? _self.limitRate : limitRate // ignore: cast_nullable_to_non_nullable
as String,bufferSize: null == bufferSize ? _self.bufferSize : bufferSize // ignore: cast_nullable_to_non_nullable
as String,socketTimeout: null == socketTimeout ? _self.socketTimeout : socketTimeout // ignore: cast_nullable_to_non_nullable
as int,concurrentFragments: null == concurrentFragments ? _self.concurrentFragments : concurrentFragments // ignore: cast_nullable_to_non_nullable
as int,sleepInterval: null == sleepInterval ? _self.sleepInterval : sleepInterval // ignore: cast_nullable_to_non_nullable
as int,maxSleepInterval: null == maxSleepInterval ? _self.maxSleepInterval : maxSleepInterval // ignore: cast_nullable_to_non_nullable
as int,maxDownloads: null == maxDownloads ? _self.maxDownloads : maxDownloads // ignore: cast_nullable_to_non_nullable
as int,forceIpv4: null == forceIpv4 ? _self.forceIpv4 : forceIpv4 // ignore: cast_nullable_to_non_nullable
as bool,geoBypass: null == geoBypass ? _self.geoBypass : geoBypass // ignore: cast_nullable_to_non_nullable
as bool,matchFilters: null == matchFilters ? _self.matchFilters : matchFilters // ignore: cast_nullable_to_non_nullable
as String,playlistItems: null == playlistItems ? _self.playlistItems : playlistItems // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BehaviorSettings {

/// off | urlType | fullConfig | archive
 String get duplicateMode; String get archivePath; bool get logDownloads; int get delayMinSeconds; int get delayMaxSeconds; bool get scheduleWindow; String get windowStart; String get windowEnd; bool get meteredNetworkGuard; bool get abortOnError; bool get overwrites; String get cleanupCadence; String get preferredDownloadType; bool get rememberDownloadType; bool get showDownloadCard; bool get checkClipboard; String get preferredSearchEngine; int get searchCount; bool get hideThumbnails; String get quickAction;/// Visible sections of the download card; empty means all.
 List<String> get downloadCardSections;
/// Create a copy of BehaviorSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BehaviorSettingsCopyWith<BehaviorSettings> get copyWith => _$BehaviorSettingsCopyWithImpl<BehaviorSettings>(this as BehaviorSettings, _$identity);

  /// Serializes this BehaviorSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BehaviorSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BehaviorSettings&&(identical(other.duplicateMode, _this.duplicateMode) || other.duplicateMode == _this.duplicateMode)&&(identical(other.archivePath, _this.archivePath) || other.archivePath == _this.archivePath)&&(identical(other.logDownloads, _this.logDownloads) || other.logDownloads == _this.logDownloads)&&(identical(other.delayMinSeconds, _this.delayMinSeconds) || other.delayMinSeconds == _this.delayMinSeconds)&&(identical(other.delayMaxSeconds, _this.delayMaxSeconds) || other.delayMaxSeconds == _this.delayMaxSeconds)&&(identical(other.scheduleWindow, _this.scheduleWindow) || other.scheduleWindow == _this.scheduleWindow)&&(identical(other.windowStart, _this.windowStart) || other.windowStart == _this.windowStart)&&(identical(other.windowEnd, _this.windowEnd) || other.windowEnd == _this.windowEnd)&&(identical(other.meteredNetworkGuard, _this.meteredNetworkGuard) || other.meteredNetworkGuard == _this.meteredNetworkGuard)&&(identical(other.abortOnError, _this.abortOnError) || other.abortOnError == _this.abortOnError)&&(identical(other.overwrites, _this.overwrites) || other.overwrites == _this.overwrites)&&(identical(other.cleanupCadence, _this.cleanupCadence) || other.cleanupCadence == _this.cleanupCadence)&&(identical(other.preferredDownloadType, _this.preferredDownloadType) || other.preferredDownloadType == _this.preferredDownloadType)&&(identical(other.rememberDownloadType, _this.rememberDownloadType) || other.rememberDownloadType == _this.rememberDownloadType)&&(identical(other.showDownloadCard, _this.showDownloadCard) || other.showDownloadCard == _this.showDownloadCard)&&(identical(other.checkClipboard, _this.checkClipboard) || other.checkClipboard == _this.checkClipboard)&&(identical(other.preferredSearchEngine, _this.preferredSearchEngine) || other.preferredSearchEngine == _this.preferredSearchEngine)&&(identical(other.searchCount, _this.searchCount) || other.searchCount == _this.searchCount)&&(identical(other.hideThumbnails, _this.hideThumbnails) || other.hideThumbnails == _this.hideThumbnails)&&(identical(other.quickAction, _this.quickAction) || other.quickAction == _this.quickAction)&&const DeepCollectionEquality().equals(other.downloadCardSections, _this.downloadCardSections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BehaviorSettings;
  return Object.hashAll([runtimeType,_this.duplicateMode,_this.archivePath,_this.logDownloads,_this.delayMinSeconds,_this.delayMaxSeconds,_this.scheduleWindow,_this.windowStart,_this.windowEnd,_this.meteredNetworkGuard,_this.abortOnError,_this.overwrites,_this.cleanupCadence,_this.preferredDownloadType,_this.rememberDownloadType,_this.showDownloadCard,_this.checkClipboard,_this.preferredSearchEngine,_this.searchCount,_this.hideThumbnails,_this.quickAction,const DeepCollectionEquality().hash(_this.downloadCardSections)]);
}

@override
String toString() {
  final _this = this as BehaviorSettings;
  return 'BehaviorSettings(duplicateMode: ${_this.duplicateMode}, archivePath: ${_this.archivePath}, logDownloads: ${_this.logDownloads}, delayMinSeconds: ${_this.delayMinSeconds}, delayMaxSeconds: ${_this.delayMaxSeconds}, scheduleWindow: ${_this.scheduleWindow}, windowStart: ${_this.windowStart}, windowEnd: ${_this.windowEnd}, meteredNetworkGuard: ${_this.meteredNetworkGuard}, abortOnError: ${_this.abortOnError}, overwrites: ${_this.overwrites}, cleanupCadence: ${_this.cleanupCadence}, preferredDownloadType: ${_this.preferredDownloadType}, rememberDownloadType: ${_this.rememberDownloadType}, showDownloadCard: ${_this.showDownloadCard}, checkClipboard: ${_this.checkClipboard}, preferredSearchEngine: ${_this.preferredSearchEngine}, searchCount: ${_this.searchCount}, hideThumbnails: ${_this.hideThumbnails}, quickAction: ${_this.quickAction}, downloadCardSections: ${_this.downloadCardSections})';
}


}

/// @nodoc
abstract mixin class $BehaviorSettingsCopyWith<$Res>  {
  factory $BehaviorSettingsCopyWith(BehaviorSettings value, $Res Function(BehaviorSettings) _then) = _$BehaviorSettingsCopyWithImpl;
@useResult
$Res call({
 String duplicateMode, String archivePath, bool logDownloads, int delayMinSeconds, int delayMaxSeconds, bool scheduleWindow, String windowStart, String windowEnd, bool meteredNetworkGuard, bool abortOnError, bool overwrites, String cleanupCadence, String preferredDownloadType, bool rememberDownloadType, bool showDownloadCard, bool checkClipboard, String preferredSearchEngine, int searchCount, bool hideThumbnails, String quickAction, List<String> downloadCardSections
});




}
/// @nodoc
class _$BehaviorSettingsCopyWithImpl<$Res>
    implements $BehaviorSettingsCopyWith<$Res> {
  _$BehaviorSettingsCopyWithImpl(this._self, this._then);

  final BehaviorSettings _self;
  final $Res Function(BehaviorSettings) _then;

/// Create a copy of BehaviorSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? duplicateMode = null,Object? archivePath = null,Object? logDownloads = null,Object? delayMinSeconds = null,Object? delayMaxSeconds = null,Object? scheduleWindow = null,Object? windowStart = null,Object? windowEnd = null,Object? meteredNetworkGuard = null,Object? abortOnError = null,Object? overwrites = null,Object? cleanupCadence = null,Object? preferredDownloadType = null,Object? rememberDownloadType = null,Object? showDownloadCard = null,Object? checkClipboard = null,Object? preferredSearchEngine = null,Object? searchCount = null,Object? hideThumbnails = null,Object? quickAction = null,Object? downloadCardSections = null,}) {
  return _then(BehaviorSettings(
duplicateMode: null == duplicateMode ? _self.duplicateMode : duplicateMode // ignore: cast_nullable_to_non_nullable
as String,archivePath: null == archivePath ? _self.archivePath : archivePath // ignore: cast_nullable_to_non_nullable
as String,logDownloads: null == logDownloads ? _self.logDownloads : logDownloads // ignore: cast_nullable_to_non_nullable
as bool,delayMinSeconds: null == delayMinSeconds ? _self.delayMinSeconds : delayMinSeconds // ignore: cast_nullable_to_non_nullable
as int,delayMaxSeconds: null == delayMaxSeconds ? _self.delayMaxSeconds : delayMaxSeconds // ignore: cast_nullable_to_non_nullable
as int,scheduleWindow: null == scheduleWindow ? _self.scheduleWindow : scheduleWindow // ignore: cast_nullable_to_non_nullable
as bool,windowStart: null == windowStart ? _self.windowStart : windowStart // ignore: cast_nullable_to_non_nullable
as String,windowEnd: null == windowEnd ? _self.windowEnd : windowEnd // ignore: cast_nullable_to_non_nullable
as String,meteredNetworkGuard: null == meteredNetworkGuard ? _self.meteredNetworkGuard : meteredNetworkGuard // ignore: cast_nullable_to_non_nullable
as bool,abortOnError: null == abortOnError ? _self.abortOnError : abortOnError // ignore: cast_nullable_to_non_nullable
as bool,overwrites: null == overwrites ? _self.overwrites : overwrites // ignore: cast_nullable_to_non_nullable
as bool,cleanupCadence: null == cleanupCadence ? _self.cleanupCadence : cleanupCadence // ignore: cast_nullable_to_non_nullable
as String,preferredDownloadType: null == preferredDownloadType ? _self.preferredDownloadType : preferredDownloadType // ignore: cast_nullable_to_non_nullable
as String,rememberDownloadType: null == rememberDownloadType ? _self.rememberDownloadType : rememberDownloadType // ignore: cast_nullable_to_non_nullable
as bool,showDownloadCard: null == showDownloadCard ? _self.showDownloadCard : showDownloadCard // ignore: cast_nullable_to_non_nullable
as bool,checkClipboard: null == checkClipboard ? _self.checkClipboard : checkClipboard // ignore: cast_nullable_to_non_nullable
as bool,preferredSearchEngine: null == preferredSearchEngine ? _self.preferredSearchEngine : preferredSearchEngine // ignore: cast_nullable_to_non_nullable
as String,searchCount: null == searchCount ? _self.searchCount : searchCount // ignore: cast_nullable_to_non_nullable
as int,hideThumbnails: null == hideThumbnails ? _self.hideThumbnails : hideThumbnails // ignore: cast_nullable_to_non_nullable
as bool,quickAction: null == quickAction ? _self.quickAction : quickAction // ignore: cast_nullable_to_non_nullable
as String,downloadCardSections: null == downloadCardSections ? _self.downloadCardSections : downloadCardSections // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BehaviorSettings].
extension BehaviorSettingsPatterns on BehaviorSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BehaviorSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BehaviorSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BehaviorSettings value)  $default,){
final _that = this;
switch (_that) {
case _BehaviorSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BehaviorSettings value)?  $default,){
final _that = this;
switch (_that) {
case _BehaviorSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String duplicateMode,  String archivePath,  bool logDownloads,  int delayMinSeconds,  int delayMaxSeconds,  bool scheduleWindow,  String windowStart,  String windowEnd,  bool meteredNetworkGuard,  bool abortOnError,  bool overwrites,  String cleanupCadence,  String preferredDownloadType,  bool rememberDownloadType,  bool showDownloadCard,  bool checkClipboard,  String preferredSearchEngine,  int searchCount,  bool hideThumbnails,  String quickAction,  List<String> downloadCardSections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BehaviorSettings() when $default != null:
return $default(_that.duplicateMode,_that.archivePath,_that.logDownloads,_that.delayMinSeconds,_that.delayMaxSeconds,_that.scheduleWindow,_that.windowStart,_that.windowEnd,_that.meteredNetworkGuard,_that.abortOnError,_that.overwrites,_that.cleanupCadence,_that.preferredDownloadType,_that.rememberDownloadType,_that.showDownloadCard,_that.checkClipboard,_that.preferredSearchEngine,_that.searchCount,_that.hideThumbnails,_that.quickAction,_that.downloadCardSections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String duplicateMode,  String archivePath,  bool logDownloads,  int delayMinSeconds,  int delayMaxSeconds,  bool scheduleWindow,  String windowStart,  String windowEnd,  bool meteredNetworkGuard,  bool abortOnError,  bool overwrites,  String cleanupCadence,  String preferredDownloadType,  bool rememberDownloadType,  bool showDownloadCard,  bool checkClipboard,  String preferredSearchEngine,  int searchCount,  bool hideThumbnails,  String quickAction,  List<String> downloadCardSections)  $default,) {final _that = this;
switch (_that) {
case _BehaviorSettings():
return $default(_that.duplicateMode,_that.archivePath,_that.logDownloads,_that.delayMinSeconds,_that.delayMaxSeconds,_that.scheduleWindow,_that.windowStart,_that.windowEnd,_that.meteredNetworkGuard,_that.abortOnError,_that.overwrites,_that.cleanupCadence,_that.preferredDownloadType,_that.rememberDownloadType,_that.showDownloadCard,_that.checkClipboard,_that.preferredSearchEngine,_that.searchCount,_that.hideThumbnails,_that.quickAction,_that.downloadCardSections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String duplicateMode,  String archivePath,  bool logDownloads,  int delayMinSeconds,  int delayMaxSeconds,  bool scheduleWindow,  String windowStart,  String windowEnd,  bool meteredNetworkGuard,  bool abortOnError,  bool overwrites,  String cleanupCadence,  String preferredDownloadType,  bool rememberDownloadType,  bool showDownloadCard,  bool checkClipboard,  String preferredSearchEngine,  int searchCount,  bool hideThumbnails,  String quickAction,  List<String> downloadCardSections)?  $default,) {final _that = this;
switch (_that) {
case _BehaviorSettings() when $default != null:
return $default(_that.duplicateMode,_that.archivePath,_that.logDownloads,_that.delayMinSeconds,_that.delayMaxSeconds,_that.scheduleWindow,_that.windowStart,_that.windowEnd,_that.meteredNetworkGuard,_that.abortOnError,_that.overwrites,_that.cleanupCadence,_that.preferredDownloadType,_that.rememberDownloadType,_that.showDownloadCard,_that.checkClipboard,_that.preferredSearchEngine,_that.searchCount,_that.hideThumbnails,_that.quickAction,_that.downloadCardSections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BehaviorSettings implements BehaviorSettings {
  const _BehaviorSettings({this.duplicateMode = 'urlType', this.archivePath = '', this.logDownloads = false, this.delayMinSeconds = 0, this.delayMaxSeconds = 0, this.scheduleWindow = false, this.windowStart = '', this.windowEnd = '', this.meteredNetworkGuard = false, this.abortOnError = false, this.overwrites = true, this.cleanupCadence = '', this.preferredDownloadType = 'video', this.rememberDownloadType = false, this.showDownloadCard = true, this.checkClipboard = false, this.preferredSearchEngine = 'youtube', this.searchCount = 10, this.hideThumbnails = false, this.quickAction = 'share',  List<String> downloadCardSections = const <String>[]}): _downloadCardSections = downloadCardSections;
  factory _BehaviorSettings.fromJson(Map<String, dynamic> json) => _$BehaviorSettingsFromJson(json);

/// off | urlType | fullConfig | archive
@override@JsonKey() final  String duplicateMode;
@override@JsonKey() final  String archivePath;
@override@JsonKey() final  bool logDownloads;
@override@JsonKey() final  int delayMinSeconds;
@override@JsonKey() final  int delayMaxSeconds;
@override@JsonKey() final  bool scheduleWindow;
@override@JsonKey() final  String windowStart;
@override@JsonKey() final  String windowEnd;
@override@JsonKey() final  bool meteredNetworkGuard;
@override@JsonKey() final  bool abortOnError;
@override@JsonKey() final  bool overwrites;
@override@JsonKey() final  String cleanupCadence;
@override@JsonKey() final  String preferredDownloadType;
@override@JsonKey() final  bool rememberDownloadType;
@override@JsonKey() final  bool showDownloadCard;
@override@JsonKey() final  bool checkClipboard;
@override@JsonKey() final  String preferredSearchEngine;
@override@JsonKey() final  int searchCount;
@override@JsonKey() final  bool hideThumbnails;
@override@JsonKey() final  String quickAction;
/// Visible sections of the download card; empty means all.
 final  List<String> _downloadCardSections;
/// Visible sections of the download card; empty means all.
@override@JsonKey() List<String> get downloadCardSections {
  if (_downloadCardSections is EqualUnmodifiableListView) return _downloadCardSections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_downloadCardSections);
}


/// Create a copy of BehaviorSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BehaviorSettingsCopyWith<_BehaviorSettings> get copyWith => __$BehaviorSettingsCopyWithImpl<_BehaviorSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BehaviorSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BehaviorSettings&&(identical(other.duplicateMode, duplicateMode) || other.duplicateMode == duplicateMode)&&(identical(other.archivePath, archivePath) || other.archivePath == archivePath)&&(identical(other.logDownloads, logDownloads) || other.logDownloads == logDownloads)&&(identical(other.delayMinSeconds, delayMinSeconds) || other.delayMinSeconds == delayMinSeconds)&&(identical(other.delayMaxSeconds, delayMaxSeconds) || other.delayMaxSeconds == delayMaxSeconds)&&(identical(other.scheduleWindow, scheduleWindow) || other.scheduleWindow == scheduleWindow)&&(identical(other.windowStart, windowStart) || other.windowStart == windowStart)&&(identical(other.windowEnd, windowEnd) || other.windowEnd == windowEnd)&&(identical(other.meteredNetworkGuard, meteredNetworkGuard) || other.meteredNetworkGuard == meteredNetworkGuard)&&(identical(other.abortOnError, abortOnError) || other.abortOnError == abortOnError)&&(identical(other.overwrites, overwrites) || other.overwrites == overwrites)&&(identical(other.cleanupCadence, cleanupCadence) || other.cleanupCadence == cleanupCadence)&&(identical(other.preferredDownloadType, preferredDownloadType) || other.preferredDownloadType == preferredDownloadType)&&(identical(other.rememberDownloadType, rememberDownloadType) || other.rememberDownloadType == rememberDownloadType)&&(identical(other.showDownloadCard, showDownloadCard) || other.showDownloadCard == showDownloadCard)&&(identical(other.checkClipboard, checkClipboard) || other.checkClipboard == checkClipboard)&&(identical(other.preferredSearchEngine, preferredSearchEngine) || other.preferredSearchEngine == preferredSearchEngine)&&(identical(other.searchCount, searchCount) || other.searchCount == searchCount)&&(identical(other.hideThumbnails, hideThumbnails) || other.hideThumbnails == hideThumbnails)&&(identical(other.quickAction, quickAction) || other.quickAction == quickAction)&&const DeepCollectionEquality().equals(other.downloadCardSections, _downloadCardSections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,duplicateMode,archivePath,logDownloads,delayMinSeconds,delayMaxSeconds,scheduleWindow,windowStart,windowEnd,meteredNetworkGuard,abortOnError,overwrites,cleanupCadence,preferredDownloadType,rememberDownloadType,showDownloadCard,checkClipboard,preferredSearchEngine,searchCount,hideThumbnails,quickAction,const DeepCollectionEquality().hash(_downloadCardSections)]);
}

@override
String toString() {
    return 'BehaviorSettings(duplicateMode: $duplicateMode, archivePath: $archivePath, logDownloads: $logDownloads, delayMinSeconds: $delayMinSeconds, delayMaxSeconds: $delayMaxSeconds, scheduleWindow: $scheduleWindow, windowStart: $windowStart, windowEnd: $windowEnd, meteredNetworkGuard: $meteredNetworkGuard, abortOnError: $abortOnError, overwrites: $overwrites, cleanupCadence: $cleanupCadence, preferredDownloadType: $preferredDownloadType, rememberDownloadType: $rememberDownloadType, showDownloadCard: $showDownloadCard, checkClipboard: $checkClipboard, preferredSearchEngine: $preferredSearchEngine, searchCount: $searchCount, hideThumbnails: $hideThumbnails, quickAction: $quickAction, downloadCardSections: $downloadCardSections)';
}


}

/// @nodoc
abstract mixin class _$BehaviorSettingsCopyWith<$Res> implements $BehaviorSettingsCopyWith<$Res> {
  factory _$BehaviorSettingsCopyWith(_BehaviorSettings value, $Res Function(_BehaviorSettings) _then) = __$BehaviorSettingsCopyWithImpl;
@override @useResult
$Res call({
 String duplicateMode, String archivePath, bool logDownloads, int delayMinSeconds, int delayMaxSeconds, bool scheduleWindow, String windowStart, String windowEnd, bool meteredNetworkGuard, bool abortOnError, bool overwrites, String cleanupCadence, String preferredDownloadType, bool rememberDownloadType, bool showDownloadCard, bool checkClipboard, String preferredSearchEngine, int searchCount, bool hideThumbnails, String quickAction, List<String> downloadCardSections
});




}
/// @nodoc
class __$BehaviorSettingsCopyWithImpl<$Res>
    implements _$BehaviorSettingsCopyWith<$Res> {
  __$BehaviorSettingsCopyWithImpl(this._self, this._then);

  final _BehaviorSettings _self;
  final $Res Function(_BehaviorSettings) _then;

/// Create a copy of BehaviorSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? duplicateMode = null,Object? archivePath = null,Object? logDownloads = null,Object? delayMinSeconds = null,Object? delayMaxSeconds = null,Object? scheduleWindow = null,Object? windowStart = null,Object? windowEnd = null,Object? meteredNetworkGuard = null,Object? abortOnError = null,Object? overwrites = null,Object? cleanupCadence = null,Object? preferredDownloadType = null,Object? rememberDownloadType = null,Object? showDownloadCard = null,Object? checkClipboard = null,Object? preferredSearchEngine = null,Object? searchCount = null,Object? hideThumbnails = null,Object? quickAction = null,Object? downloadCardSections = null,}) {
  return _then(_BehaviorSettings(
duplicateMode: null == duplicateMode ? _self.duplicateMode : duplicateMode // ignore: cast_nullable_to_non_nullable
as String,archivePath: null == archivePath ? _self.archivePath : archivePath // ignore: cast_nullable_to_non_nullable
as String,logDownloads: null == logDownloads ? _self.logDownloads : logDownloads // ignore: cast_nullable_to_non_nullable
as bool,delayMinSeconds: null == delayMinSeconds ? _self.delayMinSeconds : delayMinSeconds // ignore: cast_nullable_to_non_nullable
as int,delayMaxSeconds: null == delayMaxSeconds ? _self.delayMaxSeconds : delayMaxSeconds // ignore: cast_nullable_to_non_nullable
as int,scheduleWindow: null == scheduleWindow ? _self.scheduleWindow : scheduleWindow // ignore: cast_nullable_to_non_nullable
as bool,windowStart: null == windowStart ? _self.windowStart : windowStart // ignore: cast_nullable_to_non_nullable
as String,windowEnd: null == windowEnd ? _self.windowEnd : windowEnd // ignore: cast_nullable_to_non_nullable
as String,meteredNetworkGuard: null == meteredNetworkGuard ? _self.meteredNetworkGuard : meteredNetworkGuard // ignore: cast_nullable_to_non_nullable
as bool,abortOnError: null == abortOnError ? _self.abortOnError : abortOnError // ignore: cast_nullable_to_non_nullable
as bool,overwrites: null == overwrites ? _self.overwrites : overwrites // ignore: cast_nullable_to_non_nullable
as bool,cleanupCadence: null == cleanupCadence ? _self.cleanupCadence : cleanupCadence // ignore: cast_nullable_to_non_nullable
as String,preferredDownloadType: null == preferredDownloadType ? _self.preferredDownloadType : preferredDownloadType // ignore: cast_nullable_to_non_nullable
as String,rememberDownloadType: null == rememberDownloadType ? _self.rememberDownloadType : rememberDownloadType // ignore: cast_nullable_to_non_nullable
as bool,showDownloadCard: null == showDownloadCard ? _self.showDownloadCard : showDownloadCard // ignore: cast_nullable_to_non_nullable
as bool,checkClipboard: null == checkClipboard ? _self.checkClipboard : checkClipboard // ignore: cast_nullable_to_non_nullable
as bool,preferredSearchEngine: null == preferredSearchEngine ? _self.preferredSearchEngine : preferredSearchEngine // ignore: cast_nullable_to_non_nullable
as String,searchCount: null == searchCount ? _self.searchCount : searchCount // ignore: cast_nullable_to_non_nullable
as int,hideThumbnails: null == hideThumbnails ? _self.hideThumbnails : hideThumbnails // ignore: cast_nullable_to_non_nullable
as bool,quickAction: null == quickAction ? _self.quickAction : quickAction // ignore: cast_nullable_to_non_nullable
as String,downloadCardSections: null == downloadCardSections ? _self._downloadCardSections : downloadCardSections // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$FormatSettings {

/// size | container | codec | id
 String get formatOrder;/// all | suggested | smallestPerResolution
 String get formatFilter; bool get updateFormatsOnOpen;
/// Create a copy of FormatSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormatSettingsCopyWith<FormatSettings> get copyWith => _$FormatSettingsCopyWithImpl<FormatSettings>(this as FormatSettings, _$identity);

  /// Serializes this FormatSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FormatSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormatSettings&&(identical(other.formatOrder, _this.formatOrder) || other.formatOrder == _this.formatOrder)&&(identical(other.formatFilter, _this.formatFilter) || other.formatFilter == _this.formatFilter)&&(identical(other.updateFormatsOnOpen, _this.updateFormatsOnOpen) || other.updateFormatsOnOpen == _this.updateFormatsOnOpen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FormatSettings;
  return Object.hash(runtimeType,_this.formatOrder,_this.formatFilter,_this.updateFormatsOnOpen);
}

@override
String toString() {
  final _this = this as FormatSettings;
  return 'FormatSettings(formatOrder: ${_this.formatOrder}, formatFilter: ${_this.formatFilter}, updateFormatsOnOpen: ${_this.updateFormatsOnOpen})';
}


}

/// @nodoc
abstract mixin class $FormatSettingsCopyWith<$Res>  {
  factory $FormatSettingsCopyWith(FormatSettings value, $Res Function(FormatSettings) _then) = _$FormatSettingsCopyWithImpl;
@useResult
$Res call({
 String formatOrder, String formatFilter, bool updateFormatsOnOpen
});




}
/// @nodoc
class _$FormatSettingsCopyWithImpl<$Res>
    implements $FormatSettingsCopyWith<$Res> {
  _$FormatSettingsCopyWithImpl(this._self, this._then);

  final FormatSettings _self;
  final $Res Function(FormatSettings) _then;

/// Create a copy of FormatSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? formatOrder = null,Object? formatFilter = null,Object? updateFormatsOnOpen = null,}) {
  return _then(FormatSettings(
formatOrder: null == formatOrder ? _self.formatOrder : formatOrder // ignore: cast_nullable_to_non_nullable
as String,formatFilter: null == formatFilter ? _self.formatFilter : formatFilter // ignore: cast_nullable_to_non_nullable
as String,updateFormatsOnOpen: null == updateFormatsOnOpen ? _self.updateFormatsOnOpen : updateFormatsOnOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FormatSettings].
extension FormatSettingsPatterns on FormatSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormatSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormatSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormatSettings value)  $default,){
final _that = this;
switch (_that) {
case _FormatSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormatSettings value)?  $default,){
final _that = this;
switch (_that) {
case _FormatSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String formatOrder,  String formatFilter,  bool updateFormatsOnOpen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormatSettings() when $default != null:
return $default(_that.formatOrder,_that.formatFilter,_that.updateFormatsOnOpen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String formatOrder,  String formatFilter,  bool updateFormatsOnOpen)  $default,) {final _that = this;
switch (_that) {
case _FormatSettings():
return $default(_that.formatOrder,_that.formatFilter,_that.updateFormatsOnOpen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String formatOrder,  String formatFilter,  bool updateFormatsOnOpen)?  $default,) {final _that = this;
switch (_that) {
case _FormatSettings() when $default != null:
return $default(_that.formatOrder,_that.formatFilter,_that.updateFormatsOnOpen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FormatSettings implements FormatSettings {
  const _FormatSettings({this.formatOrder = 'size', this.formatFilter = 'all', this.updateFormatsOnOpen = false});
  factory _FormatSettings.fromJson(Map<String, dynamic> json) => _$FormatSettingsFromJson(json);

/// size | container | codec | id
@override@JsonKey() final  String formatOrder;
/// all | suggested | smallestPerResolution
@override@JsonKey() final  String formatFilter;
@override@JsonKey() final  bool updateFormatsOnOpen;

/// Create a copy of FormatSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormatSettingsCopyWith<_FormatSettings> get copyWith => __$FormatSettingsCopyWithImpl<_FormatSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FormatSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormatSettings&&(identical(other.formatOrder, formatOrder) || other.formatOrder == formatOrder)&&(identical(other.formatFilter, formatFilter) || other.formatFilter == formatFilter)&&(identical(other.updateFormatsOnOpen, updateFormatsOnOpen) || other.updateFormatsOnOpen == updateFormatsOnOpen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,formatOrder,formatFilter,updateFormatsOnOpen);
}

@override
String toString() {
    return 'FormatSettings(formatOrder: $formatOrder, formatFilter: $formatFilter, updateFormatsOnOpen: $updateFormatsOnOpen)';
}


}

/// @nodoc
abstract mixin class _$FormatSettingsCopyWith<$Res> implements $FormatSettingsCopyWith<$Res> {
  factory _$FormatSettingsCopyWith(_FormatSettings value, $Res Function(_FormatSettings) _then) = __$FormatSettingsCopyWithImpl;
@override @useResult
$Res call({
 String formatOrder, String formatFilter, bool updateFormatsOnOpen
});




}
/// @nodoc
class __$FormatSettingsCopyWithImpl<$Res>
    implements _$FormatSettingsCopyWith<$Res> {
  __$FormatSettingsCopyWithImpl(this._self, this._then);

  final _FormatSettings _self;
  final $Res Function(_FormatSettings) _then;

/// Create a copy of FormatSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? formatOrder = null,Object? formatFilter = null,Object? updateFormatsOnOpen = null,}) {
  return _then(_FormatSettings(
formatOrder: null == formatOrder ? _self.formatOrder : formatOrder // ignore: cast_nullable_to_non_nullable
as String,formatFilter: null == formatFilter ? _self.formatFilter : formatFilter // ignore: cast_nullable_to_non_nullable
as String,updateFormatsOnOpen: null == updateFormatsOnOpen ? _self.updateFormatsOnOpen : updateFormatsOnOpen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$UpdatingSettings {

/// stable | nightly | master
 String get updateChannel; bool get autoUpdate; bool get updateWhileDownloading; bool get includePrerelease;@JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson) List<UpdateChannel> get customChannels;
/// Create a copy of UpdatingSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatingSettingsCopyWith<UpdatingSettings> get copyWith => _$UpdatingSettingsCopyWithImpl<UpdatingSettings>(this as UpdatingSettings, _$identity);

  /// Serializes this UpdatingSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdatingSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatingSettings&&(identical(other.updateChannel, _this.updateChannel) || other.updateChannel == _this.updateChannel)&&(identical(other.autoUpdate, _this.autoUpdate) || other.autoUpdate == _this.autoUpdate)&&(identical(other.updateWhileDownloading, _this.updateWhileDownloading) || other.updateWhileDownloading == _this.updateWhileDownloading)&&(identical(other.includePrerelease, _this.includePrerelease) || other.includePrerelease == _this.includePrerelease)&&const DeepCollectionEquality().equals(other.customChannels, _this.customChannels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdatingSettings;
  return Object.hash(runtimeType,_this.updateChannel,_this.autoUpdate,_this.updateWhileDownloading,_this.includePrerelease,const DeepCollectionEquality().hash(_this.customChannels));
}

@override
String toString() {
  final _this = this as UpdatingSettings;
  return 'UpdatingSettings(updateChannel: ${_this.updateChannel}, autoUpdate: ${_this.autoUpdate}, updateWhileDownloading: ${_this.updateWhileDownloading}, includePrerelease: ${_this.includePrerelease}, customChannels: ${_this.customChannels})';
}


}

/// @nodoc
abstract mixin class $UpdatingSettingsCopyWith<$Res>  {
  factory $UpdatingSettingsCopyWith(UpdatingSettings value, $Res Function(UpdatingSettings) _then) = _$UpdatingSettingsCopyWithImpl;
@useResult
$Res call({
 String updateChannel, bool autoUpdate, bool updateWhileDownloading, bool includePrerelease,@JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson) List<UpdateChannel> customChannels
});




}
/// @nodoc
class _$UpdatingSettingsCopyWithImpl<$Res>
    implements $UpdatingSettingsCopyWith<$Res> {
  _$UpdatingSettingsCopyWithImpl(this._self, this._then);

  final UpdatingSettings _self;
  final $Res Function(UpdatingSettings) _then;

/// Create a copy of UpdatingSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updateChannel = null,Object? autoUpdate = null,Object? updateWhileDownloading = null,Object? includePrerelease = null,Object? customChannels = null,}) {
  return _then(UpdatingSettings(
updateChannel: null == updateChannel ? _self.updateChannel : updateChannel // ignore: cast_nullable_to_non_nullable
as String,autoUpdate: null == autoUpdate ? _self.autoUpdate : autoUpdate // ignore: cast_nullable_to_non_nullable
as bool,updateWhileDownloading: null == updateWhileDownloading ? _self.updateWhileDownloading : updateWhileDownloading // ignore: cast_nullable_to_non_nullable
as bool,includePrerelease: null == includePrerelease ? _self.includePrerelease : includePrerelease // ignore: cast_nullable_to_non_nullable
as bool,customChannels: null == customChannels ? _self.customChannels : customChannels // ignore: cast_nullable_to_non_nullable
as List<UpdateChannel>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdatingSettings].
extension UpdatingSettingsPatterns on UpdatingSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatingSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatingSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatingSettings value)  $default,){
final _that = this;
switch (_that) {
case _UpdatingSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatingSettings value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatingSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String updateChannel,  bool autoUpdate,  bool updateWhileDownloading,  bool includePrerelease, @JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson)  List<UpdateChannel> customChannels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatingSettings() when $default != null:
return $default(_that.updateChannel,_that.autoUpdate,_that.updateWhileDownloading,_that.includePrerelease,_that.customChannels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String updateChannel,  bool autoUpdate,  bool updateWhileDownloading,  bool includePrerelease, @JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson)  List<UpdateChannel> customChannels)  $default,) {final _that = this;
switch (_that) {
case _UpdatingSettings():
return $default(_that.updateChannel,_that.autoUpdate,_that.updateWhileDownloading,_that.includePrerelease,_that.customChannels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String updateChannel,  bool autoUpdate,  bool updateWhileDownloading,  bool includePrerelease, @JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson)  List<UpdateChannel> customChannels)?  $default,) {final _that = this;
switch (_that) {
case _UpdatingSettings() when $default != null:
return $default(_that.updateChannel,_that.autoUpdate,_that.updateWhileDownloading,_that.includePrerelease,_that.customChannels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatingSettings implements UpdatingSettings {
  const _UpdatingSettings({this.updateChannel = 'stable', this.autoUpdate = false, this.updateWhileDownloading = false, this.includePrerelease = false, @JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson)  List<UpdateChannel> customChannels = const <UpdateChannel>[]}): _customChannels = customChannels;
  factory _UpdatingSettings.fromJson(Map<String, dynamic> json) => _$UpdatingSettingsFromJson(json);

/// stable | nightly | master
@override@JsonKey() final  String updateChannel;
@override@JsonKey() final  bool autoUpdate;
@override@JsonKey() final  bool updateWhileDownloading;
@override@JsonKey() final  bool includePrerelease;
 final  List<UpdateChannel> _customChannels;
@override@JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson) List<UpdateChannel> get customChannels {
  if (_customChannels is EqualUnmodifiableListView) return _customChannels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customChannels);
}


/// Create a copy of UpdatingSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatingSettingsCopyWith<_UpdatingSettings> get copyWith => __$UpdatingSettingsCopyWithImpl<_UpdatingSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatingSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatingSettings&&(identical(other.updateChannel, updateChannel) || other.updateChannel == updateChannel)&&(identical(other.autoUpdate, autoUpdate) || other.autoUpdate == autoUpdate)&&(identical(other.updateWhileDownloading, updateWhileDownloading) || other.updateWhileDownloading == updateWhileDownloading)&&(identical(other.includePrerelease, includePrerelease) || other.includePrerelease == includePrerelease)&&const DeepCollectionEquality().equals(other.customChannels, _customChannels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,updateChannel,autoUpdate,updateWhileDownloading,includePrerelease,const DeepCollectionEquality().hash(_customChannels));
}

@override
String toString() {
    return 'UpdatingSettings(updateChannel: $updateChannel, autoUpdate: $autoUpdate, updateWhileDownloading: $updateWhileDownloading, includePrerelease: $includePrerelease, customChannels: $customChannels)';
}


}

/// @nodoc
abstract mixin class _$UpdatingSettingsCopyWith<$Res> implements $UpdatingSettingsCopyWith<$Res> {
  factory _$UpdatingSettingsCopyWith(_UpdatingSettings value, $Res Function(_UpdatingSettings) _then) = __$UpdatingSettingsCopyWithImpl;
@override @useResult
$Res call({
 String updateChannel, bool autoUpdate, bool updateWhileDownloading, bool includePrerelease,@JsonKey(fromJson: _updateChannelsFromJson, toJson: _updateChannelsToJson) List<UpdateChannel> customChannels
});




}
/// @nodoc
class __$UpdatingSettingsCopyWithImpl<$Res>
    implements _$UpdatingSettingsCopyWith<$Res> {
  __$UpdatingSettingsCopyWithImpl(this._self, this._then);

  final _UpdatingSettings _self;
  final $Res Function(_UpdatingSettings) _then;

/// Create a copy of UpdatingSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updateChannel = null,Object? autoUpdate = null,Object? updateWhileDownloading = null,Object? includePrerelease = null,Object? customChannels = null,}) {
  return _then(_UpdatingSettings(
updateChannel: null == updateChannel ? _self.updateChannel : updateChannel // ignore: cast_nullable_to_non_nullable
as String,autoUpdate: null == autoUpdate ? _self.autoUpdate : autoUpdate // ignore: cast_nullable_to_non_nullable
as bool,updateWhileDownloading: null == updateWhileDownloading ? _self.updateWhileDownloading : updateWhileDownloading // ignore: cast_nullable_to_non_nullable
as bool,includePrerelease: null == includePrerelease ? _self.includePrerelease : includePrerelease // ignore: cast_nullable_to_non_nullable
as bool,customChannels: null == customChannels ? _self._customChannels : customChannels // ignore: cast_nullable_to_non_nullable
as List<UpdateChannel>,
  ));
}


}


/// @nodoc
mixin _$UpdateChannel {

 String get name; String get repo;
/// Create a copy of UpdateChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateChannelCopyWith<UpdateChannel> get copyWith => _$UpdateChannelCopyWithImpl<UpdateChannel>(this as UpdateChannel, _$identity);

  /// Serializes this UpdateChannel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateChannel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateChannel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.repo, _this.repo) || other.repo == _this.repo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateChannel;
  return Object.hash(runtimeType,_this.name,_this.repo);
}

@override
String toString() {
  final _this = this as UpdateChannel;
  return 'UpdateChannel(name: ${_this.name}, repo: ${_this.repo})';
}


}

/// @nodoc
abstract mixin class $UpdateChannelCopyWith<$Res>  {
  factory $UpdateChannelCopyWith(UpdateChannel value, $Res Function(UpdateChannel) _then) = _$UpdateChannelCopyWithImpl;
@useResult
$Res call({
 String name, String repo
});




}
/// @nodoc
class _$UpdateChannelCopyWithImpl<$Res>
    implements $UpdateChannelCopyWith<$Res> {
  _$UpdateChannelCopyWithImpl(this._self, this._then);

  final UpdateChannel _self;
  final $Res Function(UpdateChannel) _then;

/// Create a copy of UpdateChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? repo = null,}) {
  return _then(UpdateChannel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,repo: null == repo ? _self.repo : repo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateChannel].
extension UpdateChannelPatterns on UpdateChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateChannel value)  $default,){
final _that = this;
switch (_that) {
case _UpdateChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateChannel value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String repo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateChannel() when $default != null:
return $default(_that.name,_that.repo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String repo)  $default,) {final _that = this;
switch (_that) {
case _UpdateChannel():
return $default(_that.name,_that.repo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String repo)?  $default,) {final _that = this;
switch (_that) {
case _UpdateChannel() when $default != null:
return $default(_that.name,_that.repo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateChannel implements UpdateChannel {
  const _UpdateChannel({required this.name, required this.repo});
  factory _UpdateChannel.fromJson(Map<String, dynamic> json) => _$UpdateChannelFromJson(json);

@override final  String name;
@override final  String repo;

/// Create a copy of UpdateChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateChannelCopyWith<_UpdateChannel> get copyWith => __$UpdateChannelCopyWithImpl<_UpdateChannel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateChannelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateChannel&&(identical(other.name, name) || other.name == name)&&(identical(other.repo, repo) || other.repo == repo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,repo);
}

@override
String toString() {
    return 'UpdateChannel(name: $name, repo: $repo)';
}


}

/// @nodoc
abstract mixin class _$UpdateChannelCopyWith<$Res> implements $UpdateChannelCopyWith<$Res> {
  factory _$UpdateChannelCopyWith(_UpdateChannel value, $Res Function(_UpdateChannel) _then) = __$UpdateChannelCopyWithImpl;
@override @useResult
$Res call({
 String name, String repo
});




}
/// @nodoc
class __$UpdateChannelCopyWithImpl<$Res>
    implements _$UpdateChannelCopyWith<$Res> {
  __$UpdateChannelCopyWithImpl(this._self, this._then);

  final _UpdateChannel _self;
  final $Res Function(_UpdateChannel) _then;

/// Create a copy of UpdateChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? repo = null,}) {
  return _then(_UpdateChannel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,repo: null == repo ? _self.repo : repo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppSettings {

/// Empty means auto-detect (bundled `bin/yt-dlp`, then PATH).
 String get ytDlpPath; String get ffmpegPath; String get aria2cPath;/// Opt-in: aria2c gives coarse progress and is skipped for fragmented
/// formats, so the native downloader stays the default.
 bool get useAria2c; String get outputDirectory; String get themeMode; String get contrastLevel;/// UI language code, or 'system' to follow the platform locale.
 String get locale; bool get dynamicColor;/// Download manager settings. Defaults are design decisions (not M3).
 bool get autoRetry; int get maxRetries; int get maxConcurrent; bool get notifications;/// Filename template for yt-dlp's --output-template.
 String get filenameTemplate;/// Quick download mode: skip inspection, use best format.
 bool get quickDownloadMode;/// Incognito mode: don't save history.
 bool get incognitoMode;/// Navigation destination order (empty = default).
 List<String> get navOrder;/// Library layout: 0=list, 1=grid, 2=compact.
 int get libraryLayout;/// Adaptive pane preferences. From M3 (layout.md): supporting-pane widths
/// snap to 360dp (expanded) / 412dp (large) and resize preferences persist.
/// `null` means "use the breakpoint default".
/// "My design decision (not in M3)": fully collapsing a pane is allowed.
 double? get supportingPaneWidth; bool get supportingPaneCollapsed;/// "My design decision (not in M3)": `auto` follows the width breakpoint
/// (expanded rail at 1600dp+); `collapsed` and `expanded` override it.
/// The expanded rail replaces the deprecated navigation drawer in M3
/// Expressive (components/navigation.md).
 String get railMode;/// "My design decision (not in M3)": opt in to a side-sheet format picker
/// on large/extra-large windows. Off keeps the bottom-sheet design decision
/// documented in the README.
 bool get sideSheetFormatPicker;/// Saved command templates.
@JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson) List<CommandTemplate> get commandTemplates;/// Automatic weekly backups.
 bool get autoBackup;/// Saved cookies files (Netscape format) used by yt-dlp.
@JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson) List<CookieProfile> get cookies;/// Grouped option defaults. Nested keys are absent in older backups and
/// are filled from these defaults by the generated JSON decoder.
@JsonKey(fromJson: _processingFromJson, toJson: _toJson) ProcessingSettings get processing;@JsonKey(fromJson: _networkFromJson, toJson: _toJson) NetworkSettings get network;@JsonKey(fromJson: _behaviorFromJson, toJson: _toJson) BehaviorSettings get behavior;@JsonKey(fromJson: _formatFromJson, toJson: _toJson) FormatSettings get format;@JsonKey(fromJson: _updatingFromJson, toJson: _toJson) UpdatingSettings get updating;/// "My design decision (not in M3)": built-in PO token provider
/// generates YouTube PO tokens via a local server before each download.
 bool get poTokenEnabled; int get poTokenPort;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.ytDlpPath, _this.ytDlpPath) || other.ytDlpPath == _this.ytDlpPath)&&(identical(other.ffmpegPath, _this.ffmpegPath) || other.ffmpegPath == _this.ffmpegPath)&&(identical(other.aria2cPath, _this.aria2cPath) || other.aria2cPath == _this.aria2cPath)&&(identical(other.useAria2c, _this.useAria2c) || other.useAria2c == _this.useAria2c)&&(identical(other.outputDirectory, _this.outputDirectory) || other.outputDirectory == _this.outputDirectory)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.contrastLevel, _this.contrastLevel) || other.contrastLevel == _this.contrastLevel)&&(identical(other.locale, _this.locale) || other.locale == _this.locale)&&(identical(other.dynamicColor, _this.dynamicColor) || other.dynamicColor == _this.dynamicColor)&&(identical(other.autoRetry, _this.autoRetry) || other.autoRetry == _this.autoRetry)&&(identical(other.maxRetries, _this.maxRetries) || other.maxRetries == _this.maxRetries)&&(identical(other.maxConcurrent, _this.maxConcurrent) || other.maxConcurrent == _this.maxConcurrent)&&(identical(other.notifications, _this.notifications) || other.notifications == _this.notifications)&&(identical(other.filenameTemplate, _this.filenameTemplate) || other.filenameTemplate == _this.filenameTemplate)&&(identical(other.quickDownloadMode, _this.quickDownloadMode) || other.quickDownloadMode == _this.quickDownloadMode)&&(identical(other.incognitoMode, _this.incognitoMode) || other.incognitoMode == _this.incognitoMode)&&const DeepCollectionEquality().equals(other.navOrder, _this.navOrder)&&(identical(other.libraryLayout, _this.libraryLayout) || other.libraryLayout == _this.libraryLayout)&&(identical(other.supportingPaneWidth, _this.supportingPaneWidth) || other.supportingPaneWidth == _this.supportingPaneWidth)&&(identical(other.supportingPaneCollapsed, _this.supportingPaneCollapsed) || other.supportingPaneCollapsed == _this.supportingPaneCollapsed)&&(identical(other.railMode, _this.railMode) || other.railMode == _this.railMode)&&(identical(other.sideSheetFormatPicker, _this.sideSheetFormatPicker) || other.sideSheetFormatPicker == _this.sideSheetFormatPicker)&&const DeepCollectionEquality().equals(other.commandTemplates, _this.commandTemplates)&&(identical(other.autoBackup, _this.autoBackup) || other.autoBackup == _this.autoBackup)&&const DeepCollectionEquality().equals(other.cookies, _this.cookies)&&(identical(other.processing, _this.processing) || other.processing == _this.processing)&&(identical(other.network, _this.network) || other.network == _this.network)&&(identical(other.behavior, _this.behavior) || other.behavior == _this.behavior)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.updating, _this.updating) || other.updating == _this.updating)&&(identical(other.poTokenEnabled, _this.poTokenEnabled) || other.poTokenEnabled == _this.poTokenEnabled)&&(identical(other.poTokenPort, _this.poTokenPort) || other.poTokenPort == _this.poTokenPort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hashAll([runtimeType,_this.ytDlpPath,_this.ffmpegPath,_this.aria2cPath,_this.useAria2c,_this.outputDirectory,_this.themeMode,_this.contrastLevel,_this.locale,_this.dynamicColor,_this.autoRetry,_this.maxRetries,_this.maxConcurrent,_this.notifications,_this.filenameTemplate,_this.quickDownloadMode,_this.incognitoMode,const DeepCollectionEquality().hash(_this.navOrder),_this.libraryLayout,_this.supportingPaneWidth,_this.supportingPaneCollapsed,_this.railMode,_this.sideSheetFormatPicker,const DeepCollectionEquality().hash(_this.commandTemplates),_this.autoBackup,const DeepCollectionEquality().hash(_this.cookies),_this.processing,_this.network,_this.behavior,_this.format,_this.updating,_this.poTokenEnabled,_this.poTokenPort]);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(ytDlpPath: ${_this.ytDlpPath}, ffmpegPath: ${_this.ffmpegPath}, aria2cPath: ${_this.aria2cPath}, useAria2c: ${_this.useAria2c}, outputDirectory: ${_this.outputDirectory}, themeMode: ${_this.themeMode}, contrastLevel: ${_this.contrastLevel}, locale: ${_this.locale}, dynamicColor: ${_this.dynamicColor}, autoRetry: ${_this.autoRetry}, maxRetries: ${_this.maxRetries}, maxConcurrent: ${_this.maxConcurrent}, notifications: ${_this.notifications}, filenameTemplate: ${_this.filenameTemplate}, quickDownloadMode: ${_this.quickDownloadMode}, incognitoMode: ${_this.incognitoMode}, navOrder: ${_this.navOrder}, libraryLayout: ${_this.libraryLayout}, supportingPaneWidth: ${_this.supportingPaneWidth}, supportingPaneCollapsed: ${_this.supportingPaneCollapsed}, railMode: ${_this.railMode}, sideSheetFormatPicker: ${_this.sideSheetFormatPicker}, commandTemplates: ${_this.commandTemplates}, autoBackup: ${_this.autoBackup}, cookies: ${_this.cookies}, processing: ${_this.processing}, network: ${_this.network}, behavior: ${_this.behavior}, format: ${_this.format}, updating: ${_this.updating}, poTokenEnabled: ${_this.poTokenEnabled}, poTokenPort: ${_this.poTokenPort})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 String ytDlpPath, String ffmpegPath, String aria2cPath, bool useAria2c, String outputDirectory, String themeMode, String contrastLevel, String locale, bool dynamicColor, bool autoRetry, int maxRetries, int maxConcurrent, bool notifications, String filenameTemplate, bool quickDownloadMode, bool incognitoMode, List<String> navOrder, int libraryLayout, double? supportingPaneWidth, bool supportingPaneCollapsed, String railMode, bool sideSheetFormatPicker,@JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson) List<CommandTemplate> commandTemplates, bool autoBackup,@JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson) List<CookieProfile> cookies,@JsonKey(fromJson: _processingFromJson, toJson: _toJson) ProcessingSettings processing,@JsonKey(fromJson: _networkFromJson, toJson: _toJson) NetworkSettings network,@JsonKey(fromJson: _behaviorFromJson, toJson: _toJson) BehaviorSettings behavior,@JsonKey(fromJson: _formatFromJson, toJson: _toJson) FormatSettings format,@JsonKey(fromJson: _updatingFromJson, toJson: _toJson) UpdatingSettings updating, bool poTokenEnabled, int poTokenPort
});


$ProcessingSettingsCopyWith<$Res> get processing;$NetworkSettingsCopyWith<$Res> get network;$BehaviorSettingsCopyWith<$Res> get behavior;$FormatSettingsCopyWith<$Res> get format;$UpdatingSettingsCopyWith<$Res> get updating;

}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ytDlpPath = null,Object? ffmpegPath = null,Object? aria2cPath = null,Object? useAria2c = null,Object? outputDirectory = null,Object? themeMode = null,Object? contrastLevel = null,Object? locale = null,Object? dynamicColor = null,Object? autoRetry = null,Object? maxRetries = null,Object? maxConcurrent = null,Object? notifications = null,Object? filenameTemplate = null,Object? quickDownloadMode = null,Object? incognitoMode = null,Object? navOrder = null,Object? libraryLayout = null,Object? supportingPaneWidth = freezed,Object? supportingPaneCollapsed = null,Object? railMode = null,Object? sideSheetFormatPicker = null,Object? commandTemplates = null,Object? autoBackup = null,Object? cookies = null,Object? processing = null,Object? network = null,Object? behavior = null,Object? format = null,Object? updating = null,Object? poTokenEnabled = null,Object? poTokenPort = null,}) {
  return _then(AppSettings(
ytDlpPath: null == ytDlpPath ? _self.ytDlpPath : ytDlpPath // ignore: cast_nullable_to_non_nullable
as String,ffmpegPath: null == ffmpegPath ? _self.ffmpegPath : ffmpegPath // ignore: cast_nullable_to_non_nullable
as String,aria2cPath: null == aria2cPath ? _self.aria2cPath : aria2cPath // ignore: cast_nullable_to_non_nullable
as String,useAria2c: null == useAria2c ? _self.useAria2c : useAria2c // ignore: cast_nullable_to_non_nullable
as bool,outputDirectory: null == outputDirectory ? _self.outputDirectory : outputDirectory // ignore: cast_nullable_to_non_nullable
as String,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,contrastLevel: null == contrastLevel ? _self.contrastLevel : contrastLevel // ignore: cast_nullable_to_non_nullable
as String,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,dynamicColor: null == dynamicColor ? _self.dynamicColor : dynamicColor // ignore: cast_nullable_to_non_nullable
as bool,autoRetry: null == autoRetry ? _self.autoRetry : autoRetry // ignore: cast_nullable_to_non_nullable
as bool,maxRetries: null == maxRetries ? _self.maxRetries : maxRetries // ignore: cast_nullable_to_non_nullable
as int,maxConcurrent: null == maxConcurrent ? _self.maxConcurrent : maxConcurrent // ignore: cast_nullable_to_non_nullable
as int,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as bool,filenameTemplate: null == filenameTemplate ? _self.filenameTemplate : filenameTemplate // ignore: cast_nullable_to_non_nullable
as String,quickDownloadMode: null == quickDownloadMode ? _self.quickDownloadMode : quickDownloadMode // ignore: cast_nullable_to_non_nullable
as bool,incognitoMode: null == incognitoMode ? _self.incognitoMode : incognitoMode // ignore: cast_nullable_to_non_nullable
as bool,navOrder: null == navOrder ? _self.navOrder : navOrder // ignore: cast_nullable_to_non_nullable
as List<String>,libraryLayout: null == libraryLayout ? _self.libraryLayout : libraryLayout // ignore: cast_nullable_to_non_nullable
as int,supportingPaneWidth: freezed == supportingPaneWidth ? _self.supportingPaneWidth : supportingPaneWidth // ignore: cast_nullable_to_non_nullable
as double?,supportingPaneCollapsed: null == supportingPaneCollapsed ? _self.supportingPaneCollapsed : supportingPaneCollapsed // ignore: cast_nullable_to_non_nullable
as bool,railMode: null == railMode ? _self.railMode : railMode // ignore: cast_nullable_to_non_nullable
as String,sideSheetFormatPicker: null == sideSheetFormatPicker ? _self.sideSheetFormatPicker : sideSheetFormatPicker // ignore: cast_nullable_to_non_nullable
as bool,commandTemplates: null == commandTemplates ? _self.commandTemplates : commandTemplates // ignore: cast_nullable_to_non_nullable
as List<CommandTemplate>,autoBackup: null == autoBackup ? _self.autoBackup : autoBackup // ignore: cast_nullable_to_non_nullable
as bool,cookies: null == cookies ? _self.cookies : cookies // ignore: cast_nullable_to_non_nullable
as List<CookieProfile>,processing: null == processing ? _self.processing : processing // ignore: cast_nullable_to_non_nullable
as ProcessingSettings,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as NetworkSettings,behavior: null == behavior ? _self.behavior : behavior // ignore: cast_nullable_to_non_nullable
as BehaviorSettings,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as FormatSettings,updating: null == updating ? _self.updating : updating // ignore: cast_nullable_to_non_nullable
as UpdatingSettings,poTokenEnabled: null == poTokenEnabled ? _self.poTokenEnabled : poTokenEnabled // ignore: cast_nullable_to_non_nullable
as bool,poTokenPort: null == poTokenPort ? _self.poTokenPort : poTokenPort // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProcessingSettingsCopyWith<$Res> get processing {
  
  return $ProcessingSettingsCopyWith<$Res>(_self.processing, (value) {
    return _then(_self.copyWith(processing: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkSettingsCopyWith<$Res> get network {
  
  return $NetworkSettingsCopyWith<$Res>(_self.network, (value) {
    return _then(_self.copyWith(network: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BehaviorSettingsCopyWith<$Res> get behavior {
  
  return $BehaviorSettingsCopyWith<$Res>(_self.behavior, (value) {
    return _then(_self.copyWith(behavior: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormatSettingsCopyWith<$Res> get format {
  
  return $FormatSettingsCopyWith<$Res>(_self.format, (value) {
    return _then(_self.copyWith(format: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdatingSettingsCopyWith<$Res> get updating {
  
  return $UpdatingSettingsCopyWith<$Res>(_self.updating, (value) {
    return _then(_self.copyWith(updating: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ytDlpPath,  String ffmpegPath,  String aria2cPath,  bool useAria2c,  String outputDirectory,  String themeMode,  String contrastLevel,  String locale,  bool dynamicColor,  bool autoRetry,  int maxRetries,  int maxConcurrent,  bool notifications,  String filenameTemplate,  bool quickDownloadMode,  bool incognitoMode,  List<String> navOrder,  int libraryLayout,  double? supportingPaneWidth,  bool supportingPaneCollapsed,  String railMode,  bool sideSheetFormatPicker, @JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson)  List<CommandTemplate> commandTemplates,  bool autoBackup, @JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson)  List<CookieProfile> cookies, @JsonKey(fromJson: _processingFromJson, toJson: _toJson)  ProcessingSettings processing, @JsonKey(fromJson: _networkFromJson, toJson: _toJson)  NetworkSettings network, @JsonKey(fromJson: _behaviorFromJson, toJson: _toJson)  BehaviorSettings behavior, @JsonKey(fromJson: _formatFromJson, toJson: _toJson)  FormatSettings format, @JsonKey(fromJson: _updatingFromJson, toJson: _toJson)  UpdatingSettings updating,  bool poTokenEnabled,  int poTokenPort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.ytDlpPath,_that.ffmpegPath,_that.aria2cPath,_that.useAria2c,_that.outputDirectory,_that.themeMode,_that.contrastLevel,_that.locale,_that.dynamicColor,_that.autoRetry,_that.maxRetries,_that.maxConcurrent,_that.notifications,_that.filenameTemplate,_that.quickDownloadMode,_that.incognitoMode,_that.navOrder,_that.libraryLayout,_that.supportingPaneWidth,_that.supportingPaneCollapsed,_that.railMode,_that.sideSheetFormatPicker,_that.commandTemplates,_that.autoBackup,_that.cookies,_that.processing,_that.network,_that.behavior,_that.format,_that.updating,_that.poTokenEnabled,_that.poTokenPort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ytDlpPath,  String ffmpegPath,  String aria2cPath,  bool useAria2c,  String outputDirectory,  String themeMode,  String contrastLevel,  String locale,  bool dynamicColor,  bool autoRetry,  int maxRetries,  int maxConcurrent,  bool notifications,  String filenameTemplate,  bool quickDownloadMode,  bool incognitoMode,  List<String> navOrder,  int libraryLayout,  double? supportingPaneWidth,  bool supportingPaneCollapsed,  String railMode,  bool sideSheetFormatPicker, @JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson)  List<CommandTemplate> commandTemplates,  bool autoBackup, @JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson)  List<CookieProfile> cookies, @JsonKey(fromJson: _processingFromJson, toJson: _toJson)  ProcessingSettings processing, @JsonKey(fromJson: _networkFromJson, toJson: _toJson)  NetworkSettings network, @JsonKey(fromJson: _behaviorFromJson, toJson: _toJson)  BehaviorSettings behavior, @JsonKey(fromJson: _formatFromJson, toJson: _toJson)  FormatSettings format, @JsonKey(fromJson: _updatingFromJson, toJson: _toJson)  UpdatingSettings updating,  bool poTokenEnabled,  int poTokenPort)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.ytDlpPath,_that.ffmpegPath,_that.aria2cPath,_that.useAria2c,_that.outputDirectory,_that.themeMode,_that.contrastLevel,_that.locale,_that.dynamicColor,_that.autoRetry,_that.maxRetries,_that.maxConcurrent,_that.notifications,_that.filenameTemplate,_that.quickDownloadMode,_that.incognitoMode,_that.navOrder,_that.libraryLayout,_that.supportingPaneWidth,_that.supportingPaneCollapsed,_that.railMode,_that.sideSheetFormatPicker,_that.commandTemplates,_that.autoBackup,_that.cookies,_that.processing,_that.network,_that.behavior,_that.format,_that.updating,_that.poTokenEnabled,_that.poTokenPort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ytDlpPath,  String ffmpegPath,  String aria2cPath,  bool useAria2c,  String outputDirectory,  String themeMode,  String contrastLevel,  String locale,  bool dynamicColor,  bool autoRetry,  int maxRetries,  int maxConcurrent,  bool notifications,  String filenameTemplate,  bool quickDownloadMode,  bool incognitoMode,  List<String> navOrder,  int libraryLayout,  double? supportingPaneWidth,  bool supportingPaneCollapsed,  String railMode,  bool sideSheetFormatPicker, @JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson)  List<CommandTemplate> commandTemplates,  bool autoBackup, @JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson)  List<CookieProfile> cookies, @JsonKey(fromJson: _processingFromJson, toJson: _toJson)  ProcessingSettings processing, @JsonKey(fromJson: _networkFromJson, toJson: _toJson)  NetworkSettings network, @JsonKey(fromJson: _behaviorFromJson, toJson: _toJson)  BehaviorSettings behavior, @JsonKey(fromJson: _formatFromJson, toJson: _toJson)  FormatSettings format, @JsonKey(fromJson: _updatingFromJson, toJson: _toJson)  UpdatingSettings updating,  bool poTokenEnabled,  int poTokenPort)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.ytDlpPath,_that.ffmpegPath,_that.aria2cPath,_that.useAria2c,_that.outputDirectory,_that.themeMode,_that.contrastLevel,_that.locale,_that.dynamicColor,_that.autoRetry,_that.maxRetries,_that.maxConcurrent,_that.notifications,_that.filenameTemplate,_that.quickDownloadMode,_that.incognitoMode,_that.navOrder,_that.libraryLayout,_that.supportingPaneWidth,_that.supportingPaneCollapsed,_that.railMode,_that.sideSheetFormatPicker,_that.commandTemplates,_that.autoBackup,_that.cookies,_that.processing,_that.network,_that.behavior,_that.format,_that.updating,_that.poTokenEnabled,_that.poTokenPort);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.ytDlpPath = '', this.ffmpegPath = '', this.aria2cPath = '', this.useAria2c = false, this.outputDirectory = '', this.themeMode = 'system', this.contrastLevel = 'standard', this.locale = 'system', this.dynamicColor = true, this.autoRetry = true, this.maxRetries = 2, this.maxConcurrent = 1, this.notifications = true, this.filenameTemplate = '%(title)s.%(ext)s', this.quickDownloadMode = false, this.incognitoMode = false,  List<String> navOrder = const <String>[], this.libraryLayout = 1, this.supportingPaneWidth, this.supportingPaneCollapsed = false, this.railMode = 'auto', this.sideSheetFormatPicker = false, @JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson)  List<CommandTemplate> commandTemplates = const <CommandTemplate>[], this.autoBackup = false, @JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson)  List<CookieProfile> cookies = const <CookieProfile>[], @JsonKey(fromJson: _processingFromJson, toJson: _toJson) this.processing = const ProcessingSettings(), @JsonKey(fromJson: _networkFromJson, toJson: _toJson) this.network = const NetworkSettings(), @JsonKey(fromJson: _behaviorFromJson, toJson: _toJson) this.behavior = const BehaviorSettings(), @JsonKey(fromJson: _formatFromJson, toJson: _toJson) this.format = const FormatSettings(), @JsonKey(fromJson: _updatingFromJson, toJson: _toJson) this.updating = const UpdatingSettings(), this.poTokenEnabled = false, this.poTokenPort = 0}): _navOrder = navOrder,_commandTemplates = commandTemplates,_cookies = cookies;
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

/// Empty means auto-detect (bundled `bin/yt-dlp`, then PATH).
@override@JsonKey() final  String ytDlpPath;
@override@JsonKey() final  String ffmpegPath;
@override@JsonKey() final  String aria2cPath;
/// Opt-in: aria2c gives coarse progress and is skipped for fragmented
/// formats, so the native downloader stays the default.
@override@JsonKey() final  bool useAria2c;
@override@JsonKey() final  String outputDirectory;
@override@JsonKey() final  String themeMode;
@override@JsonKey() final  String contrastLevel;
/// UI language code, or 'system' to follow the platform locale.
@override@JsonKey() final  String locale;
@override@JsonKey() final  bool dynamicColor;
/// Download manager settings. Defaults are design decisions (not M3).
@override@JsonKey() final  bool autoRetry;
@override@JsonKey() final  int maxRetries;
@override@JsonKey() final  int maxConcurrent;
@override@JsonKey() final  bool notifications;
/// Filename template for yt-dlp's --output-template.
@override@JsonKey() final  String filenameTemplate;
/// Quick download mode: skip inspection, use best format.
@override@JsonKey() final  bool quickDownloadMode;
/// Incognito mode: don't save history.
@override@JsonKey() final  bool incognitoMode;
/// Navigation destination order (empty = default).
 final  List<String> _navOrder;
/// Navigation destination order (empty = default).
@override@JsonKey() List<String> get navOrder {
  if (_navOrder is EqualUnmodifiableListView) return _navOrder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_navOrder);
}

/// Library layout: 0=list, 1=grid, 2=compact.
@override@JsonKey() final  int libraryLayout;
/// Adaptive pane preferences. From M3 (layout.md): supporting-pane widths
/// snap to 360dp (expanded) / 412dp (large) and resize preferences persist.
/// `null` means "use the breakpoint default".
/// "My design decision (not in M3)": fully collapsing a pane is allowed.
@override final  double? supportingPaneWidth;
@override@JsonKey() final  bool supportingPaneCollapsed;
/// "My design decision (not in M3)": `auto` follows the width breakpoint
/// (expanded rail at 1600dp+); `collapsed` and `expanded` override it.
/// The expanded rail replaces the deprecated navigation drawer in M3
/// Expressive (components/navigation.md).
@override@JsonKey() final  String railMode;
/// "My design decision (not in M3)": opt in to a side-sheet format picker
/// on large/extra-large windows. Off keeps the bottom-sheet design decision
/// documented in the README.
@override@JsonKey() final  bool sideSheetFormatPicker;
/// Saved command templates.
 final  List<CommandTemplate> _commandTemplates;
/// Saved command templates.
@override@JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson) List<CommandTemplate> get commandTemplates {
  if (_commandTemplates is EqualUnmodifiableListView) return _commandTemplates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commandTemplates);
}

/// Automatic weekly backups.
@override@JsonKey() final  bool autoBackup;
/// Saved cookies files (Netscape format) used by yt-dlp.
 final  List<CookieProfile> _cookies;
/// Saved cookies files (Netscape format) used by yt-dlp.
@override@JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson) List<CookieProfile> get cookies {
  if (_cookies is EqualUnmodifiableListView) return _cookies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cookies);
}

/// Grouped option defaults. Nested keys are absent in older backups and
/// are filled from these defaults by the generated JSON decoder.
@override@JsonKey(fromJson: _processingFromJson, toJson: _toJson) final  ProcessingSettings processing;
@override@JsonKey(fromJson: _networkFromJson, toJson: _toJson) final  NetworkSettings network;
@override@JsonKey(fromJson: _behaviorFromJson, toJson: _toJson) final  BehaviorSettings behavior;
@override@JsonKey(fromJson: _formatFromJson, toJson: _toJson) final  FormatSettings format;
@override@JsonKey(fromJson: _updatingFromJson, toJson: _toJson) final  UpdatingSettings updating;
/// "My design decision (not in M3)": built-in PO token provider
/// generates YouTube PO tokens via a local server before each download.
@override@JsonKey() final  bool poTokenEnabled;
@override@JsonKey() final  int poTokenPort;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.ytDlpPath, ytDlpPath) || other.ytDlpPath == ytDlpPath)&&(identical(other.ffmpegPath, ffmpegPath) || other.ffmpegPath == ffmpegPath)&&(identical(other.aria2cPath, aria2cPath) || other.aria2cPath == aria2cPath)&&(identical(other.useAria2c, useAria2c) || other.useAria2c == useAria2c)&&(identical(other.outputDirectory, outputDirectory) || other.outputDirectory == outputDirectory)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.contrastLevel, contrastLevel) || other.contrastLevel == contrastLevel)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.dynamicColor, dynamicColor) || other.dynamicColor == dynamicColor)&&(identical(other.autoRetry, autoRetry) || other.autoRetry == autoRetry)&&(identical(other.maxRetries, maxRetries) || other.maxRetries == maxRetries)&&(identical(other.maxConcurrent, maxConcurrent) || other.maxConcurrent == maxConcurrent)&&(identical(other.notifications, notifications) || other.notifications == notifications)&&(identical(other.filenameTemplate, filenameTemplate) || other.filenameTemplate == filenameTemplate)&&(identical(other.quickDownloadMode, quickDownloadMode) || other.quickDownloadMode == quickDownloadMode)&&(identical(other.incognitoMode, incognitoMode) || other.incognitoMode == incognitoMode)&&const DeepCollectionEquality().equals(other.navOrder, _navOrder)&&(identical(other.libraryLayout, libraryLayout) || other.libraryLayout == libraryLayout)&&(identical(other.supportingPaneWidth, supportingPaneWidth) || other.supportingPaneWidth == supportingPaneWidth)&&(identical(other.supportingPaneCollapsed, supportingPaneCollapsed) || other.supportingPaneCollapsed == supportingPaneCollapsed)&&(identical(other.railMode, railMode) || other.railMode == railMode)&&(identical(other.sideSheetFormatPicker, sideSheetFormatPicker) || other.sideSheetFormatPicker == sideSheetFormatPicker)&&const DeepCollectionEquality().equals(other.commandTemplates, _commandTemplates)&&(identical(other.autoBackup, autoBackup) || other.autoBackup == autoBackup)&&const DeepCollectionEquality().equals(other.cookies, _cookies)&&(identical(other.processing, processing) || other.processing == processing)&&(identical(other.network, network) || other.network == network)&&(identical(other.behavior, behavior) || other.behavior == behavior)&&(identical(other.format, format) || other.format == format)&&(identical(other.updating, updating) || other.updating == updating)&&(identical(other.poTokenEnabled, poTokenEnabled) || other.poTokenEnabled == poTokenEnabled)&&(identical(other.poTokenPort, poTokenPort) || other.poTokenPort == poTokenPort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,ytDlpPath,ffmpegPath,aria2cPath,useAria2c,outputDirectory,themeMode,contrastLevel,locale,dynamicColor,autoRetry,maxRetries,maxConcurrent,notifications,filenameTemplate,quickDownloadMode,incognitoMode,const DeepCollectionEquality().hash(_navOrder),libraryLayout,supportingPaneWidth,supportingPaneCollapsed,railMode,sideSheetFormatPicker,const DeepCollectionEquality().hash(_commandTemplates),autoBackup,const DeepCollectionEquality().hash(_cookies),processing,network,behavior,format,updating,poTokenEnabled,poTokenPort]);
}

@override
String toString() {
    return 'AppSettings(ytDlpPath: $ytDlpPath, ffmpegPath: $ffmpegPath, aria2cPath: $aria2cPath, useAria2c: $useAria2c, outputDirectory: $outputDirectory, themeMode: $themeMode, contrastLevel: $contrastLevel, locale: $locale, dynamicColor: $dynamicColor, autoRetry: $autoRetry, maxRetries: $maxRetries, maxConcurrent: $maxConcurrent, notifications: $notifications, filenameTemplate: $filenameTemplate, quickDownloadMode: $quickDownloadMode, incognitoMode: $incognitoMode, navOrder: $navOrder, libraryLayout: $libraryLayout, supportingPaneWidth: $supportingPaneWidth, supportingPaneCollapsed: $supportingPaneCollapsed, railMode: $railMode, sideSheetFormatPicker: $sideSheetFormatPicker, commandTemplates: $commandTemplates, autoBackup: $autoBackup, cookies: $cookies, processing: $processing, network: $network, behavior: $behavior, format: $format, updating: $updating, poTokenEnabled: $poTokenEnabled, poTokenPort: $poTokenPort)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 String ytDlpPath, String ffmpegPath, String aria2cPath, bool useAria2c, String outputDirectory, String themeMode, String contrastLevel, String locale, bool dynamicColor, bool autoRetry, int maxRetries, int maxConcurrent, bool notifications, String filenameTemplate, bool quickDownloadMode, bool incognitoMode, List<String> navOrder, int libraryLayout, double? supportingPaneWidth, bool supportingPaneCollapsed, String railMode, bool sideSheetFormatPicker,@JsonKey(fromJson: _commandTemplatesFromJson, toJson: _commandTemplatesToJson) List<CommandTemplate> commandTemplates, bool autoBackup,@JsonKey(fromJson: _cookieProfilesFromJson, toJson: _cookieProfilesToJson) List<CookieProfile> cookies,@JsonKey(fromJson: _processingFromJson, toJson: _toJson) ProcessingSettings processing,@JsonKey(fromJson: _networkFromJson, toJson: _toJson) NetworkSettings network,@JsonKey(fromJson: _behaviorFromJson, toJson: _toJson) BehaviorSettings behavior,@JsonKey(fromJson: _formatFromJson, toJson: _toJson) FormatSettings format,@JsonKey(fromJson: _updatingFromJson, toJson: _toJson) UpdatingSettings updating, bool poTokenEnabled, int poTokenPort
});


@override $ProcessingSettingsCopyWith<$Res> get processing;@override $NetworkSettingsCopyWith<$Res> get network;@override $BehaviorSettingsCopyWith<$Res> get behavior;@override $FormatSettingsCopyWith<$Res> get format;@override $UpdatingSettingsCopyWith<$Res> get updating;

}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ytDlpPath = null,Object? ffmpegPath = null,Object? aria2cPath = null,Object? useAria2c = null,Object? outputDirectory = null,Object? themeMode = null,Object? contrastLevel = null,Object? locale = null,Object? dynamicColor = null,Object? autoRetry = null,Object? maxRetries = null,Object? maxConcurrent = null,Object? notifications = null,Object? filenameTemplate = null,Object? quickDownloadMode = null,Object? incognitoMode = null,Object? navOrder = null,Object? libraryLayout = null,Object? supportingPaneWidth = freezed,Object? supportingPaneCollapsed = null,Object? railMode = null,Object? sideSheetFormatPicker = null,Object? commandTemplates = null,Object? autoBackup = null,Object? cookies = null,Object? processing = null,Object? network = null,Object? behavior = null,Object? format = null,Object? updating = null,Object? poTokenEnabled = null,Object? poTokenPort = null,}) {
  return _then(_AppSettings(
ytDlpPath: null == ytDlpPath ? _self.ytDlpPath : ytDlpPath // ignore: cast_nullable_to_non_nullable
as String,ffmpegPath: null == ffmpegPath ? _self.ffmpegPath : ffmpegPath // ignore: cast_nullable_to_non_nullable
as String,aria2cPath: null == aria2cPath ? _self.aria2cPath : aria2cPath // ignore: cast_nullable_to_non_nullable
as String,useAria2c: null == useAria2c ? _self.useAria2c : useAria2c // ignore: cast_nullable_to_non_nullable
as bool,outputDirectory: null == outputDirectory ? _self.outputDirectory : outputDirectory // ignore: cast_nullable_to_non_nullable
as String,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as String,contrastLevel: null == contrastLevel ? _self.contrastLevel : contrastLevel // ignore: cast_nullable_to_non_nullable
as String,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,dynamicColor: null == dynamicColor ? _self.dynamicColor : dynamicColor // ignore: cast_nullable_to_non_nullable
as bool,autoRetry: null == autoRetry ? _self.autoRetry : autoRetry // ignore: cast_nullable_to_non_nullable
as bool,maxRetries: null == maxRetries ? _self.maxRetries : maxRetries // ignore: cast_nullable_to_non_nullable
as int,maxConcurrent: null == maxConcurrent ? _self.maxConcurrent : maxConcurrent // ignore: cast_nullable_to_non_nullable
as int,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as bool,filenameTemplate: null == filenameTemplate ? _self.filenameTemplate : filenameTemplate // ignore: cast_nullable_to_non_nullable
as String,quickDownloadMode: null == quickDownloadMode ? _self.quickDownloadMode : quickDownloadMode // ignore: cast_nullable_to_non_nullable
as bool,incognitoMode: null == incognitoMode ? _self.incognitoMode : incognitoMode // ignore: cast_nullable_to_non_nullable
as bool,navOrder: null == navOrder ? _self._navOrder : navOrder // ignore: cast_nullable_to_non_nullable
as List<String>,libraryLayout: null == libraryLayout ? _self.libraryLayout : libraryLayout // ignore: cast_nullable_to_non_nullable
as int,supportingPaneWidth: freezed == supportingPaneWidth ? _self.supportingPaneWidth : supportingPaneWidth // ignore: cast_nullable_to_non_nullable
as double?,supportingPaneCollapsed: null == supportingPaneCollapsed ? _self.supportingPaneCollapsed : supportingPaneCollapsed // ignore: cast_nullable_to_non_nullable
as bool,railMode: null == railMode ? _self.railMode : railMode // ignore: cast_nullable_to_non_nullable
as String,sideSheetFormatPicker: null == sideSheetFormatPicker ? _self.sideSheetFormatPicker : sideSheetFormatPicker // ignore: cast_nullable_to_non_nullable
as bool,commandTemplates: null == commandTemplates ? _self._commandTemplates : commandTemplates // ignore: cast_nullable_to_non_nullable
as List<CommandTemplate>,autoBackup: null == autoBackup ? _self.autoBackup : autoBackup // ignore: cast_nullable_to_non_nullable
as bool,cookies: null == cookies ? _self._cookies : cookies // ignore: cast_nullable_to_non_nullable
as List<CookieProfile>,processing: null == processing ? _self.processing : processing // ignore: cast_nullable_to_non_nullable
as ProcessingSettings,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as NetworkSettings,behavior: null == behavior ? _self.behavior : behavior // ignore: cast_nullable_to_non_nullable
as BehaviorSettings,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as FormatSettings,updating: null == updating ? _self.updating : updating // ignore: cast_nullable_to_non_nullable
as UpdatingSettings,poTokenEnabled: null == poTokenEnabled ? _self.poTokenEnabled : poTokenEnabled // ignore: cast_nullable_to_non_nullable
as bool,poTokenPort: null == poTokenPort ? _self.poTokenPort : poTokenPort // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProcessingSettingsCopyWith<$Res> get processing {
  
  return $ProcessingSettingsCopyWith<$Res>(_self.processing, (value) {
    return _then(_self.copyWith(processing: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkSettingsCopyWith<$Res> get network {
  
  return $NetworkSettingsCopyWith<$Res>(_self.network, (value) {
    return _then(_self.copyWith(network: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BehaviorSettingsCopyWith<$Res> get behavior {
  
  return $BehaviorSettingsCopyWith<$Res>(_self.behavior, (value) {
    return _then(_self.copyWith(behavior: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormatSettingsCopyWith<$Res> get format {
  
  return $FormatSettingsCopyWith<$Res>(_self.format, (value) {
    return _then(_self.copyWith(format: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdatingSettingsCopyWith<$Res> get updating {
  
  return $UpdatingSettingsCopyWith<$Res>(_self.updating, (value) {
    return _then(_self.copyWith(updating: value));
  });
}
}


/// @nodoc
mixin _$CookieProfile {

 String get id; String get name; String get fileName; int get createdAt; String get userAgent;
/// Create a copy of CookieProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CookieProfileCopyWith<CookieProfile> get copyWith => _$CookieProfileCopyWithImpl<CookieProfile>(this as CookieProfile, _$identity);

  /// Serializes this CookieProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CookieProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CookieProfile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.userAgent, _this.userAgent) || other.userAgent == _this.userAgent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CookieProfile;
  return Object.hash(runtimeType,_this.id,_this.name,_this.fileName,_this.createdAt,_this.userAgent);
}

@override
String toString() {
  final _this = this as CookieProfile;
  return 'CookieProfile(id: ${_this.id}, name: ${_this.name}, fileName: ${_this.fileName}, createdAt: ${_this.createdAt}, userAgent: ${_this.userAgent})';
}


}

/// @nodoc
abstract mixin class $CookieProfileCopyWith<$Res>  {
  factory $CookieProfileCopyWith(CookieProfile value, $Res Function(CookieProfile) _then) = _$CookieProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, String fileName, int createdAt, String userAgent
});




}
/// @nodoc
class _$CookieProfileCopyWithImpl<$Res>
    implements $CookieProfileCopyWith<$Res> {
  _$CookieProfileCopyWithImpl(this._self, this._then);

  final CookieProfile _self;
  final $Res Function(CookieProfile) _then;

/// Create a copy of CookieProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? fileName = null,Object? createdAt = null,Object? userAgent = null,}) {
  return _then(CookieProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CookieProfile].
extension CookieProfilePatterns on CookieProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CookieProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CookieProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CookieProfile value)  $default,){
final _that = this;
switch (_that) {
case _CookieProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CookieProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CookieProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String fileName,  int createdAt,  String userAgent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CookieProfile() when $default != null:
return $default(_that.id,_that.name,_that.fileName,_that.createdAt,_that.userAgent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String fileName,  int createdAt,  String userAgent)  $default,) {final _that = this;
switch (_that) {
case _CookieProfile():
return $default(_that.id,_that.name,_that.fileName,_that.createdAt,_that.userAgent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String fileName,  int createdAt,  String userAgent)?  $default,) {final _that = this;
switch (_that) {
case _CookieProfile() when $default != null:
return $default(_that.id,_that.name,_that.fileName,_that.createdAt,_that.userAgent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CookieProfile implements CookieProfile {
  const _CookieProfile({required this.id, required this.name, required this.fileName, required this.createdAt, this.userAgent = ''});
  factory _CookieProfile.fromJson(Map<String, dynamic> json) => _$CookieProfileFromJson(json);

@override final  String id;
@override final  String name;
@override final  String fileName;
@override final  int createdAt;
@override@JsonKey() final  String userAgent;

/// Create a copy of CookieProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CookieProfileCopyWith<_CookieProfile> get copyWith => __$CookieProfileCopyWithImpl<_CookieProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CookieProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CookieProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,fileName,createdAt,userAgent);
}

@override
String toString() {
    return 'CookieProfile(id: $id, name: $name, fileName: $fileName, createdAt: $createdAt, userAgent: $userAgent)';
}


}

/// @nodoc
abstract mixin class _$CookieProfileCopyWith<$Res> implements $CookieProfileCopyWith<$Res> {
  factory _$CookieProfileCopyWith(_CookieProfile value, $Res Function(_CookieProfile) _then) = __$CookieProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String fileName, int createdAt, String userAgent
});




}
/// @nodoc
class __$CookieProfileCopyWithImpl<$Res>
    implements _$CookieProfileCopyWith<$Res> {
  __$CookieProfileCopyWithImpl(this._self, this._then);

  final _CookieProfile _self;
  final $Res Function(_CookieProfile) _then;

/// Create a copy of CookieProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? fileName = null,Object? createdAt = null,Object? userAgent = null,}) {
  return _then(_CookieProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,userAgent: null == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
