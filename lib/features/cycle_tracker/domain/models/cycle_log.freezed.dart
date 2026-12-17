// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cycle_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CycleLog {

 String get id;@TimestampConverter() DateTime get startDate;@NullableTimestampConverter() DateTime? get endDate; FlowIntensity get flowIntensity; List<String> get symptoms; String get mood; String? get notes;@TimestampConverter() DateTime get createdAt;
/// Create a copy of CycleLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CycleLogCopyWith<CycleLog> get copyWith => _$CycleLogCopyWithImpl<CycleLog>(this as CycleLog, _$identity);

  /// Serializes this CycleLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CycleLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CycleLog&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.endDate, _this.endDate) || other.endDate == _this.endDate)&&(identical(other.flowIntensity, _this.flowIntensity) || other.flowIntensity == _this.flowIntensity)&&const DeepCollectionEquality().equals(other.symptoms, _this.symptoms)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CycleLog;
  return Object.hash(runtimeType,_this.id,_this.startDate,_this.endDate,_this.flowIntensity,const DeepCollectionEquality().hash(_this.symptoms),_this.mood,_this.notes,_this.createdAt);
}

@override
String toString() {
  final _this = this as CycleLog;
  return 'CycleLog(id: ${_this.id}, startDate: ${_this.startDate}, endDate: ${_this.endDate}, flowIntensity: ${_this.flowIntensity}, symptoms: ${_this.symptoms}, mood: ${_this.mood}, notes: ${_this.notes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CycleLogCopyWith<$Res>  {
  factory $CycleLogCopyWith(CycleLog value, $Res Function(CycleLog) _then) = _$CycleLogCopyWithImpl;
@useResult
$Res call({
 String id,@TimestampConverter() DateTime startDate,@NullableTimestampConverter() DateTime? endDate, FlowIntensity flowIntensity, List<String> symptoms, String mood, String? notes,@TimestampConverter() DateTime createdAt
});




}
/// @nodoc
class _$CycleLogCopyWithImpl<$Res>
    implements $CycleLogCopyWith<$Res> {
  _$CycleLogCopyWithImpl(this._self, this._then);

  final CycleLog _self;
  final $Res Function(CycleLog) _then;

/// Create a copy of CycleLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startDate = null,Object? endDate = freezed,Object? flowIntensity = null,Object? symptoms = null,Object? mood = null,Object? notes = freezed,Object? createdAt = null,}) {
  return _then(CycleLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,flowIntensity: null == flowIntensity ? _self.flowIntensity : flowIntensity // ignore: cast_nullable_to_non_nullable
as FlowIntensity,symptoms: null == symptoms ? _self.symptoms : symptoms // ignore: cast_nullable_to_non_nullable
as List<String>,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CycleLog].
extension CycleLogPatterns on CycleLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CycleLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CycleLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CycleLog value)  $default,){
final _that = this;
switch (_that) {
case _CycleLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CycleLog value)?  $default,){
final _that = this;
switch (_that) {
case _CycleLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @TimestampConverter()  DateTime startDate, @NullableTimestampConverter()  DateTime? endDate,  FlowIntensity flowIntensity,  List<String> symptoms,  String mood,  String? notes, @TimestampConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CycleLog() when $default != null:
return $default(_that.id,_that.startDate,_that.endDate,_that.flowIntensity,_that.symptoms,_that.mood,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @TimestampConverter()  DateTime startDate, @NullableTimestampConverter()  DateTime? endDate,  FlowIntensity flowIntensity,  List<String> symptoms,  String mood,  String? notes, @TimestampConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CycleLog():
return $default(_that.id,_that.startDate,_that.endDate,_that.flowIntensity,_that.symptoms,_that.mood,_that.notes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @TimestampConverter()  DateTime startDate, @NullableTimestampConverter()  DateTime? endDate,  FlowIntensity flowIntensity,  List<String> symptoms,  String mood,  String? notes, @TimestampConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CycleLog() when $default != null:
return $default(_that.id,_that.startDate,_that.endDate,_that.flowIntensity,_that.symptoms,_that.mood,_that.notes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CycleLog implements CycleLog {
  const _CycleLog({required this.id, @TimestampConverter() required this.startDate, @NullableTimestampConverter() this.endDate, this.flowIntensity = FlowIntensity.medium,  List<String> symptoms = const <String>[], this.mood = 'Calm', this.notes, @TimestampConverter() required this.createdAt}): _symptoms = symptoms;
  factory _CycleLog.fromJson(Map<String, dynamic> json) => _$CycleLogFromJson(json);

@override final  String id;
@override@TimestampConverter() final  DateTime startDate;
@override@NullableTimestampConverter() final  DateTime? endDate;
@override@JsonKey() final  FlowIntensity flowIntensity;
 final  List<String> _symptoms;
@override@JsonKey() List<String> get symptoms {
  if (_symptoms is EqualUnmodifiableListView) return _symptoms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_symptoms);
}

@override@JsonKey() final  String mood;
@override final  String? notes;
@override@TimestampConverter() final  DateTime createdAt;

/// Create a copy of CycleLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CycleLogCopyWith<_CycleLog> get copyWith => __$CycleLogCopyWithImpl<_CycleLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CycleLogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CycleLog&&(identical(other.id, id) || other.id == id)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.flowIntensity, flowIntensity) || other.flowIntensity == flowIntensity)&&const DeepCollectionEquality().equals(other.symptoms, _symptoms)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,startDate,endDate,flowIntensity,const DeepCollectionEquality().hash(_symptoms),mood,notes,createdAt);
}

@override
String toString() {
    return 'CycleLog(id: $id, startDate: $startDate, endDate: $endDate, flowIntensity: $flowIntensity, symptoms: $symptoms, mood: $mood, notes: $notes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CycleLogCopyWith<$Res> implements $CycleLogCopyWith<$Res> {
  factory _$CycleLogCopyWith(_CycleLog value, $Res Function(_CycleLog) _then) = __$CycleLogCopyWithImpl;
@override @useResult
$Res call({
 String id,@TimestampConverter() DateTime startDate,@NullableTimestampConverter() DateTime? endDate, FlowIntensity flowIntensity, List<String> symptoms, String mood, String? notes,@TimestampConverter() DateTime createdAt
});




}
/// @nodoc
class __$CycleLogCopyWithImpl<$Res>
    implements _$CycleLogCopyWith<$Res> {
  __$CycleLogCopyWithImpl(this._self, this._then);

  final _CycleLog _self;
  final $Res Function(_CycleLog) _then;

/// Create a copy of CycleLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startDate = null,Object? endDate = freezed,Object? flowIntensity = null,Object? symptoms = null,Object? mood = null,Object? notes = freezed,Object? createdAt = null,}) {
  return _then(_CycleLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,flowIntensity: null == flowIntensity ? _self.flowIntensity : flowIntensity // ignore: cast_nullable_to_non_nullable
as FlowIntensity,symptoms: null == symptoms ? _self._symptoms : symptoms // ignore: cast_nullable_to_non_nullable
as List<String>,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
