// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DownloadState {

 List<DownloadTask> get tasks; VideoInfo? get inspected; PlaylistInfo? get inspectedPlaylist; String? get error; bool get inspecting; bool get searching; List<VideoInfo> get results; List<String> get failedSearches; List<String> get searchHistory;
/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadStateCopyWith<DownloadState> get copyWith => _$DownloadStateCopyWithImpl<DownloadState>(this as DownloadState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DownloadState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadState&&const DeepCollectionEquality().equals(other.tasks, _this.tasks)&&(identical(other.inspected, _this.inspected) || other.inspected == _this.inspected)&&(identical(other.inspectedPlaylist, _this.inspectedPlaylist) || other.inspectedPlaylist == _this.inspectedPlaylist)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.inspecting, _this.inspecting) || other.inspecting == _this.inspecting)&&(identical(other.searching, _this.searching) || other.searching == _this.searching)&&const DeepCollectionEquality().equals(other.results, _this.results)&&const DeepCollectionEquality().equals(other.failedSearches, _this.failedSearches)&&const DeepCollectionEquality().equals(other.searchHistory, _this.searchHistory));
}


@override
int get hashCode {
  final _this = this as DownloadState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tasks),_this.inspected,_this.inspectedPlaylist,_this.error,_this.inspecting,_this.searching,const DeepCollectionEquality().hash(_this.results),const DeepCollectionEquality().hash(_this.failedSearches),const DeepCollectionEquality().hash(_this.searchHistory));
}

@override
String toString() {
  final _this = this as DownloadState;
  return 'DownloadState(tasks: ${_this.tasks}, inspected: ${_this.inspected}, inspectedPlaylist: ${_this.inspectedPlaylist}, error: ${_this.error}, inspecting: ${_this.inspecting}, searching: ${_this.searching}, results: ${_this.results}, failedSearches: ${_this.failedSearches}, searchHistory: ${_this.searchHistory})';
}


}

/// @nodoc
abstract mixin class $DownloadStateCopyWith<$Res>  {
  factory $DownloadStateCopyWith(DownloadState value, $Res Function(DownloadState) _then) = _$DownloadStateCopyWithImpl;
@useResult
$Res call({
 List<DownloadTask> tasks, VideoInfo? inspected, PlaylistInfo? inspectedPlaylist, String? error, bool inspecting, bool searching, List<VideoInfo> results, List<String> failedSearches, List<String> searchHistory
});


$VideoInfoCopyWith<$Res>? get inspected;$PlaylistInfoCopyWith<$Res>? get inspectedPlaylist;

}
/// @nodoc
class _$DownloadStateCopyWithImpl<$Res>
    implements $DownloadStateCopyWith<$Res> {
  _$DownloadStateCopyWithImpl(this._self, this._then);

  final DownloadState _self;
  final $Res Function(DownloadState) _then;

/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tasks = null,Object? inspected = freezed,Object? inspectedPlaylist = freezed,Object? error = freezed,Object? inspecting = null,Object? searching = null,Object? results = null,Object? failedSearches = null,Object? searchHistory = null,}) {
  return _then(DownloadState(
tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<DownloadTask>,inspected: freezed == inspected ? _self.inspected : inspected // ignore: cast_nullable_to_non_nullable
as VideoInfo?,inspectedPlaylist: freezed == inspectedPlaylist ? _self.inspectedPlaylist : inspectedPlaylist // ignore: cast_nullable_to_non_nullable
as PlaylistInfo?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,inspecting: null == inspecting ? _self.inspecting : inspecting // ignore: cast_nullable_to_non_nullable
as bool,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<VideoInfo>,failedSearches: null == failedSearches ? _self.failedSearches : failedSearches // ignore: cast_nullable_to_non_nullable
as List<String>,searchHistory: null == searchHistory ? _self.searchHistory : searchHistory // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoInfoCopyWith<$Res>? get inspected {
    if (_self.inspected == null) {
    return null;
  }

  return $VideoInfoCopyWith<$Res>(_self.inspected!, (value) {
    return _then(_self.copyWith(inspected: value));
  });
}/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistInfoCopyWith<$Res>? get inspectedPlaylist {
    if (_self.inspectedPlaylist == null) {
    return null;
  }

  return $PlaylistInfoCopyWith<$Res>(_self.inspectedPlaylist!, (value) {
    return _then(_self.copyWith(inspectedPlaylist: value));
  });
}
}


/// Adds pattern-matching-related methods to [DownloadState].
extension DownloadStatePatterns on DownloadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadState value)  $default,){
final _that = this;
switch (_that) {
case _DownloadState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadState value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DownloadTask> tasks,  VideoInfo? inspected,  PlaylistInfo? inspectedPlaylist,  String? error,  bool inspecting,  bool searching,  List<VideoInfo> results,  List<String> failedSearches,  List<String> searchHistory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadState() when $default != null:
return $default(_that.tasks,_that.inspected,_that.inspectedPlaylist,_that.error,_that.inspecting,_that.searching,_that.results,_that.failedSearches,_that.searchHistory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DownloadTask> tasks,  VideoInfo? inspected,  PlaylistInfo? inspectedPlaylist,  String? error,  bool inspecting,  bool searching,  List<VideoInfo> results,  List<String> failedSearches,  List<String> searchHistory)  $default,) {final _that = this;
switch (_that) {
case _DownloadState():
return $default(_that.tasks,_that.inspected,_that.inspectedPlaylist,_that.error,_that.inspecting,_that.searching,_that.results,_that.failedSearches,_that.searchHistory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DownloadTask> tasks,  VideoInfo? inspected,  PlaylistInfo? inspectedPlaylist,  String? error,  bool inspecting,  bool searching,  List<VideoInfo> results,  List<String> failedSearches,  List<String> searchHistory)?  $default,) {final _that = this;
switch (_that) {
case _DownloadState() when $default != null:
return $default(_that.tasks,_that.inspected,_that.inspectedPlaylist,_that.error,_that.inspecting,_that.searching,_that.results,_that.failedSearches,_that.searchHistory);case _:
  return null;

}
}

}

/// @nodoc


class _DownloadState implements DownloadState {
  const _DownloadState({ List<DownloadTask> tasks = const <DownloadTask>[], this.inspected, this.inspectedPlaylist, this.error, this.inspecting = false, this.searching = false,  List<VideoInfo> results = const <VideoInfo>[],  List<String> failedSearches = const <String>[],  List<String> searchHistory = const <String>[]}): _tasks = tasks,_results = results,_failedSearches = failedSearches,_searchHistory = searchHistory;
  

 final  List<DownloadTask> _tasks;
@override@JsonKey() List<DownloadTask> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

@override final  VideoInfo? inspected;
@override final  PlaylistInfo? inspectedPlaylist;
@override final  String? error;
@override@JsonKey() final  bool inspecting;
@override@JsonKey() final  bool searching;
 final  List<VideoInfo> _results;
@override@JsonKey() List<VideoInfo> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

 final  List<String> _failedSearches;
@override@JsonKey() List<String> get failedSearches {
  if (_failedSearches is EqualUnmodifiableListView) return _failedSearches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failedSearches);
}

 final  List<String> _searchHistory;
@override@JsonKey() List<String> get searchHistory {
  if (_searchHistory is EqualUnmodifiableListView) return _searchHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchHistory);
}


/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadStateCopyWith<_DownloadState> get copyWith => __$DownloadStateCopyWithImpl<_DownloadState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadState&&const DeepCollectionEquality().equals(other.tasks, _tasks)&&(identical(other.inspected, inspected) || other.inspected == inspected)&&(identical(other.inspectedPlaylist, inspectedPlaylist) || other.inspectedPlaylist == inspectedPlaylist)&&(identical(other.error, error) || other.error == error)&&(identical(other.inspecting, inspecting) || other.inspecting == inspecting)&&(identical(other.searching, searching) || other.searching == searching)&&const DeepCollectionEquality().equals(other.results, _results)&&const DeepCollectionEquality().equals(other.failedSearches, _failedSearches)&&const DeepCollectionEquality().equals(other.searchHistory, _searchHistory));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tasks),inspected,inspectedPlaylist,error,inspecting,searching,const DeepCollectionEquality().hash(_results),const DeepCollectionEquality().hash(_failedSearches),const DeepCollectionEquality().hash(_searchHistory));
}

@override
String toString() {
    return 'DownloadState(tasks: $tasks, inspected: $inspected, inspectedPlaylist: $inspectedPlaylist, error: $error, inspecting: $inspecting, searching: $searching, results: $results, failedSearches: $failedSearches, searchHistory: $searchHistory)';
}


}

/// @nodoc
abstract mixin class _$DownloadStateCopyWith<$Res> implements $DownloadStateCopyWith<$Res> {
  factory _$DownloadStateCopyWith(_DownloadState value, $Res Function(_DownloadState) _then) = __$DownloadStateCopyWithImpl;
@override @useResult
$Res call({
 List<DownloadTask> tasks, VideoInfo? inspected, PlaylistInfo? inspectedPlaylist, String? error, bool inspecting, bool searching, List<VideoInfo> results, List<String> failedSearches, List<String> searchHistory
});


@override $VideoInfoCopyWith<$Res>? get inspected;@override $PlaylistInfoCopyWith<$Res>? get inspectedPlaylist;

}
/// @nodoc
class __$DownloadStateCopyWithImpl<$Res>
    implements _$DownloadStateCopyWith<$Res> {
  __$DownloadStateCopyWithImpl(this._self, this._then);

  final _DownloadState _self;
  final $Res Function(_DownloadState) _then;

/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tasks = null,Object? inspected = freezed,Object? inspectedPlaylist = freezed,Object? error = freezed,Object? inspecting = null,Object? searching = null,Object? results = null,Object? failedSearches = null,Object? searchHistory = null,}) {
  return _then(_DownloadState(
tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<DownloadTask>,inspected: freezed == inspected ? _self.inspected : inspected // ignore: cast_nullable_to_non_nullable
as VideoInfo?,inspectedPlaylist: freezed == inspectedPlaylist ? _self.inspectedPlaylist : inspectedPlaylist // ignore: cast_nullable_to_non_nullable
as PlaylistInfo?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,inspecting: null == inspecting ? _self.inspecting : inspecting // ignore: cast_nullable_to_non_nullable
as bool,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<VideoInfo>,failedSearches: null == failedSearches ? _self._failedSearches : failedSearches // ignore: cast_nullable_to_non_nullable
as List<String>,searchHistory: null == searchHistory ? _self._searchHistory : searchHistory // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoInfoCopyWith<$Res>? get inspected {
    if (_self.inspected == null) {
    return null;
  }

  return $VideoInfoCopyWith<$Res>(_self.inspected!, (value) {
    return _then(_self.copyWith(inspected: value));
  });
}/// Create a copy of DownloadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaylistInfoCopyWith<$Res>? get inspectedPlaylist {
    if (_self.inspectedPlaylist == null) {
    return null;
  }

  return $PlaylistInfoCopyWith<$Res>(_self.inspectedPlaylist!, (value) {
    return _then(_self.copyWith(inspectedPlaylist: value));
  });
}
}

// dart format on
