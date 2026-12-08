// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeBoardEvent {

 int get id; NoticeBoardEventKind get kind; String? get noticeId;
/// Create a copy of NoticeBoardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardEventCopyWith<NoticeBoardEvent> get copyWith => _$NoticeBoardEventCopyWithImpl<NoticeBoardEvent>(this as NoticeBoardEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoardEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId));
}


@override
int get hashCode {
  final _this = this as NoticeBoardEvent;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.noticeId);
}

@override
String toString() {
  final _this = this as NoticeBoardEvent;
  return 'NoticeBoardEvent(id: ${_this.id}, kind: ${_this.kind}, noticeId: ${_this.noticeId})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardEventCopyWith<$Res>  {
  factory $NoticeBoardEventCopyWith(NoticeBoardEvent value, $Res Function(NoticeBoardEvent) _then) = _$NoticeBoardEventCopyWithImpl;
@useResult
$Res call({
 int id, NoticeBoardEventKind kind, String? noticeId
});




}
/// @nodoc
class _$NoticeBoardEventCopyWithImpl<$Res>
    implements $NoticeBoardEventCopyWith<$Res> {
  _$NoticeBoardEventCopyWithImpl(this._self, this._then);

  final NoticeBoardEvent _self;
  final $Res Function(NoticeBoardEvent) _then;

/// Create a copy of NoticeBoardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? noticeId = freezed,}) {
  return _then(NoticeBoardEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeBoardEventKind,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeBoardEvent].
extension NoticeBoardEventPatterns on NoticeBoardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardEvent value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardEvent value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  NoticeBoardEventKind kind,  String? noticeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardEvent() when $default != null:
return $default(_that.id,_that.kind,_that.noticeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  NoticeBoardEventKind kind,  String? noticeId)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardEvent():
return $default(_that.id,_that.kind,_that.noticeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  NoticeBoardEventKind kind,  String? noticeId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardEvent() when $default != null:
return $default(_that.id,_that.kind,_that.noticeId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoardEvent implements NoticeBoardEvent {
  const _NoticeBoardEvent({required this.id, required this.kind, this.noticeId});
  

@override final  int id;
@override final  NoticeBoardEventKind kind;
@override final  String? noticeId;

/// Create a copy of NoticeBoardEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardEventCopyWith<_NoticeBoardEvent> get copyWith => __$NoticeBoardEventCopyWithImpl<_NoticeBoardEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,noticeId);
}

@override
String toString() {
    return 'NoticeBoardEvent(id: $id, kind: $kind, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardEventCopyWith<$Res> implements $NoticeBoardEventCopyWith<$Res> {
  factory _$NoticeBoardEventCopyWith(_NoticeBoardEvent value, $Res Function(_NoticeBoardEvent) _then) = __$NoticeBoardEventCopyWithImpl;
@override @useResult
$Res call({
 int id, NoticeBoardEventKind kind, String? noticeId
});




}
/// @nodoc
class __$NoticeBoardEventCopyWithImpl<$Res>
    implements _$NoticeBoardEventCopyWith<$Res> {
  __$NoticeBoardEventCopyWithImpl(this._self, this._then);

  final _NoticeBoardEvent _self;
  final $Res Function(_NoticeBoardEvent) _then;

/// Create a copy of NoticeBoardEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? noticeId = freezed,}) {
  return _then(_NoticeBoardEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NoticeBoardEventKind,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NoticeBoardState {

 List<Notice> get notices; DateTime get serverTime; ReadFilter get readFilter; NoticeCategory? get category;/// Cards that are open (expanded in place).
 Set<String> get expandedIds;/// Notices with a save in flight. Used to ignore double taps.
 Set<String> get pendingIds;/// True while "Mark all read" is saving.
 bool get markAllInFlight;/// Notices read while the Unread filter is on. They stay visible (faded)
/// until the filter changes, so the list doesn't jump under the finger.
 Set<String> get keepVisibleIds; NoticeBoardEvent? get event;
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardStateCopyWith<NoticeBoardState> get copyWith => _$NoticeBoardStateCopyWithImpl<NoticeBoardState>(this as NoticeBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&(identical(other.readFilter, _this.readFilter) || other.readFilter == _this.readFilter)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, _this.pendingIds)&&(identical(other.markAllInFlight, _this.markAllInFlight) || other.markAllInFlight == _this.markAllInFlight)&&const DeepCollectionEquality().equals(other.keepVisibleIds, _this.keepVisibleIds)&&(identical(other.event, _this.event) || other.event == _this.event));
}


@override
int get hashCode {
  final _this = this as NoticeBoardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.serverTime,_this.readFilter,_this.category,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.pendingIds),_this.markAllInFlight,const DeepCollectionEquality().hash(_this.keepVisibleIds),_this.event);
}

@override
String toString() {
  final _this = this as NoticeBoardState;
  return 'NoticeBoardState(notices: ${_this.notices}, serverTime: ${_this.serverTime}, readFilter: ${_this.readFilter}, category: ${_this.category}, expandedIds: ${_this.expandedIds}, pendingIds: ${_this.pendingIds}, markAllInFlight: ${_this.markAllInFlight}, keepVisibleIds: ${_this.keepVisibleIds}, event: ${_this.event})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardStateCopyWith<$Res>  {
  factory $NoticeBoardStateCopyWith(NoticeBoardState value, $Res Function(NoticeBoardState) _then) = _$NoticeBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, DateTime serverTime, ReadFilter readFilter, NoticeCategory? category, Set<String> expandedIds, Set<String> pendingIds, bool markAllInFlight, Set<String> keepVisibleIds, NoticeBoardEvent? event
});


$NoticeBoardEventCopyWith<$Res>? get event;

}
/// @nodoc
class _$NoticeBoardStateCopyWithImpl<$Res>
    implements $NoticeBoardStateCopyWith<$Res> {
  _$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final NoticeBoardState _self;
  final $Res Function(NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? serverTime = null,Object? readFilter = null,Object? category = freezed,Object? expandedIds = null,Object? pendingIds = null,Object? markAllInFlight = null,Object? keepVisibleIds = null,Object? event = freezed,}) {
  return _then(NoticeBoardState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as ReadFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,markAllInFlight: null == markAllInFlight ? _self.markAllInFlight : markAllInFlight // ignore: cast_nullable_to_non_nullable
as bool,keepVisibleIds: null == keepVisibleIds ? _self.keepVisibleIds : keepVisibleIds // ignore: cast_nullable_to_non_nullable
as Set<String>,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as NoticeBoardEvent?,
  ));
}
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeBoardEventCopyWith<$Res>? get event {
    if (_self.event == null) {
    return null;
  }

  return $NoticeBoardEventCopyWith<$Res>(_self.event!, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeBoardState].
extension NoticeBoardStatePatterns on NoticeBoardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  DateTime serverTime,  ReadFilter readFilter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  bool markAllInFlight,  Set<String> keepVisibleIds,  NoticeBoardEvent? event)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.serverTime,_that.readFilter,_that.category,_that.expandedIds,_that.pendingIds,_that.markAllInFlight,_that.keepVisibleIds,_that.event);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  DateTime serverTime,  ReadFilter readFilter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  bool markAllInFlight,  Set<String> keepVisibleIds,  NoticeBoardEvent? event)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState():
return $default(_that.notices,_that.serverTime,_that.readFilter,_that.category,_that.expandedIds,_that.pendingIds,_that.markAllInFlight,_that.keepVisibleIds,_that.event);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  DateTime serverTime,  ReadFilter readFilter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  bool markAllInFlight,  Set<String> keepVisibleIds,  NoticeBoardEvent? event)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.serverTime,_that.readFilter,_that.category,_that.expandedIds,_that.pendingIds,_that.markAllInFlight,_that.keepVisibleIds,_that.event);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoardState extends NoticeBoardState {
  const _NoticeBoardState({required  List<Notice> notices, required this.serverTime, this.readFilter = ReadFilter.all, this.category,  Set<String> expandedIds = const <String>{},  Set<String> pendingIds = const <String>{}, this.markAllInFlight = false,  Set<String> keepVisibleIds = const <String>{}, this.event}): _notices = notices,_expandedIds = expandedIds,_pendingIds = pendingIds,_keepVisibleIds = keepVisibleIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override final  DateTime serverTime;
@override@JsonKey() final  ReadFilter readFilter;
@override final  NoticeCategory? category;
/// Cards that are open (expanded in place).
 final  Set<String> _expandedIds;
/// Cards that are open (expanded in place).
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

/// Notices with a save in flight. Used to ignore double taps.
 final  Set<String> _pendingIds;
/// Notices with a save in flight. Used to ignore double taps.
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

/// True while "Mark all read" is saving.
@override@JsonKey() final  bool markAllInFlight;
/// Notices read while the Unread filter is on. They stay visible (faded)
/// until the filter changes, so the list doesn't jump under the finger.
 final  Set<String> _keepVisibleIds;
/// Notices read while the Unread filter is on. They stay visible (faded)
/// until the filter changes, so the list doesn't jump under the finger.
@override@JsonKey() Set<String> get keepVisibleIds {
  if (_keepVisibleIds is EqualUnmodifiableSetView) return _keepVisibleIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_keepVisibleIds);
}

@override final  NoticeBoardEvent? event;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardStateCopyWith<_NoticeBoardState> get copyWith => __$NoticeBoardStateCopyWithImpl<_NoticeBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.readFilter, readFilter) || other.readFilter == readFilter)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, _pendingIds)&&(identical(other.markAllInFlight, markAllInFlight) || other.markAllInFlight == markAllInFlight)&&const DeepCollectionEquality().equals(other.keepVisibleIds, _keepVisibleIds)&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),serverTime,readFilter,category,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_pendingIds),markAllInFlight,const DeepCollectionEquality().hash(_keepVisibleIds),event);
}

@override
String toString() {
    return 'NoticeBoardState(notices: $notices, serverTime: $serverTime, readFilter: $readFilter, category: $category, expandedIds: $expandedIds, pendingIds: $pendingIds, markAllInFlight: $markAllInFlight, keepVisibleIds: $keepVisibleIds, event: $event)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardStateCopyWith<$Res> implements $NoticeBoardStateCopyWith<$Res> {
  factory _$NoticeBoardStateCopyWith(_NoticeBoardState value, $Res Function(_NoticeBoardState) _then) = __$NoticeBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, DateTime serverTime, ReadFilter readFilter, NoticeCategory? category, Set<String> expandedIds, Set<String> pendingIds, bool markAllInFlight, Set<String> keepVisibleIds, NoticeBoardEvent? event
});


@override $NoticeBoardEventCopyWith<$Res>? get event;

}
/// @nodoc
class __$NoticeBoardStateCopyWithImpl<$Res>
    implements _$NoticeBoardStateCopyWith<$Res> {
  __$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final _NoticeBoardState _self;
  final $Res Function(_NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? serverTime = null,Object? readFilter = null,Object? category = freezed,Object? expandedIds = null,Object? pendingIds = null,Object? markAllInFlight = null,Object? keepVisibleIds = null,Object? event = freezed,}) {
  return _then(_NoticeBoardState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as ReadFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,markAllInFlight: null == markAllInFlight ? _self.markAllInFlight : markAllInFlight // ignore: cast_nullable_to_non_nullable
as bool,keepVisibleIds: null == keepVisibleIds ? _self._keepVisibleIds : keepVisibleIds // ignore: cast_nullable_to_non_nullable
as Set<String>,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as NoticeBoardEvent?,
  ));
}

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeBoardEventCopyWith<$Res>? get event {
    if (_self.event == null) {
    return null;
  }

  return $NoticeBoardEventCopyWith<$Res>(_self.event!, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

// dart format on
