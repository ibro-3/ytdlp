// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DownloadConfig {

/// audio | video | command
 String get type;/// Full yt-dlp selector, or the id of a picked format.
 String get formatId; String get audioFormatId; String get container; String get title; String get author; String get filenameTemplate; bool get incognito;/// Extra raw yt-dlp arguments and command templates (their args are
/// appended to this string when the download is created).
 String get extraArgs; ProcessingSettings get processing; NetworkSettings get network; BehaviorSettings get behavior;
/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadConfigCopyWith<DownloadConfig> get copyWith => _$DownloadConfigCopyWithImpl<DownloadConfig>(this as DownloadConfig, _$identity);

  /// Serializes this DownloadConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DownloadConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadConfig&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.formatId, _this.formatId) || other.formatId == _this.formatId)&&(identical(other.audioFormatId, _this.audioFormatId) || other.audioFormatId == _this.audioFormatId)&&(identical(other.container, _this.container) || other.container == _this.container)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.author, _this.author) || other.author == _this.author)&&(identical(other.filenameTemplate, _this.filenameTemplate) || other.filenameTemplate == _this.filenameTemplate)&&(identical(other.incognito, _this.incognito) || other.incognito == _this.incognito)&&(identical(other.extraArgs, _this.extraArgs) || other.extraArgs == _this.extraArgs)&&(identical(other.processing, _this.processing) || other.processing == _this.processing)&&(identical(other.network, _this.network) || other.network == _this.network)&&(identical(other.behavior, _this.behavior) || other.behavior == _this.behavior));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DownloadConfig;
  return Object.hash(runtimeType,_this.type,_this.formatId,_this.audioFormatId,_this.container,_this.title,_this.author,_this.filenameTemplate,_this.incognito,_this.extraArgs,_this.processing,_this.network,_this.behavior);
}

@override
String toString() {
  final _this = this as DownloadConfig;
  return 'DownloadConfig(type: ${_this.type}, formatId: ${_this.formatId}, audioFormatId: ${_this.audioFormatId}, container: ${_this.container}, title: ${_this.title}, author: ${_this.author}, filenameTemplate: ${_this.filenameTemplate}, incognito: ${_this.incognito}, extraArgs: ${_this.extraArgs}, processing: ${_this.processing}, network: ${_this.network}, behavior: ${_this.behavior})';
}


}

/// @nodoc
abstract mixin class $DownloadConfigCopyWith<$Res>  {
  factory $DownloadConfigCopyWith(DownloadConfig value, $Res Function(DownloadConfig) _then) = _$DownloadConfigCopyWithImpl;
@useResult
$Res call({
 String type, String formatId, String audioFormatId, String container, String title, String author, String filenameTemplate, bool incognito, String extraArgs, ProcessingSettings processing, NetworkSettings network, BehaviorSettings behavior
});


$ProcessingSettingsCopyWith<$Res> get processing;$NetworkSettingsCopyWith<$Res> get network;$BehaviorSettingsCopyWith<$Res> get behavior;

}
/// @nodoc
class _$DownloadConfigCopyWithImpl<$Res>
    implements $DownloadConfigCopyWith<$Res> {
  _$DownloadConfigCopyWithImpl(this._self, this._then);

  final DownloadConfig _self;
  final $Res Function(DownloadConfig) _then;

/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? formatId = null,Object? audioFormatId = null,Object? container = null,Object? title = null,Object? author = null,Object? filenameTemplate = null,Object? incognito = null,Object? extraArgs = null,Object? processing = null,Object? network = null,Object? behavior = null,}) {
  return _then(DownloadConfig(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,formatId: null == formatId ? _self.formatId : formatId // ignore: cast_nullable_to_non_nullable
as String,audioFormatId: null == audioFormatId ? _self.audioFormatId : audioFormatId // ignore: cast_nullable_to_non_nullable
as String,container: null == container ? _self.container : container // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,filenameTemplate: null == filenameTemplate ? _self.filenameTemplate : filenameTemplate // ignore: cast_nullable_to_non_nullable
as String,incognito: null == incognito ? _self.incognito : incognito // ignore: cast_nullable_to_non_nullable
as bool,extraArgs: null == extraArgs ? _self.extraArgs : extraArgs // ignore: cast_nullable_to_non_nullable
as String,processing: null == processing ? _self.processing : processing // ignore: cast_nullable_to_non_nullable
as ProcessingSettings,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as NetworkSettings,behavior: null == behavior ? _self.behavior : behavior // ignore: cast_nullable_to_non_nullable
as BehaviorSettings,
  ));
}
/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProcessingSettingsCopyWith<$Res> get processing {
  
  return $ProcessingSettingsCopyWith<$Res>(_self.processing, (value) {
    return _then(_self.copyWith(processing: value));
  });
}/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkSettingsCopyWith<$Res> get network {
  
  return $NetworkSettingsCopyWith<$Res>(_self.network, (value) {
    return _then(_self.copyWith(network: value));
  });
}/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BehaviorSettingsCopyWith<$Res> get behavior {
  
  return $BehaviorSettingsCopyWith<$Res>(_self.behavior, (value) {
    return _then(_self.copyWith(behavior: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloadConfig].
extension DownloadConfigPatterns on DownloadConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadConfig value)  $default,){
final _that = this;
switch (_that) {
case _DownloadConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadConfig value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String formatId,  String audioFormatId,  String container,  String title,  String author,  String filenameTemplate,  bool incognito,  String extraArgs,  ProcessingSettings processing,  NetworkSettings network,  BehaviorSettings behavior)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadConfig() when $default != null:
return $default(_that.type,_that.formatId,_that.audioFormatId,_that.container,_that.title,_that.author,_that.filenameTemplate,_that.incognito,_that.extraArgs,_that.processing,_that.network,_that.behavior);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String formatId,  String audioFormatId,  String container,  String title,  String author,  String filenameTemplate,  bool incognito,  String extraArgs,  ProcessingSettings processing,  NetworkSettings network,  BehaviorSettings behavior)  $default,) {final _that = this;
switch (_that) {
case _DownloadConfig():
return $default(_that.type,_that.formatId,_that.audioFormatId,_that.container,_that.title,_that.author,_that.filenameTemplate,_that.incognito,_that.extraArgs,_that.processing,_that.network,_that.behavior);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String formatId,  String audioFormatId,  String container,  String title,  String author,  String filenameTemplate,  bool incognito,  String extraArgs,  ProcessingSettings processing,  NetworkSettings network,  BehaviorSettings behavior)?  $default,) {final _that = this;
switch (_that) {
case _DownloadConfig() when $default != null:
return $default(_that.type,_that.formatId,_that.audioFormatId,_that.container,_that.title,_that.author,_that.filenameTemplate,_that.incognito,_that.extraArgs,_that.processing,_that.network,_that.behavior);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DownloadConfig implements DownloadConfig {
  const _DownloadConfig({this.type = 'video', this.formatId = '', this.audioFormatId = '', this.container = '', this.title = '', this.author = '', this.filenameTemplate = '', this.incognito = false, this.extraArgs = '', required this.processing, required this.network, this.behavior = const BehaviorSettings()});
  factory _DownloadConfig.fromJson(Map<String, dynamic> json) => _$DownloadConfigFromJson(json);

/// audio | video | command
@override@JsonKey() final  String type;
/// Full yt-dlp selector, or the id of a picked format.
@override@JsonKey() final  String formatId;
@override@JsonKey() final  String audioFormatId;
@override@JsonKey() final  String container;
@override@JsonKey() final  String title;
@override@JsonKey() final  String author;
@override@JsonKey() final  String filenameTemplate;
@override@JsonKey() final  bool incognito;
/// Extra raw yt-dlp arguments and command templates (their args are
/// appended to this string when the download is created).
@override@JsonKey() final  String extraArgs;
@override final  ProcessingSettings processing;
@override final  NetworkSettings network;
@override@JsonKey() final  BehaviorSettings behavior;

/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadConfigCopyWith<_DownloadConfig> get copyWith => __$DownloadConfigCopyWithImpl<_DownloadConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DownloadConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadConfig&&(identical(other.type, type) || other.type == type)&&(identical(other.formatId, formatId) || other.formatId == formatId)&&(identical(other.audioFormatId, audioFormatId) || other.audioFormatId == audioFormatId)&&(identical(other.container, container) || other.container == container)&&(identical(other.title, title) || other.title == title)&&(identical(other.author, author) || other.author == author)&&(identical(other.filenameTemplate, filenameTemplate) || other.filenameTemplate == filenameTemplate)&&(identical(other.incognito, incognito) || other.incognito == incognito)&&(identical(other.extraArgs, extraArgs) || other.extraArgs == extraArgs)&&(identical(other.processing, processing) || other.processing == processing)&&(identical(other.network, network) || other.network == network)&&(identical(other.behavior, behavior) || other.behavior == behavior));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,formatId,audioFormatId,container,title,author,filenameTemplate,incognito,extraArgs,processing,network,behavior);
}

@override
String toString() {
    return 'DownloadConfig(type: $type, formatId: $formatId, audioFormatId: $audioFormatId, container: $container, title: $title, author: $author, filenameTemplate: $filenameTemplate, incognito: $incognito, extraArgs: $extraArgs, processing: $processing, network: $network, behavior: $behavior)';
}


}

/// @nodoc
abstract mixin class _$DownloadConfigCopyWith<$Res> implements $DownloadConfigCopyWith<$Res> {
  factory _$DownloadConfigCopyWith(_DownloadConfig value, $Res Function(_DownloadConfig) _then) = __$DownloadConfigCopyWithImpl;
@override @useResult
$Res call({
 String type, String formatId, String audioFormatId, String container, String title, String author, String filenameTemplate, bool incognito, String extraArgs, ProcessingSettings processing, NetworkSettings network, BehaviorSettings behavior
});


@override $ProcessingSettingsCopyWith<$Res> get processing;@override $NetworkSettingsCopyWith<$Res> get network;@override $BehaviorSettingsCopyWith<$Res> get behavior;

}
/// @nodoc
class __$DownloadConfigCopyWithImpl<$Res>
    implements _$DownloadConfigCopyWith<$Res> {
  __$DownloadConfigCopyWithImpl(this._self, this._then);

  final _DownloadConfig _self;
  final $Res Function(_DownloadConfig) _then;

/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? formatId = null,Object? audioFormatId = null,Object? container = null,Object? title = null,Object? author = null,Object? filenameTemplate = null,Object? incognito = null,Object? extraArgs = null,Object? processing = null,Object? network = null,Object? behavior = null,}) {
  return _then(_DownloadConfig(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,formatId: null == formatId ? _self.formatId : formatId // ignore: cast_nullable_to_non_nullable
as String,audioFormatId: null == audioFormatId ? _self.audioFormatId : audioFormatId // ignore: cast_nullable_to_non_nullable
as String,container: null == container ? _self.container : container // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,filenameTemplate: null == filenameTemplate ? _self.filenameTemplate : filenameTemplate // ignore: cast_nullable_to_non_nullable
as String,incognito: null == incognito ? _self.incognito : incognito // ignore: cast_nullable_to_non_nullable
as bool,extraArgs: null == extraArgs ? _self.extraArgs : extraArgs // ignore: cast_nullable_to_non_nullable
as String,processing: null == processing ? _self.processing : processing // ignore: cast_nullable_to_non_nullable
as ProcessingSettings,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as NetworkSettings,behavior: null == behavior ? _self.behavior : behavior // ignore: cast_nullable_to_non_nullable
as BehaviorSettings,
  ));
}

/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProcessingSettingsCopyWith<$Res> get processing {
  
  return $ProcessingSettingsCopyWith<$Res>(_self.processing, (value) {
    return _then(_self.copyWith(processing: value));
  });
}/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkSettingsCopyWith<$Res> get network {
  
  return $NetworkSettingsCopyWith<$Res>(_self.network, (value) {
    return _then(_self.copyWith(network: value));
  });
}/// Create a copy of DownloadConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BehaviorSettingsCopyWith<$Res> get behavior {
  
  return $BehaviorSettingsCopyWith<$Res>(_self.behavior, (value) {
    return _then(_self.copyWith(behavior: value));
  });
}
}

// dart format on
