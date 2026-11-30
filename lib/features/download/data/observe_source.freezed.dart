// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observe_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObserveSource {

 String get id; String get url; String get name; String get unit; int get interval; String get timeOfDay; List<int> get weekdays; int get dayOfMonth; DateTime? get startsAt; DateTime? get endsAt; int get maxRuns;/// First run records the backlog instead of downloading it.
 bool get getNewOnly; bool get syncWithSource; bool get retryMissing; bool get paused; List<String> get processedIds; DateTime? get lastRun; DateTime? get nextRun; int get runCount; DownloadConfig get config; int get createdAt;
/// Create a copy of ObserveSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObserveSourceCopyWith<ObserveSource> get copyWith => _$ObserveSourceCopyWithImpl<ObserveSource>(this as ObserveSource, _$identity);

  /// Serializes this ObserveSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ObserveSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObserveSource&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.interval, _this.interval) || other.interval == _this.interval)&&(identical(other.timeOfDay, _this.timeOfDay) || other.timeOfDay == _this.timeOfDay)&&const DeepCollectionEquality().equals(other.weekdays, _this.weekdays)&&(identical(other.dayOfMonth, _this.dayOfMonth) || other.dayOfMonth == _this.dayOfMonth)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.maxRuns, _this.maxRuns) || other.maxRuns == _this.maxRuns)&&(identical(other.getNewOnly, _this.getNewOnly) || other.getNewOnly == _this.getNewOnly)&&(identical(other.syncWithSource, _this.syncWithSource) || other.syncWithSource == _this.syncWithSource)&&(identical(other.retryMissing, _this.retryMissing) || other.retryMissing == _this.retryMissing)&&(identical(other.paused, _this.paused) || other.paused == _this.paused)&&const DeepCollectionEquality().equals(other.processedIds, _this.processedIds)&&(identical(other.lastRun, _this.lastRun) || other.lastRun == _this.lastRun)&&(identical(other.nextRun, _this.nextRun) || other.nextRun == _this.nextRun)&&(identical(other.runCount, _this.runCount) || other.runCount == _this.runCount)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ObserveSource;
  return Object.hashAll([runtimeType,_this.id,_this.url,_this.name,_this.unit,_this.interval,_this.timeOfDay,const DeepCollectionEquality().hash(_this.weekdays),_this.dayOfMonth,_this.startsAt,_this.endsAt,_this.maxRuns,_this.getNewOnly,_this.syncWithSource,_this.retryMissing,_this.paused,const DeepCollectionEquality().hash(_this.processedIds),_this.lastRun,_this.nextRun,_this.runCount,_this.config,_this.createdAt]);
}

@override
String toString() {
  final _this = this as ObserveSource;
  return 'ObserveSource(id: ${_this.id}, url: ${_this.url}, name: ${_this.name}, unit: ${_this.unit}, interval: ${_this.interval}, timeOfDay: ${_this.timeOfDay}, weekdays: ${_this.weekdays}, dayOfMonth: ${_this.dayOfMonth}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, maxRuns: ${_this.maxRuns}, getNewOnly: ${_this.getNewOnly}, syncWithSource: ${_this.syncWithSource}, retryMissing: ${_this.retryMissing}, paused: ${_this.paused}, processedIds: ${_this.processedIds}, lastRun: ${_this.lastRun}, nextRun: ${_this.nextRun}, runCount: ${_this.runCount}, config: ${_this.config}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ObserveSourceCopyWith<$Res>  {
  factory $ObserveSourceCopyWith(ObserveSource value, $Res Function(ObserveSource) _then) = _$ObserveSourceCopyWithImpl;
@useResult
$Res call({
 String id, String url, String name, String unit, int interval, String timeOfDay, List<int> weekdays, int dayOfMonth, DateTime? startsAt, DateTime? endsAt, int maxRuns, bool getNewOnly, bool syncWithSource, bool retryMissing, bool paused, List<String> processedIds, DateTime? lastRun, DateTime? nextRun, int runCount, DownloadConfig config, int createdAt
});


$DownloadConfigCopyWith<$Res> get config;

}
/// @nodoc
class _$ObserveSourceCopyWithImpl<$Res>
    implements $ObserveSourceCopyWith<$Res> {
  _$ObserveSourceCopyWithImpl(this._self, this._then);

  final ObserveSource _self;
  final $Res Function(ObserveSource) _then;

/// Create a copy of ObserveSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,Object? name = null,Object? unit = null,Object? interval = null,Object? timeOfDay = null,Object? weekdays = null,Object? dayOfMonth = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? maxRuns = null,Object? getNewOnly = null,Object? syncWithSource = null,Object? retryMissing = null,Object? paused = null,Object? processedIds = null,Object? lastRun = freezed,Object? nextRun = freezed,Object? runCount = null,Object? config = null,Object? createdAt = null,}) {
  return _then(ObserveSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String,weekdays: null == weekdays ? _self.weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<int>,dayOfMonth: null == dayOfMonth ? _self.dayOfMonth : dayOfMonth // ignore: cast_nullable_to_non_nullable
as int,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,maxRuns: null == maxRuns ? _self.maxRuns : maxRuns // ignore: cast_nullable_to_non_nullable
as int,getNewOnly: null == getNewOnly ? _self.getNewOnly : getNewOnly // ignore: cast_nullable_to_non_nullable
as bool,syncWithSource: null == syncWithSource ? _self.syncWithSource : syncWithSource // ignore: cast_nullable_to_non_nullable
as bool,retryMissing: null == retryMissing ? _self.retryMissing : retryMissing // ignore: cast_nullable_to_non_nullable
as bool,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as bool,processedIds: null == processedIds ? _self.processedIds : processedIds // ignore: cast_nullable_to_non_nullable
as List<String>,lastRun: freezed == lastRun ? _self.lastRun : lastRun // ignore: cast_nullable_to_non_nullable
as DateTime?,nextRun: freezed == nextRun ? _self.nextRun : nextRun // ignore: cast_nullable_to_non_nullable
as DateTime?,runCount: null == runCount ? _self.runCount : runCount // ignore: cast_nullable_to_non_nullable
as int,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as DownloadConfig,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ObserveSource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadConfigCopyWith<$Res> get config {
  
  return $DownloadConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [ObserveSource].
extension ObserveSourcePatterns on ObserveSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObserveSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObserveSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObserveSource value)  $default,){
final _that = this;
switch (_that) {
case _ObserveSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObserveSource value)?  $default,){
final _that = this;
switch (_that) {
case _ObserveSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String url,  String name,  String unit,  int interval,  String timeOfDay,  List<int> weekdays,  int dayOfMonth,  DateTime? startsAt,  DateTime? endsAt,  int maxRuns,  bool getNewOnly,  bool syncWithSource,  bool retryMissing,  bool paused,  List<String> processedIds,  DateTime? lastRun,  DateTime? nextRun,  int runCount,  DownloadConfig config,  int createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObserveSource() when $default != null:
return $default(_that.id,_that.url,_that.name,_that.unit,_that.interval,_that.timeOfDay,_that.weekdays,_that.dayOfMonth,_that.startsAt,_that.endsAt,_that.maxRuns,_that.getNewOnly,_that.syncWithSource,_that.retryMissing,_that.paused,_that.processedIds,_that.lastRun,_that.nextRun,_that.runCount,_that.config,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String url,  String name,  String unit,  int interval,  String timeOfDay,  List<int> weekdays,  int dayOfMonth,  DateTime? startsAt,  DateTime? endsAt,  int maxRuns,  bool getNewOnly,  bool syncWithSource,  bool retryMissing,  bool paused,  List<String> processedIds,  DateTime? lastRun,  DateTime? nextRun,  int runCount,  DownloadConfig config,  int createdAt)  $default,) {final _that = this;
switch (_that) {
case _ObserveSource():
return $default(_that.id,_that.url,_that.name,_that.unit,_that.interval,_that.timeOfDay,_that.weekdays,_that.dayOfMonth,_that.startsAt,_that.endsAt,_that.maxRuns,_that.getNewOnly,_that.syncWithSource,_that.retryMissing,_that.paused,_that.processedIds,_that.lastRun,_that.nextRun,_that.runCount,_that.config,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String url,  String name,  String unit,  int interval,  String timeOfDay,  List<int> weekdays,  int dayOfMonth,  DateTime? startsAt,  DateTime? endsAt,  int maxRuns,  bool getNewOnly,  bool syncWithSource,  bool retryMissing,  bool paused,  List<String> processedIds,  DateTime? lastRun,  DateTime? nextRun,  int runCount,  DownloadConfig config,  int createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ObserveSource() when $default != null:
return $default(_that.id,_that.url,_that.name,_that.unit,_that.interval,_that.timeOfDay,_that.weekdays,_that.dayOfMonth,_that.startsAt,_that.endsAt,_that.maxRuns,_that.getNewOnly,_that.syncWithSource,_that.retryMissing,_that.paused,_that.processedIds,_that.lastRun,_that.nextRun,_that.runCount,_that.config,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ObserveSource implements ObserveSource {
  const _ObserveSource({required this.id, required this.url, required this.name, this.unit = 'hours', this.interval = 6, this.timeOfDay = '',  List<int> weekdays = const <int>[], this.dayOfMonth = 0, this.startsAt, this.endsAt, this.maxRuns = 0, this.getNewOnly = true, this.syncWithSource = false, this.retryMissing = false, this.paused = false,  List<String> processedIds = const <String>[], this.lastRun, this.nextRun, this.runCount = 0, required this.config, required this.createdAt}): _weekdays = weekdays,_processedIds = processedIds;
  factory _ObserveSource.fromJson(Map<String, dynamic> json) => _$ObserveSourceFromJson(json);

@override final  String id;
@override final  String url;
@override final  String name;
@override@JsonKey() final  String unit;
@override@JsonKey() final  int interval;
@override@JsonKey() final  String timeOfDay;
 final  List<int> _weekdays;
@override@JsonKey() List<int> get weekdays {
  if (_weekdays is EqualUnmodifiableListView) return _weekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekdays);
}

@override@JsonKey() final  int dayOfMonth;
@override final  DateTime? startsAt;
@override final  DateTime? endsAt;
@override@JsonKey() final  int maxRuns;
/// First run records the backlog instead of downloading it.
@override@JsonKey() final  bool getNewOnly;
@override@JsonKey() final  bool syncWithSource;
@override@JsonKey() final  bool retryMissing;
@override@JsonKey() final  bool paused;
 final  List<String> _processedIds;
@override@JsonKey() List<String> get processedIds {
  if (_processedIds is EqualUnmodifiableListView) return _processedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_processedIds);
}

@override final  DateTime? lastRun;
@override final  DateTime? nextRun;
@override@JsonKey() final  int runCount;
@override final  DownloadConfig config;
@override final  int createdAt;

/// Create a copy of ObserveSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObserveSourceCopyWith<_ObserveSource> get copyWith => __$ObserveSourceCopyWithImpl<_ObserveSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ObserveSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObserveSource&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.interval, interval) || other.interval == interval)&&(identical(other.timeOfDay, timeOfDay) || other.timeOfDay == timeOfDay)&&const DeepCollectionEquality().equals(other.weekdays, _weekdays)&&(identical(other.dayOfMonth, dayOfMonth) || other.dayOfMonth == dayOfMonth)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.maxRuns, maxRuns) || other.maxRuns == maxRuns)&&(identical(other.getNewOnly, getNewOnly) || other.getNewOnly == getNewOnly)&&(identical(other.syncWithSource, syncWithSource) || other.syncWithSource == syncWithSource)&&(identical(other.retryMissing, retryMissing) || other.retryMissing == retryMissing)&&(identical(other.paused, paused) || other.paused == paused)&&const DeepCollectionEquality().equals(other.processedIds, _processedIds)&&(identical(other.lastRun, lastRun) || other.lastRun == lastRun)&&(identical(other.nextRun, nextRun) || other.nextRun == nextRun)&&(identical(other.runCount, runCount) || other.runCount == runCount)&&(identical(other.config, config) || other.config == config)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,url,name,unit,interval,timeOfDay,const DeepCollectionEquality().hash(_weekdays),dayOfMonth,startsAt,endsAt,maxRuns,getNewOnly,syncWithSource,retryMissing,paused,const DeepCollectionEquality().hash(_processedIds),lastRun,nextRun,runCount,config,createdAt]);
}

@override
String toString() {
    return 'ObserveSource(id: $id, url: $url, name: $name, unit: $unit, interval: $interval, timeOfDay: $timeOfDay, weekdays: $weekdays, dayOfMonth: $dayOfMonth, startsAt: $startsAt, endsAt: $endsAt, maxRuns: $maxRuns, getNewOnly: $getNewOnly, syncWithSource: $syncWithSource, retryMissing: $retryMissing, paused: $paused, processedIds: $processedIds, lastRun: $lastRun, nextRun: $nextRun, runCount: $runCount, config: $config, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ObserveSourceCopyWith<$Res> implements $ObserveSourceCopyWith<$Res> {
  factory _$ObserveSourceCopyWith(_ObserveSource value, $Res Function(_ObserveSource) _then) = __$ObserveSourceCopyWithImpl;
@override @useResult
$Res call({
 String id, String url, String name, String unit, int interval, String timeOfDay, List<int> weekdays, int dayOfMonth, DateTime? startsAt, DateTime? endsAt, int maxRuns, bool getNewOnly, bool syncWithSource, bool retryMissing, bool paused, List<String> processedIds, DateTime? lastRun, DateTime? nextRun, int runCount, DownloadConfig config, int createdAt
});


@override $DownloadConfigCopyWith<$Res> get config;

}
/// @nodoc
class __$ObserveSourceCopyWithImpl<$Res>
    implements _$ObserveSourceCopyWith<$Res> {
  __$ObserveSourceCopyWithImpl(this._self, this._then);

  final _ObserveSource _self;
  final $Res Function(_ObserveSource) _then;

/// Create a copy of ObserveSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,Object? name = null,Object? unit = null,Object? interval = null,Object? timeOfDay = null,Object? weekdays = null,Object? dayOfMonth = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? maxRuns = null,Object? getNewOnly = null,Object? syncWithSource = null,Object? retryMissing = null,Object? paused = null,Object? processedIds = null,Object? lastRun = freezed,Object? nextRun = freezed,Object? runCount = null,Object? config = null,Object? createdAt = null,}) {
  return _then(_ObserveSource(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int,timeOfDay: null == timeOfDay ? _self.timeOfDay : timeOfDay // ignore: cast_nullable_to_non_nullable
as String,weekdays: null == weekdays ? _self._weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<int>,dayOfMonth: null == dayOfMonth ? _self.dayOfMonth : dayOfMonth // ignore: cast_nullable_to_non_nullable
as int,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,maxRuns: null == maxRuns ? _self.maxRuns : maxRuns // ignore: cast_nullable_to_non_nullable
as int,getNewOnly: null == getNewOnly ? _self.getNewOnly : getNewOnly // ignore: cast_nullable_to_non_nullable
as bool,syncWithSource: null == syncWithSource ? _self.syncWithSource : syncWithSource // ignore: cast_nullable_to_non_nullable
as bool,retryMissing: null == retryMissing ? _self.retryMissing : retryMissing // ignore: cast_nullable_to_non_nullable
as bool,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as bool,processedIds: null == processedIds ? _self._processedIds : processedIds // ignore: cast_nullable_to_non_nullable
as List<String>,lastRun: freezed == lastRun ? _self.lastRun : lastRun // ignore: cast_nullable_to_non_nullable
as DateTime?,nextRun: freezed == nextRun ? _self.nextRun : nextRun // ignore: cast_nullable_to_non_nullable
as DateTime?,runCount: null == runCount ? _self.runCount : runCount // ignore: cast_nullable_to_non_nullable
as int,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as DownloadConfig,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ObserveSource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadConfigCopyWith<$Res> get config {
  
  return $DownloadConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
