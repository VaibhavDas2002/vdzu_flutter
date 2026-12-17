// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracked_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackedEvent {

 String get id; String get title; String? get personName;@TimestampConverter() DateTime get eventDate; bool get hasYear; EventType get type; bool get isRecurringAnnual; List<int> get reminderOffsets; String? get notes; String? get googleCalendarEventId; String? get googleCalendarId;@NullableTimestampConverter() DateTime? get lastSyncedAt;@TimestampConverter() DateTime get createdAt;
/// Create a copy of TrackedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackedEventCopyWith<TrackedEvent> get copyWith => _$TrackedEventCopyWithImpl<TrackedEvent>(this as TrackedEvent, _$identity);

  /// Serializes this TrackedEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackedEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackedEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.personName, _this.personName) || other.personName == _this.personName)&&(identical(other.eventDate, _this.eventDate) || other.eventDate == _this.eventDate)&&(identical(other.hasYear, _this.hasYear) || other.hasYear == _this.hasYear)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.isRecurringAnnual, _this.isRecurringAnnual) || other.isRecurringAnnual == _this.isRecurringAnnual)&&const DeepCollectionEquality().equals(other.reminderOffsets, _this.reminderOffsets)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.googleCalendarEventId, _this.googleCalendarEventId) || other.googleCalendarEventId == _this.googleCalendarEventId)&&(identical(other.googleCalendarId, _this.googleCalendarId) || other.googleCalendarId == _this.googleCalendarId)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackedEvent;
  return Object.hash(runtimeType,_this.id,_this.title,_this.personName,_this.eventDate,_this.hasYear,_this.type,_this.isRecurringAnnual,const DeepCollectionEquality().hash(_this.reminderOffsets),_this.notes,_this.googleCalendarEventId,_this.googleCalendarId,_this.lastSyncedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as TrackedEvent;
  return 'TrackedEvent(id: ${_this.id}, title: ${_this.title}, personName: ${_this.personName}, eventDate: ${_this.eventDate}, hasYear: ${_this.hasYear}, type: ${_this.type}, isRecurringAnnual: ${_this.isRecurringAnnual}, reminderOffsets: ${_this.reminderOffsets}, notes: ${_this.notes}, googleCalendarEventId: ${_this.googleCalendarEventId}, googleCalendarId: ${_this.googleCalendarId}, lastSyncedAt: ${_this.lastSyncedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $TrackedEventCopyWith<$Res>  {
  factory $TrackedEventCopyWith(TrackedEvent value, $Res Function(TrackedEvent) _then) = _$TrackedEventCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? personName,@TimestampConverter() DateTime eventDate, bool hasYear, EventType type, bool isRecurringAnnual, List<int> reminderOffsets, String? notes, String? googleCalendarEventId, String? googleCalendarId,@NullableTimestampConverter() DateTime? lastSyncedAt,@TimestampConverter() DateTime createdAt
});




}
/// @nodoc
class _$TrackedEventCopyWithImpl<$Res>
    implements $TrackedEventCopyWith<$Res> {
  _$TrackedEventCopyWithImpl(this._self, this._then);

  final TrackedEvent _self;
  final $Res Function(TrackedEvent) _then;

/// Create a copy of TrackedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? personName = freezed,Object? eventDate = null,Object? hasYear = null,Object? type = null,Object? isRecurringAnnual = null,Object? reminderOffsets = null,Object? notes = freezed,Object? googleCalendarEventId = freezed,Object? googleCalendarId = freezed,Object? lastSyncedAt = freezed,Object? createdAt = null,}) {
  return _then(TrackedEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,personName: freezed == personName ? _self.personName : personName // ignore: cast_nullable_to_non_nullable
as String?,eventDate: null == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as DateTime,hasYear: null == hasYear ? _self.hasYear : hasYear // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,isRecurringAnnual: null == isRecurringAnnual ? _self.isRecurringAnnual : isRecurringAnnual // ignore: cast_nullable_to_non_nullable
as bool,reminderOffsets: null == reminderOffsets ? _self.reminderOffsets : reminderOffsets // ignore: cast_nullable_to_non_nullable
as List<int>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,googleCalendarEventId: freezed == googleCalendarEventId ? _self.googleCalendarEventId : googleCalendarEventId // ignore: cast_nullable_to_non_nullable
as String?,googleCalendarId: freezed == googleCalendarId ? _self.googleCalendarId : googleCalendarId // ignore: cast_nullable_to_non_nullable
as String?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackedEvent].
extension TrackedEventPatterns on TrackedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackedEvent value)  $default,){
final _that = this;
switch (_that) {
case _TrackedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _TrackedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? personName, @TimestampConverter()  DateTime eventDate,  bool hasYear,  EventType type,  bool isRecurringAnnual,  List<int> reminderOffsets,  String? notes,  String? googleCalendarEventId,  String? googleCalendarId, @NullableTimestampConverter()  DateTime? lastSyncedAt, @TimestampConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackedEvent() when $default != null:
return $default(_that.id,_that.title,_that.personName,_that.eventDate,_that.hasYear,_that.type,_that.isRecurringAnnual,_that.reminderOffsets,_that.notes,_that.googleCalendarEventId,_that.googleCalendarId,_that.lastSyncedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? personName, @TimestampConverter()  DateTime eventDate,  bool hasYear,  EventType type,  bool isRecurringAnnual,  List<int> reminderOffsets,  String? notes,  String? googleCalendarEventId,  String? googleCalendarId, @NullableTimestampConverter()  DateTime? lastSyncedAt, @TimestampConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _TrackedEvent():
return $default(_that.id,_that.title,_that.personName,_that.eventDate,_that.hasYear,_that.type,_that.isRecurringAnnual,_that.reminderOffsets,_that.notes,_that.googleCalendarEventId,_that.googleCalendarId,_that.lastSyncedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? personName, @TimestampConverter()  DateTime eventDate,  bool hasYear,  EventType type,  bool isRecurringAnnual,  List<int> reminderOffsets,  String? notes,  String? googleCalendarEventId,  String? googleCalendarId, @NullableTimestampConverter()  DateTime? lastSyncedAt, @TimestampConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TrackedEvent() when $default != null:
return $default(_that.id,_that.title,_that.personName,_that.eventDate,_that.hasYear,_that.type,_that.isRecurringAnnual,_that.reminderOffsets,_that.notes,_that.googleCalendarEventId,_that.googleCalendarId,_that.lastSyncedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackedEvent implements TrackedEvent {
  const _TrackedEvent({required this.id, required this.title, this.personName, @TimestampConverter() required this.eventDate, this.hasYear = true, this.type = EventType.birthday, this.isRecurringAnnual = true,  List<int> reminderOffsets = AppConstants.defaultEventReminderOffsets, this.notes, this.googleCalendarEventId, this.googleCalendarId, @NullableTimestampConverter() this.lastSyncedAt, @TimestampConverter() required this.createdAt}): _reminderOffsets = reminderOffsets;
  factory _TrackedEvent.fromJson(Map<String, dynamic> json) => _$TrackedEventFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? personName;
@override@TimestampConverter() final  DateTime eventDate;
@override@JsonKey() final  bool hasYear;
@override@JsonKey() final  EventType type;
@override@JsonKey() final  bool isRecurringAnnual;
 final  List<int> _reminderOffsets;
@override@JsonKey() List<int> get reminderOffsets {
  if (_reminderOffsets is EqualUnmodifiableListView) return _reminderOffsets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminderOffsets);
}

@override final  String? notes;
@override final  String? googleCalendarEventId;
@override final  String? googleCalendarId;
@override@NullableTimestampConverter() final  DateTime? lastSyncedAt;
@override@TimestampConverter() final  DateTime createdAt;

/// Create a copy of TrackedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackedEventCopyWith<_TrackedEvent> get copyWith => __$TrackedEventCopyWithImpl<_TrackedEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackedEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackedEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.personName, personName) || other.personName == personName)&&(identical(other.eventDate, eventDate) || other.eventDate == eventDate)&&(identical(other.hasYear, hasYear) || other.hasYear == hasYear)&&(identical(other.type, type) || other.type == type)&&(identical(other.isRecurringAnnual, isRecurringAnnual) || other.isRecurringAnnual == isRecurringAnnual)&&const DeepCollectionEquality().equals(other.reminderOffsets, _reminderOffsets)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.googleCalendarEventId, googleCalendarEventId) || other.googleCalendarEventId == googleCalendarEventId)&&(identical(other.googleCalendarId, googleCalendarId) || other.googleCalendarId == googleCalendarId)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,personName,eventDate,hasYear,type,isRecurringAnnual,const DeepCollectionEquality().hash(_reminderOffsets),notes,googleCalendarEventId,googleCalendarId,lastSyncedAt,createdAt);
}

@override
String toString() {
    return 'TrackedEvent(id: $id, title: $title, personName: $personName, eventDate: $eventDate, hasYear: $hasYear, type: $type, isRecurringAnnual: $isRecurringAnnual, reminderOffsets: $reminderOffsets, notes: $notes, googleCalendarEventId: $googleCalendarEventId, googleCalendarId: $googleCalendarId, lastSyncedAt: $lastSyncedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TrackedEventCopyWith<$Res> implements $TrackedEventCopyWith<$Res> {
  factory _$TrackedEventCopyWith(_TrackedEvent value, $Res Function(_TrackedEvent) _then) = __$TrackedEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? personName,@TimestampConverter() DateTime eventDate, bool hasYear, EventType type, bool isRecurringAnnual, List<int> reminderOffsets, String? notes, String? googleCalendarEventId, String? googleCalendarId,@NullableTimestampConverter() DateTime? lastSyncedAt,@TimestampConverter() DateTime createdAt
});




}
/// @nodoc
class __$TrackedEventCopyWithImpl<$Res>
    implements _$TrackedEventCopyWith<$Res> {
  __$TrackedEventCopyWithImpl(this._self, this._then);

  final _TrackedEvent _self;
  final $Res Function(_TrackedEvent) _then;

/// Create a copy of TrackedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? personName = freezed,Object? eventDate = null,Object? hasYear = null,Object? type = null,Object? isRecurringAnnual = null,Object? reminderOffsets = null,Object? notes = freezed,Object? googleCalendarEventId = freezed,Object? googleCalendarId = freezed,Object? lastSyncedAt = freezed,Object? createdAt = null,}) {
  return _then(_TrackedEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,personName: freezed == personName ? _self.personName : personName // ignore: cast_nullable_to_non_nullable
as String?,eventDate: null == eventDate ? _self.eventDate : eventDate // ignore: cast_nullable_to_non_nullable
as DateTime,hasYear: null == hasYear ? _self.hasYear : hasYear // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,isRecurringAnnual: null == isRecurringAnnual ? _self.isRecurringAnnual : isRecurringAnnual // ignore: cast_nullable_to_non_nullable
as bool,reminderOffsets: null == reminderOffsets ? _self._reminderOffsets : reminderOffsets // ignore: cast_nullable_to_non_nullable
as List<int>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,googleCalendarEventId: freezed == googleCalendarEventId ? _self.googleCalendarEventId : googleCalendarEventId // ignore: cast_nullable_to_non_nullable
as String?,googleCalendarId: freezed == googleCalendarId ? _self.googleCalendarId : googleCalendarId // ignore: cast_nullable_to_non_nullable
as String?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
