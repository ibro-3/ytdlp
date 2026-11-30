// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FormatOption {

 String get id; String get label; String get extension; String get tier; int? get height; int? get width; int? get fps; String? get vcodec; String? get acodec; int? get bitrateKbps; String? get note; bool? get hasVideo; bool? get hasAudio; int? get fileSizeBytes;
/// Create a copy of FormatOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormatOptionCopyWith<FormatOption> get copyWith => _$FormatOptionCopyWithImpl<FormatOption>(this as FormatOption, _$identity);

  /// Serializes this FormatOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FormatOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormatOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.extension, _this.extension) || other.extension == _this.extension)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.fps, _this.fps) || other.fps == _this.fps)&&(identical(other.vcodec, _this.vcodec) || other.vcodec == _this.vcodec)&&(identical(other.acodec, _this.acodec) || other.acodec == _this.acodec)&&(identical(other.bitrateKbps, _this.bitrateKbps) || other.bitrateKbps == _this.bitrateKbps)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.hasVideo, _this.hasVideo) || other.hasVideo == _this.hasVideo)&&(identical(other.hasAudio, _this.hasAudio) || other.hasAudio == _this.hasAudio)&&(identical(other.fileSizeBytes, _this.fileSizeBytes) || other.fileSizeBytes == _this.fileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FormatOption;
  return Object.hash(runtimeType,_this.id,_this.label,_this.extension,_this.tier,_this.height,_this.width,_this.fps,_this.vcodec,_this.acodec,_this.bitrateKbps,_this.note,_this.hasVideo,_this.hasAudio,_this.fileSizeBytes);
}

@override
String toString() {
  final _this = this as FormatOption;
  return 'FormatOption(id: ${_this.id}, label: ${_this.label}, extension: ${_this.extension}, tier: ${_this.tier}, height: ${_this.height}, width: ${_this.width}, fps: ${_this.fps}, vcodec: ${_this.vcodec}, acodec: ${_this.acodec}, bitrateKbps: ${_this.bitrateKbps}, note: ${_this.note}, hasVideo: ${_this.hasVideo}, hasAudio: ${_this.hasAudio}, fileSizeBytes: ${_this.fileSizeBytes})';
}


}

/// @nodoc
abstract mixin class $FormatOptionCopyWith<$Res>  {
  factory $FormatOptionCopyWith(FormatOption value, $Res Function(FormatOption) _then) = _$FormatOptionCopyWithImpl;
@useResult
$Res call({
 String id, String label, String extension, String tier, int? height, int? width, int? fps, String? vcodec, String? acodec, int? bitrateKbps, String? note, bool? hasVideo, bool? hasAudio, int? fileSizeBytes
});




}
/// @nodoc
class _$FormatOptionCopyWithImpl<$Res>
    implements $FormatOptionCopyWith<$Res> {
  _$FormatOptionCopyWithImpl(this._self, this._then);

  final FormatOption _self;
  final $Res Function(FormatOption) _then;

/// Create a copy of FormatOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? extension = null,Object? tier = null,Object? height = freezed,Object? width = freezed,Object? fps = freezed,Object? vcodec = freezed,Object? acodec = freezed,Object? bitrateKbps = freezed,Object? note = freezed,Object? hasVideo = freezed,Object? hasAudio = freezed,Object? fileSizeBytes = freezed,}) {
  return _then(FormatOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,extension: null == extension ? _self.extension : extension // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,fps: freezed == fps ? _self.fps : fps // ignore: cast_nullable_to_non_nullable
as int?,vcodec: freezed == vcodec ? _self.vcodec : vcodec // ignore: cast_nullable_to_non_nullable
as String?,acodec: freezed == acodec ? _self.acodec : acodec // ignore: cast_nullable_to_non_nullable
as String?,bitrateKbps: freezed == bitrateKbps ? _self.bitrateKbps : bitrateKbps // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,hasVideo: freezed == hasVideo ? _self.hasVideo : hasVideo // ignore: cast_nullable_to_non_nullable
as bool?,hasAudio: freezed == hasAudio ? _self.hasAudio : hasAudio // ignore: cast_nullable_to_non_nullable
as bool?,fileSizeBytes: freezed == fileSizeBytes ? _self.fileSizeBytes : fileSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [FormatOption].
extension FormatOptionPatterns on FormatOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormatOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormatOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormatOption value)  $default,){
final _that = this;
switch (_that) {
case _FormatOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormatOption value)?  $default,){
final _that = this;
switch (_that) {
case _FormatOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String extension,  String tier,  int? height,  int? width,  int? fps,  String? vcodec,  String? acodec,  int? bitrateKbps,  String? note,  bool? hasVideo,  bool? hasAudio,  int? fileSizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormatOption() when $default != null:
return $default(_that.id,_that.label,_that.extension,_that.tier,_that.height,_that.width,_that.fps,_that.vcodec,_that.acodec,_that.bitrateKbps,_that.note,_that.hasVideo,_that.hasAudio,_that.fileSizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String extension,  String tier,  int? height,  int? width,  int? fps,  String? vcodec,  String? acodec,  int? bitrateKbps,  String? note,  bool? hasVideo,  bool? hasAudio,  int? fileSizeBytes)  $default,) {final _that = this;
switch (_that) {
case _FormatOption():
return $default(_that.id,_that.label,_that.extension,_that.tier,_that.height,_that.width,_that.fps,_that.vcodec,_that.acodec,_that.bitrateKbps,_that.note,_that.hasVideo,_that.hasAudio,_that.fileSizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String extension,  String tier,  int? height,  int? width,  int? fps,  String? vcodec,  String? acodec,  int? bitrateKbps,  String? note,  bool? hasVideo,  bool? hasAudio,  int? fileSizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _FormatOption() when $default != null:
return $default(_that.id,_that.label,_that.extension,_that.tier,_that.height,_that.width,_that.fps,_that.vcodec,_that.acodec,_that.bitrateKbps,_that.note,_that.hasVideo,_that.hasAudio,_that.fileSizeBytes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FormatOption extends FormatOption {
  const _FormatOption({required this.id, required this.label, required this.extension, required this.tier, this.height, this.width, this.fps, this.vcodec, this.acodec, this.bitrateKbps, this.note, this.hasVideo, this.hasAudio, this.fileSizeBytes}): super._();
  factory _FormatOption.fromJson(Map<String, dynamic> json) => _$FormatOptionFromJson(json);

@override final  String id;
@override final  String label;
@override final  String extension;
@override final  String tier;
@override final  int? height;
@override final  int? width;
@override final  int? fps;
@override final  String? vcodec;
@override final  String? acodec;
@override final  int? bitrateKbps;
@override final  String? note;
@override final  bool? hasVideo;
@override final  bool? hasAudio;
@override final  int? fileSizeBytes;

/// Create a copy of FormatOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormatOptionCopyWith<_FormatOption> get copyWith => __$FormatOptionCopyWithImpl<_FormatOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FormatOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormatOption&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.extension, extension) || other.extension == extension)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.height, height) || other.height == height)&&(identical(other.width, width) || other.width == width)&&(identical(other.fps, fps) || other.fps == fps)&&(identical(other.vcodec, vcodec) || other.vcodec == vcodec)&&(identical(other.acodec, acodec) || other.acodec == acodec)&&(identical(other.bitrateKbps, bitrateKbps) || other.bitrateKbps == bitrateKbps)&&(identical(other.note, note) || other.note == note)&&(identical(other.hasVideo, hasVideo) || other.hasVideo == hasVideo)&&(identical(other.hasAudio, hasAudio) || other.hasAudio == hasAudio)&&(identical(other.fileSizeBytes, fileSizeBytes) || other.fileSizeBytes == fileSizeBytes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,extension,tier,height,width,fps,vcodec,acodec,bitrateKbps,note,hasVideo,hasAudio,fileSizeBytes);
}

@override
String toString() {
    return 'FormatOption(id: $id, label: $label, extension: $extension, tier: $tier, height: $height, width: $width, fps: $fps, vcodec: $vcodec, acodec: $acodec, bitrateKbps: $bitrateKbps, note: $note, hasVideo: $hasVideo, hasAudio: $hasAudio, fileSizeBytes: $fileSizeBytes)';
}


}

/// @nodoc
abstract mixin class _$FormatOptionCopyWith<$Res> implements $FormatOptionCopyWith<$Res> {
  factory _$FormatOptionCopyWith(_FormatOption value, $Res Function(_FormatOption) _then) = __$FormatOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String extension, String tier, int? height, int? width, int? fps, String? vcodec, String? acodec, int? bitrateKbps, String? note, bool? hasVideo, bool? hasAudio, int? fileSizeBytes
});




}
/// @nodoc
class __$FormatOptionCopyWithImpl<$Res>
    implements _$FormatOptionCopyWith<$Res> {
  __$FormatOptionCopyWithImpl(this._self, this._then);

  final _FormatOption _self;
  final $Res Function(_FormatOption) _then;

/// Create a copy of FormatOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? extension = null,Object? tier = null,Object? height = freezed,Object? width = freezed,Object? fps = freezed,Object? vcodec = freezed,Object? acodec = freezed,Object? bitrateKbps = freezed,Object? note = freezed,Object? hasVideo = freezed,Object? hasAudio = freezed,Object? fileSizeBytes = freezed,}) {
  return _then(_FormatOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,extension: null == extension ? _self.extension : extension // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,fps: freezed == fps ? _self.fps : fps // ignore: cast_nullable_to_non_nullable
as int?,vcodec: freezed == vcodec ? _self.vcodec : vcodec // ignore: cast_nullable_to_non_nullable
as String?,acodec: freezed == acodec ? _self.acodec : acodec // ignore: cast_nullable_to_non_nullable
as String?,bitrateKbps: freezed == bitrateKbps ? _self.bitrateKbps : bitrateKbps // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,hasVideo: freezed == hasVideo ? _self.hasVideo : hasVideo // ignore: cast_nullable_to_non_nullable
as bool?,hasAudio: freezed == hasAudio ? _self.hasAudio : hasAudio // ignore: cast_nullable_to_non_nullable
as bool?,fileSizeBytes: freezed == fileSizeBytes ? _self.fileSizeBytes : fileSizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$PlaylistEntry {

 String get id; String get title; String get url; double? get durationSeconds; String? get thumbnailUrl;
/// Create a copy of PlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaylistEntryCopyWith<PlaylistEntry> get copyWith => _$PlaylistEntryCopyWithImpl<PlaylistEntry>(this as PlaylistEntry, _$identity);

  /// Serializes this PlaylistEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaylistEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaylistEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaylistEntry;
  return Object.hash(runtimeType,_this.id,_this.title,_this.url,_this.durationSeconds,_this.thumbnailUrl);
}

@override
String toString() {
  final _this = this as PlaylistEntry;
  return 'PlaylistEntry(id: ${_this.id}, title: ${_this.title}, url: ${_this.url}, durationSeconds: ${_this.durationSeconds}, thumbnailUrl: ${_this.thumbnailUrl})';
}


}

/// @nodoc
abstract mixin class $PlaylistEntryCopyWith<$Res>  {
  factory $PlaylistEntryCopyWith(PlaylistEntry value, $Res Function(PlaylistEntry) _then) = _$PlaylistEntryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String url, double? durationSeconds, String? thumbnailUrl
});




}
/// @nodoc
class _$PlaylistEntryCopyWithImpl<$Res>
    implements $PlaylistEntryCopyWith<$Res> {
  _$PlaylistEntryCopyWithImpl(this._self, this._then);

  final PlaylistEntry _self;
  final $Res Function(PlaylistEntry) _then;

/// Create a copy of PlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? url = null,Object? durationSeconds = freezed,Object? thumbnailUrl = freezed,}) {
  return _then(PlaylistEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaylistEntry].
extension PlaylistEntryPatterns on PlaylistEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaylistEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaylistEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaylistEntry value)  $default,){
final _that = this;
switch (_that) {
case _PlaylistEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaylistEntry value)?  $default,){
final _that = this;
switch (_that) {
case _PlaylistEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String url,  double? durationSeconds,  String? thumbnailUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaylistEntry() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.durationSeconds,_that.thumbnailUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String url,  double? durationSeconds,  String? thumbnailUrl)  $default,) {final _that = this;
switch (_that) {
case _PlaylistEntry():
return $default(_that.id,_that.title,_that.url,_that.durationSeconds,_that.thumbnailUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String url,  double? durationSeconds,  String? thumbnailUrl)?  $default,) {final _that = this;
switch (_that) {
case _PlaylistEntry() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.durationSeconds,_that.thumbnailUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaylistEntry implements PlaylistEntry {
  const _PlaylistEntry({required this.id, required this.title, required this.url, this.durationSeconds, this.thumbnailUrl});
  factory _PlaylistEntry.fromJson(Map<String, dynamic> json) => _$PlaylistEntryFromJson(json);

@override final  String id;
@override final  String title;
@override final  String url;
@override final  double? durationSeconds;
@override final  String? thumbnailUrl;

/// Create a copy of PlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaylistEntryCopyWith<_PlaylistEntry> get copyWith => __$PlaylistEntryCopyWithImpl<_PlaylistEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaylistEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaylistEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,url,durationSeconds,thumbnailUrl);
}

@override
String toString() {
    return 'PlaylistEntry(id: $id, title: $title, url: $url, durationSeconds: $durationSeconds, thumbnailUrl: $thumbnailUrl)';
}


}

/// @nodoc
abstract mixin class _$PlaylistEntryCopyWith<$Res> implements $PlaylistEntryCopyWith<$Res> {
  factory _$PlaylistEntryCopyWith(_PlaylistEntry value, $Res Function(_PlaylistEntry) _then) = __$PlaylistEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String url, double? durationSeconds, String? thumbnailUrl
});




}
/// @nodoc
class __$PlaylistEntryCopyWithImpl<$Res>
    implements _$PlaylistEntryCopyWith<$Res> {
  __$PlaylistEntryCopyWithImpl(this._self, this._then);

  final _PlaylistEntry _self;
  final $Res Function(_PlaylistEntry) _then;

/// Create a copy of PlaylistEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? url = null,Object? durationSeconds = freezed,Object? thumbnailUrl = freezed,}) {
  return _then(_PlaylistEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlaylistInfo {

 String get id; String get title; List<PlaylistEntry> get entries;/// Source URL, retained so a routed picker can be deep-linked.
 String? get url;/// "My design decision (not in M3)": entries yt-dlp could not fully
/// resolve (null or missing URL) so the user can retry them.
 List<PlaylistEntry> get failedEntries;
/// Create a copy of PlaylistInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaylistInfoCopyWith<PlaylistInfo> get copyWith => _$PlaylistInfoCopyWithImpl<PlaylistInfo>(this as PlaylistInfo, _$identity);

  /// Serializes this PlaylistInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaylistInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaylistInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.entries, _this.entries)&&(identical(other.url, _this.url) || other.url == _this.url)&&const DeepCollectionEquality().equals(other.failedEntries, _this.failedEntries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaylistInfo;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.entries),_this.url,const DeepCollectionEquality().hash(_this.failedEntries));
}

@override
String toString() {
  final _this = this as PlaylistInfo;
  return 'PlaylistInfo(id: ${_this.id}, title: ${_this.title}, entries: ${_this.entries}, url: ${_this.url}, failedEntries: ${_this.failedEntries})';
}


}

/// @nodoc
abstract mixin class $PlaylistInfoCopyWith<$Res>  {
  factory $PlaylistInfoCopyWith(PlaylistInfo value, $Res Function(PlaylistInfo) _then) = _$PlaylistInfoCopyWithImpl;
@useResult
$Res call({
 String id, String title, List<PlaylistEntry> entries, String? url, List<PlaylistEntry> failedEntries
});




}
/// @nodoc
class _$PlaylistInfoCopyWithImpl<$Res>
    implements $PlaylistInfoCopyWith<$Res> {
  _$PlaylistInfoCopyWithImpl(this._self, this._then);

  final PlaylistInfo _self;
  final $Res Function(PlaylistInfo) _then;

/// Create a copy of PlaylistInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? entries = null,Object? url = freezed,Object? failedEntries = null,}) {
  return _then(PlaylistInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<PlaylistEntry>,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,failedEntries: null == failedEntries ? _self.failedEntries : failedEntries // ignore: cast_nullable_to_non_nullable
as List<PlaylistEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaylistInfo].
extension PlaylistInfoPatterns on PlaylistInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaylistInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaylistInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaylistInfo value)  $default,){
final _that = this;
switch (_that) {
case _PlaylistInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaylistInfo value)?  $default,){
final _that = this;
switch (_that) {
case _PlaylistInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  List<PlaylistEntry> entries,  String? url,  List<PlaylistEntry> failedEntries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaylistInfo() when $default != null:
return $default(_that.id,_that.title,_that.entries,_that.url,_that.failedEntries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  List<PlaylistEntry> entries,  String? url,  List<PlaylistEntry> failedEntries)  $default,) {final _that = this;
switch (_that) {
case _PlaylistInfo():
return $default(_that.id,_that.title,_that.entries,_that.url,_that.failedEntries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  List<PlaylistEntry> entries,  String? url,  List<PlaylistEntry> failedEntries)?  $default,) {final _that = this;
switch (_that) {
case _PlaylistInfo() when $default != null:
return $default(_that.id,_that.title,_that.entries,_that.url,_that.failedEntries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaylistInfo implements PlaylistInfo {
  const _PlaylistInfo({required this.id, required this.title, required  List<PlaylistEntry> entries, this.url,  List<PlaylistEntry> failedEntries = const <PlaylistEntry>[]}): _entries = entries,_failedEntries = failedEntries;
  factory _PlaylistInfo.fromJson(Map<String, dynamic> json) => _$PlaylistInfoFromJson(json);

@override final  String id;
@override final  String title;
 final  List<PlaylistEntry> _entries;
@override List<PlaylistEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

/// Source URL, retained so a routed picker can be deep-linked.
@override final  String? url;
/// "My design decision (not in M3)": entries yt-dlp could not fully
/// resolve (null or missing URL) so the user can retry them.
 final  List<PlaylistEntry> _failedEntries;
/// "My design decision (not in M3)": entries yt-dlp could not fully
/// resolve (null or missing URL) so the user can retry them.
@override@JsonKey() List<PlaylistEntry> get failedEntries {
  if (_failedEntries is EqualUnmodifiableListView) return _failedEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failedEntries);
}


/// Create a copy of PlaylistInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaylistInfoCopyWith<_PlaylistInfo> get copyWith => __$PlaylistInfoCopyWithImpl<_PlaylistInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaylistInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaylistInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.entries, _entries)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.failedEntries, _failedEntries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_entries),url,const DeepCollectionEquality().hash(_failedEntries));
}

@override
String toString() {
    return 'PlaylistInfo(id: $id, title: $title, entries: $entries, url: $url, failedEntries: $failedEntries)';
}


}

/// @nodoc
abstract mixin class _$PlaylistInfoCopyWith<$Res> implements $PlaylistInfoCopyWith<$Res> {
  factory _$PlaylistInfoCopyWith(_PlaylistInfo value, $Res Function(_PlaylistInfo) _then) = __$PlaylistInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, List<PlaylistEntry> entries, String? url, List<PlaylistEntry> failedEntries
});




}
/// @nodoc
class __$PlaylistInfoCopyWithImpl<$Res>
    implements _$PlaylistInfoCopyWith<$Res> {
  __$PlaylistInfoCopyWithImpl(this._self, this._then);

  final _PlaylistInfo _self;
  final $Res Function(_PlaylistInfo) _then;

/// Create a copy of PlaylistInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? entries = null,Object? url = freezed,Object? failedEntries = null,}) {
  return _then(_PlaylistInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<PlaylistEntry>,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,failedEntries: null == failedEntries ? _self._failedEntries : failedEntries // ignore: cast_nullable_to_non_nullable
as List<PlaylistEntry>,
  ));
}


}


/// @nodoc
mixin _$VideoInfo {

 String get id; String get title; String? get channel; String? get thumbnailUrl; String? get webUrl; double? get durationSeconds; List<FormatOption> get formats;
/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoInfoCopyWith<VideoInfo> get copyWith => _$VideoInfoCopyWithImpl<VideoInfo>(this as VideoInfo, _$identity);

  /// Serializes this VideoInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VideoInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.webUrl, _this.webUrl) || other.webUrl == _this.webUrl)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&const DeepCollectionEquality().equals(other.formats, _this.formats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VideoInfo;
  return Object.hash(runtimeType,_this.id,_this.title,_this.channel,_this.thumbnailUrl,_this.webUrl,_this.durationSeconds,const DeepCollectionEquality().hash(_this.formats));
}

@override
String toString() {
  final _this = this as VideoInfo;
  return 'VideoInfo(id: ${_this.id}, title: ${_this.title}, channel: ${_this.channel}, thumbnailUrl: ${_this.thumbnailUrl}, webUrl: ${_this.webUrl}, durationSeconds: ${_this.durationSeconds}, formats: ${_this.formats})';
}


}

/// @nodoc
abstract mixin class $VideoInfoCopyWith<$Res>  {
  factory $VideoInfoCopyWith(VideoInfo value, $Res Function(VideoInfo) _then) = _$VideoInfoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? channel, String? thumbnailUrl, String? webUrl, double? durationSeconds, List<FormatOption> formats
});




}
/// @nodoc
class _$VideoInfoCopyWithImpl<$Res>
    implements $VideoInfoCopyWith<$Res> {
  _$VideoInfoCopyWithImpl(this._self, this._then);

  final VideoInfo _self;
  final $Res Function(VideoInfo) _then;

/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? channel = freezed,Object? thumbnailUrl = freezed,Object? webUrl = freezed,Object? durationSeconds = freezed,Object? formats = null,}) {
  return _then(VideoInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,formats: null == formats ? _self.formats : formats // ignore: cast_nullable_to_non_nullable
as List<FormatOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoInfo].
extension VideoInfoPatterns on VideoInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoInfo value)  $default,){
final _that = this;
switch (_that) {
case _VideoInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoInfo value)?  $default,){
final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? channel,  String? thumbnailUrl,  String? webUrl,  double? durationSeconds,  List<FormatOption> formats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
return $default(_that.id,_that.title,_that.channel,_that.thumbnailUrl,_that.webUrl,_that.durationSeconds,_that.formats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? channel,  String? thumbnailUrl,  String? webUrl,  double? durationSeconds,  List<FormatOption> formats)  $default,) {final _that = this;
switch (_that) {
case _VideoInfo():
return $default(_that.id,_that.title,_that.channel,_that.thumbnailUrl,_that.webUrl,_that.durationSeconds,_that.formats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? channel,  String? thumbnailUrl,  String? webUrl,  double? durationSeconds,  List<FormatOption> formats)?  $default,) {final _that = this;
switch (_that) {
case _VideoInfo() when $default != null:
return $default(_that.id,_that.title,_that.channel,_that.thumbnailUrl,_that.webUrl,_that.durationSeconds,_that.formats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoInfo implements VideoInfo {
  const _VideoInfo({required this.id, required this.title, this.channel, this.thumbnailUrl, this.webUrl, this.durationSeconds, required  List<FormatOption> formats}): _formats = formats;
  factory _VideoInfo.fromJson(Map<String, dynamic> json) => _$VideoInfoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? channel;
@override final  String? thumbnailUrl;
@override final  String? webUrl;
@override final  double? durationSeconds;
 final  List<FormatOption> _formats;
@override List<FormatOption> get formats {
  if (_formats is EqualUnmodifiableListView) return _formats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_formats);
}


/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoInfoCopyWith<_VideoInfo> get copyWith => __$VideoInfoCopyWithImpl<_VideoInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.webUrl, webUrl) || other.webUrl == webUrl)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&const DeepCollectionEquality().equals(other.formats, _formats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,channel,thumbnailUrl,webUrl,durationSeconds,const DeepCollectionEquality().hash(_formats));
}

@override
String toString() {
    return 'VideoInfo(id: $id, title: $title, channel: $channel, thumbnailUrl: $thumbnailUrl, webUrl: $webUrl, durationSeconds: $durationSeconds, formats: $formats)';
}


}

/// @nodoc
abstract mixin class _$VideoInfoCopyWith<$Res> implements $VideoInfoCopyWith<$Res> {
  factory _$VideoInfoCopyWith(_VideoInfo value, $Res Function(_VideoInfo) _then) = __$VideoInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? channel, String? thumbnailUrl, String? webUrl, double? durationSeconds, List<FormatOption> formats
});




}
/// @nodoc
class __$VideoInfoCopyWithImpl<$Res>
    implements _$VideoInfoCopyWith<$Res> {
  __$VideoInfoCopyWithImpl(this._self, this._then);

  final _VideoInfo _self;
  final $Res Function(_VideoInfo) _then;

/// Create a copy of VideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? channel = freezed,Object? thumbnailUrl = freezed,Object? webUrl = freezed,Object? durationSeconds = freezed,Object? formats = null,}) {
  return _then(_VideoInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,channel: freezed == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,webUrl: freezed == webUrl ? _self.webUrl : webUrl // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as double?,formats: null == formats ? _self._formats : formats // ignore: cast_nullable_to_non_nullable
as List<FormatOption>,
  ));
}


}

// dart format on
