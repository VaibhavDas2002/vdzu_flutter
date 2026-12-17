// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_sync_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarImportCandidate {

 String get googleEventId; String get googleCalendarId; String get title; DateTime get eventDate; bool get isRecurringAnnual; EventType get suggestedType; String? get notes;
/// Create a copy of CalendarImportCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarImportCandidateCopyWith<CalendarImportCandidate> get copyWith => _$CalendarImportCandidateCopyWithImpl<CalendarImportCandidate>(this as CalendarImportCandidate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarImportCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarImportCandidate&&(identical(other.googleEventId, _this.googleEventId) || other.googleEventId == _this.googleEventId)&&(identical(other.googleCalendarId, _this.googleCalendarId) || other.googleCalendarId == _this.googleCalendarId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.eventDate, _this.eventDate) || other.eventDate == _this.eventDate)&&(identical(other.isRecurringAnnual, _this.isRecurringAnnual) || other.isRecurringAnnual == _this.isRecurringAnnual)&&(identical(other.suggestedType, _this.suggestedType) || other.suggestedType == _this.suggestedType)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}


@override
int get hashCode {
  final _this = this as CalendarImportCandidate;
  return Object.hash(runtimeType,_this.googleEventId,_this.googleCalendarId,_this.title,_this.eventDate,_this.isRecurringAnnual,_this.suggestedType,_this.notes);
}

@override
String toString() {
  final _this = this as CalendarImportCandidate;
  return 'CalendarImportCandidate(googleEventId: ${_this.googleEventId}, googleCalendarId: ${_this.googleCalendarId}, title: ${_this.title}, eventDate: ${_this.eventDate}, isRecurringAnnual: ${_this.isRecurringAnnual}, suggestedType: ${_this.suggestedType}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $CalendarImportCandidateCopyWith<$Res>  {
  factory $CalendarImportCandidateCopyWith(CalendarImportCandidate value, $Res Function(CalendarImportCandidate) _then) = _$CalendarImportCandidateCopyWithImpl;
@useResult
$Res call({
 String googleEventId, String googleCalendarId, String title, DateTime eventDate, bool isRecurringAnnual, EventType suggestedType, String? notes
});




}
/// @nodoc
class _$CalendarImportCandidateCopyWithImpl<$Res>
    implements $CalendarImportCandidateCopyWith<$Res> {
  _$CalendarImportCandidateCopyWithImpl(this._self, this._then);

  final CalendarImportCandidate _self;
  final $Res Function(CalendarImportCandidate) _then;

/// Create a copy of CalendarImportCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? googleEventId = null,Object? googleCalendarId = null,Object? title = null,Object? eventDate = null,Object? isRecurringAnnual = null,Object? suggestedType = null,Object? notes = freezed,}) {
  return _then(CalendarImportCandidate(
googleEventId: null == googleEventId ? _self.googleEventId : googleEventId // ignore: cast_nullable_to_non_nullable
as String,googleCalendarId: null == googleCalendarId ? _self.googleCalendarId : googleCalendarId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,eventDate: null == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as DateTime,isRecurringAnnual: null == isRecurringAnnual ? _self.isRecurringAnnual : isRecurringAnnual // ignore: cast_nullable_to_non_nullable
as bool,suggestedType: null == suggestedType ? _self.suggestedType : suggestedType // ignore: cast_nullable_to_non_nullable
as EventType,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarImportCandidate].
extension CalendarImportCandidatePatterns on CalendarImportCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarImportCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarImportCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarImportCandidate value)  $default,){
final _that = this;
switch (_that) {
case _CalendarImportCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarImportCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarImportCandidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String googleEventId,  String googleCalendarId,  String title,  DateTime eventDate,  bool isRecurringAnnual,  EventType suggestedType,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarImportCandidate() when $default != null:
return $default(_that.googleEventId,_that.googleCalendarId,_that.title,_that.eventDate,_that.isRecurringAnnual,_that.suggestedType,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String googleEventId,  String googleCalendarId,  String title,  DateTime eventDate,  bool isRecurringAnnual,  EventType suggestedType,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _CalendarImportCandidate():
return $default(_that.googleEventId,_that.googleCalendarId,_that.title,_that.eventDate,_that.isRecurringAnnual,_that.suggestedType,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String googleEventId,  String googleCalendarId,  String title,  DateTime eventDate,  bool isRecurringAnnual,  EventType suggestedType,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _CalendarImportCandidate() when $default != null:
return $default(_that.googleEventId,_that.googleCalendarId,_that.title,_that.eventDate,_that.isRecurringAnnual,_that.suggestedType,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarImportCandidate implements CalendarImportCandidate {
  const _CalendarImportCandidate({required this.googleEventId, required this.googleCalendarId, required this.title, required this.eventDate, required this.isRecurringAnnual, required this.suggestedType, this.notes});
  

@override final  String googleEventId;
@override final  String googleCalendarId;
@override final  String title;
@override final  DateTime eventDate;
@override final  bool isRecurringAnnual;
@override final  EventType suggestedType;
@override final  String? notes;

/// Create a copy of CalendarImportCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarImportCandidateCopyWith<_CalendarImportCandidate> get copyWith => __$CalendarImportCandidateCopyWithImpl<_CalendarImportCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarImportCandidate&&(identical(other.googleEventId, googleEventId) || other.googleEventId == googleEventId)&&(identical(other.googleCalendarId, googleCalendarId) || other.googleCalendarId == googleCalendarId)&&(identical(other.title, title) || other.title == title)&&(identical(other.eventDate, eventDate) || other.eventDate == eventDate)&&(identical(other.isRecurringAnnual, isRecurringAnnual) || other.isRecurringAnnual == isRecurringAnnual)&&(identical(other.suggestedType, suggestedType) || other.suggestedType == suggestedType)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,googleEventId,googleCalendarId,title,eventDate,isRecurringAnnual,suggestedType,notes);
}

@override
String toString() {
    return 'CalendarImportCandidate(googleEventId: $googleEventId, googleCalendarId: $googleCalendarId, title: $title, eventDate: $eventDate, isRecurringAnnual: $isRecurringAnnual, suggestedType: $suggestedType, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$CalendarImportCandidateCopyWith<$Res> implements $CalendarImportCandidateCopyWith<$Res> {
  factory _$CalendarImportCandidateCopyWith(_CalendarImportCandidate value, $Res Function(_CalendarImportCandidate) _then) = __$CalendarImportCandidateCopyWithImpl;
@override @useResult
$Res call({
 String googleEventId, String googleCalendarId, String title, DateTime eventDate, bool isRecurringAnnual, EventType suggestedType, String? notes
});




}
/// @nodoc
class __$CalendarImportCandidateCopyWithImpl<$Res>
    implements _$CalendarImportCandidateCopyWith<$Res> {
  __$CalendarImportCandidateCopyWithImpl(this._self, this._then);

  final _CalendarImportCandidate _self;
  final $Res Function(_CalendarImportCandidate) _then;

/// Create a copy of CalendarImportCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? googleEventId = null,Object? googleCalendarId = null,Object? title = null,Object? eventDate = null,Object? isRecurringAnnual = null,Object? suggestedType = null,Object? notes = freezed,}) {
  return _then(_CalendarImportCandidate(
googleEventId: null == googleEventId ? _self.googleEventId : googleEventId // ignore: cast_nullable_to_non_nullable
as String,googleCalendarId: null == googleCalendarId ? _self.googleCalendarId : googleCalendarId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,eventDate: null == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as DateTime,isRecurringAnnual: null == isRecurringAnnual ? _self.isRecurringAnnual : isRecurringAnnual // ignore: cast_nullable_to_non_nullable
as bool,suggestedType: null == suggestedType ? _self.suggestedType : suggestedType // ignore: cast_nullable_to_non_nullable
as EventType,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CalendarSyncResult {

 int get pushedCount; int get updatedLocalCount; String get targetCalendarId; List<CalendarImportCandidate> get importCandidates; String? get note;
/// Create a copy of CalendarSyncResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarSyncResultCopyWith<CalendarSyncResult> get copyWith => _$CalendarSyncResultCopyWithImpl<CalendarSyncResult>(this as CalendarSyncResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarSyncResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarSyncResult&&(identical(other.pushedCount, _this.pushedCount) || other.pushedCount == _this.pushedCount)&&(identical(other.updatedLocalCount, _this.updatedLocalCount) || other.updatedLocalCount == _this.updatedLocalCount)&&(identical(other.targetCalendarId, _this.targetCalendarId) || other.targetCalendarId == _this.targetCalendarId)&&const DeepCollectionEquality().equals(other.importCandidates, _this.importCandidates)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as CalendarSyncResult;
  return Object.hash(runtimeType,_this.pushedCount,_this.updatedLocalCount,_this.targetCalendarId,const DeepCollectionEquality().hash(_this.importCandidates),_this.note);
}

@override
String toString() {
  final _this = this as CalendarSyncResult;
  return 'CalendarSyncResult(pushedCount: ${_this.pushedCount}, updatedLocalCount: ${_this.updatedLocalCount}, targetCalendarId: ${_this.targetCalendarId}, importCandidates: ${_this.importCandidates}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $CalendarSyncResultCopyWith<$Res>  {
  factory $CalendarSyncResultCopyWith(CalendarSyncResult value, $Res Function(CalendarSyncResult) _then) = _$CalendarSyncResultCopyWithImpl;
@useResult
$Res call({
 int pushedCount, int updatedLocalCount, String targetCalendarId, List<CalendarImportCandidate> importCandidates, String? note
});




}
/// @nodoc
class _$CalendarSyncResultCopyWithImpl<$Res>
    implements $CalendarSyncResultCopyWith<$Res> {
  _$CalendarSyncResultCopyWithImpl(this._self, this._then);

  final CalendarSyncResult _self;
  final $Res Function(CalendarSyncResult) _then;

/// Create a copy of CalendarSyncResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pushedCount = null,Object? updatedLocalCount = null,Object? targetCalendarId = null,Object? importCandidates = null,Object? note = freezed,}) {
  return _then(CalendarSyncResult(
pushedCount: null == pushedCount ? _self.pushedCount : pushedCount // ignore: cast_nullable_to_non_nullable
as int,updatedLocalCount: null == updatedLocalCount ? _self.updatedLocalCount : updatedLocalCount // ignore: cast_nullable_to_non_nullable
as int,targetCalendarId: null == targetCalendarId ? _self.targetCalendarId : targetCalendarId // ignore: cast_nullable_to_non_nullable
as String,importCandidates: null == importCandidates ? _self.importCandidates : importCandidates // ignore: cast_nullable_to_non_nullable
as List<CalendarImportCandidate>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarSyncResult].
extension CalendarSyncResultPatterns on CalendarSyncResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarSyncResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarSyncResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarSyncResult value)  $default,){
final _that = this;
switch (_that) {
case _CalendarSyncResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarSyncResult value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarSyncResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pushedCount,  int updatedLocalCount,  String targetCalendarId,  List<CalendarImportCandidate> importCandidates,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarSyncResult() when $default != null:
return $default(_that.pushedCount,_that.updatedLocalCount,_that.targetCalendarId,_that.importCandidates,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pushedCount,  int updatedLocalCount,  String targetCalendarId,  List<CalendarImportCandidate> importCandidates,  String? note)  $default,) {final _that = this;
switch (_that) {
case _CalendarSyncResult():
return $default(_that.pushedCount,_that.updatedLocalCount,_that.targetCalendarId,_that.importCandidates,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pushedCount,  int updatedLocalCount,  String targetCalendarId,  List<CalendarImportCandidate> importCandidates,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _CalendarSyncResult() when $default != null:
return $default(_that.pushedCount,_that.updatedLocalCount,_that.targetCalendarId,_that.importCandidates,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarSyncResult implements CalendarSyncResult {
  const _CalendarSyncResult({required this.pushedCount, required this.updatedLocalCount, required this.targetCalendarId,  List<CalendarImportCandidate> importCandidates = const <CalendarImportCandidate>[], this.note}): _importCandidates = importCandidates;
  

@override final  int pushedCount;
@override final  int updatedLocalCount;
@override final  String targetCalendarId;
 final  List<CalendarImportCandidate> _importCandidates;
@override@JsonKey() List<CalendarImportCandidate> get importCandidates {
  if (_importCandidates is EqualUnmodifiableListView) return _importCandidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_importCandidates);
}

@override final  String? note;

/// Create a copy of CalendarSyncResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarSyncResultCopyWith<_CalendarSyncResult> get copyWith => __$CalendarSyncResultCopyWithImpl<_CalendarSyncResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarSyncResult&&(identical(other.pushedCount, pushedCount) || other.pushedCount == pushedCount)&&(identical(other.updatedLocalCount, updatedLocalCount) || other.updatedLocalCount == updatedLocalCount)&&(identical(other.targetCalendarId, targetCalendarId) || other.targetCalendarId == targetCalendarId)&&const DeepCollectionEquality().equals(other.importCandidates, _importCandidates)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pushedCount,updatedLocalCount,targetCalendarId,const DeepCollectionEquality().hash(_importCandidates),note);
}

@override
String toString() {
    return 'CalendarSyncResult(pushedCount: $pushedCount, updatedLocalCount: $updatedLocalCount, targetCalendarId: $targetCalendarId, importCandidates: $importCandidates, note: $note)';
}


}

/// @nodoc
abstract mixin class _$CalendarSyncResultCopyWith<$Res> implements $CalendarSyncResultCopyWith<$Res> {
  factory _$CalendarSyncResultCopyWith(_CalendarSyncResult value, $Res Function(_CalendarSyncResult) _then) = __$CalendarSyncResultCopyWithImpl;
@override @useResult
$Res call({
 int pushedCount, int updatedLocalCount, String targetCalendarId, List<CalendarImportCandidate> importCandidates, String? note
});




}
/// @nodoc
class __$CalendarSyncResultCopyWithImpl<$Res>
    implements _$CalendarSyncResultCopyWith<$Res> {
  __$CalendarSyncResultCopyWithImpl(this._self, this._then);

  final _CalendarSyncResult _self;
  final $Res Function(_CalendarSyncResult) _then;

/// Create a copy of CalendarSyncResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pushedCount = null,Object? updatedLocalCount = null,Object? targetCalendarId = null,Object? importCandidates = null,Object? note = freezed,}) {
  return _then(_CalendarSyncResult(
pushedCount: null == pushedCount ? _self.pushedCount : pushedCount // ignore: cast_nullable_to_non_nullable
as int,updatedLocalCount: null == updatedLocalCount ? _self.updatedLocalCount : updatedLocalCount // ignore: cast_nullable_to_non_nullable
as int,targetCalendarId: null == targetCalendarId ? _self.targetCalendarId : targetCalendarId // ignore: cast_nullable_to_non_nullable
as String,importCandidates: null == importCandidates ? _self._importCandidates : importCandidates // ignore: cast_nullable_to_non_nullable
as List<CalendarImportCandidate>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
