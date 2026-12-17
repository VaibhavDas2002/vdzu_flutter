// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cycle_prediction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CyclePrediction {

 CyclePhase get currentPhase; int? get currentCycleDay; int get effectiveCycleLength; int get effectivePeriodLength; DateTime? get lastPeriodStartDate; DateTime? get nextPeriodStartDate; DateTime? get nextPeriodEndDate; int? get daysUntilNextPeriod; DateTime? get estimatedOvulationDate; DateTime? get fertileWindowStart; DateTime? get fertileWindowEnd; Set<DateTime> get loggedPeriodDates; Set<DateTime> get predictedPeriodDates; Set<DateTime> get fertileDates;
/// Create a copy of CyclePrediction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CyclePredictionCopyWith<CyclePrediction> get copyWith => _$CyclePredictionCopyWithImpl<CyclePrediction>(this as CyclePrediction, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CyclePrediction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CyclePrediction&&(identical(other.currentPhase, _this.currentPhase) || other.currentPhase == _this.currentPhase)&&(identical(other.currentCycleDay, _this.currentCycleDay) || other.currentCycleDay == _this.currentCycleDay)&&(identical(other.effectiveCycleLength, _this.effectiveCycleLength) || other.effectiveCycleLength == _this.effectiveCycleLength)&&(identical(other.effectivePeriodLength, _this.effectivePeriodLength) || other.effectivePeriodLength == _this.effectivePeriodLength)&&(identical(other.lastPeriodStartDate, _this.lastPeriodStartDate) || other.lastPeriodStartDate == _this.lastPeriodStartDate)&&(identical(other.nextPeriodStartDate, _this.nextPeriodStartDate) || other.nextPeriodStartDate == _this.nextPeriodStartDate)&&(identical(other.nextPeriodEndDate, _this.nextPeriodEndDate) || other.nextPeriodEndDate == _this.nextPeriodEndDate)&&(identical(other.daysUntilNextPeriod, _this.daysUntilNextPeriod) || other.daysUntilNextPeriod == _this.daysUntilNextPeriod)&&(identical(other.estimatedOvulationDate, _this.estimatedOvulationDate) || other.estimatedOvulationDate == _this.estimatedOvulationDate)&&(identical(other.fertileWindowStart, _this.fertileWindowStart) || other.fertileWindowStart == _this.fertileWindowStart)&&(identical(other.fertileWindowEnd, _this.fertileWindowEnd) || other.fertileWindowEnd == _this.fertileWindowEnd)&&const DeepCollectionEquality().equals(other.loggedPeriodDates, _this.loggedPeriodDates)&&const DeepCollectionEquality().equals(other.predictedPeriodDates, _this.predictedPeriodDates)&&const DeepCollectionEquality().equals(other.fertileDates, _this.fertileDates));
}


@override
int get hashCode {
  final _this = this as CyclePrediction;
  return Object.hash(runtimeType,_this.currentPhase,_this.currentCycleDay,_this.effectiveCycleLength,_this.effectivePeriodLength,_this.lastPeriodStartDate,_this.nextPeriodStartDate,_this.nextPeriodEndDate,_this.daysUntilNextPeriod,_this.estimatedOvulationDate,_this.fertileWindowStart,_this.fertileWindowEnd,const DeepCollectionEquality().hash(_this.loggedPeriodDates),const DeepCollectionEquality().hash(_this.predictedPeriodDates),const DeepCollectionEquality().hash(_this.fertileDates));
}

@override
String toString() {
  final _this = this as CyclePrediction;
  return 'CyclePrediction(currentPhase: ${_this.currentPhase}, currentCycleDay: ${_this.currentCycleDay}, effectiveCycleLength: ${_this.effectiveCycleLength}, effectivePeriodLength: ${_this.effectivePeriodLength}, lastPeriodStartDate: ${_this.lastPeriodStartDate}, nextPeriodStartDate: ${_this.nextPeriodStartDate}, nextPeriodEndDate: ${_this.nextPeriodEndDate}, daysUntilNextPeriod: ${_this.daysUntilNextPeriod}, estimatedOvulationDate: ${_this.estimatedOvulationDate}, fertileWindowStart: ${_this.fertileWindowStart}, fertileWindowEnd: ${_this.fertileWindowEnd}, loggedPeriodDates: ${_this.loggedPeriodDates}, predictedPeriodDates: ${_this.predictedPeriodDates}, fertileDates: ${_this.fertileDates})';
}


}

/// @nodoc
abstract mixin class $CyclePredictionCopyWith<$Res>  {
  factory $CyclePredictionCopyWith(CyclePrediction value, $Res Function(CyclePrediction) _then) = _$CyclePredictionCopyWithImpl;
@useResult
$Res call({
 CyclePhase currentPhase, int? currentCycleDay, int effectiveCycleLength, int effectivePeriodLength, DateTime? lastPeriodStartDate, DateTime? nextPeriodStartDate, DateTime? nextPeriodEndDate, int? daysUntilNextPeriod, DateTime? estimatedOvulationDate, DateTime? fertileWindowStart, DateTime? fertileWindowEnd, Set<DateTime> loggedPeriodDates, Set<DateTime> predictedPeriodDates, Set<DateTime> fertileDates
});




}
/// @nodoc
class _$CyclePredictionCopyWithImpl<$Res>
    implements $CyclePredictionCopyWith<$Res> {
  _$CyclePredictionCopyWithImpl(this._self, this._then);

  final CyclePrediction _self;
  final $Res Function(CyclePrediction) _then;

/// Create a copy of CyclePrediction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPhase = null,Object? currentCycleDay = freezed,Object? effectiveCycleLength = null,Object? effectivePeriodLength = null,Object? lastPeriodStartDate = freezed,Object? nextPeriodStartDate = freezed,Object? nextPeriodEndDate = freezed,Object? daysUntilNextPeriod = freezed,Object? estimatedOvulationDate = freezed,Object? fertileWindowStart = freezed,Object? fertileWindowEnd = freezed,Object? loggedPeriodDates = null,Object? predictedPeriodDates = null,Object? fertileDates = null,}) {
  return _then(CyclePrediction(
currentPhase: null == currentPhase ? _self.currentPhase : currentPhase // ignore: cast_nullable_to_non_nullable
as CyclePhase,currentCycleDay: freezed == currentCycleDay ? _self.currentCycleDay : currentCycleDay // ignore: cast_nullable_to_non_nullable
as int?,effectiveCycleLength: null == effectiveCycleLength ? _self.effectiveCycleLength : effectiveCycleLength // ignore: cast_nullable_to_non_nullable
as int,effectivePeriodLength: null == effectivePeriodLength ? _self.effectivePeriodLength : effectivePeriodLength // ignore: cast_nullable_to_non_nullable
as int,lastPeriodStartDate: freezed == lastPeriodStartDate ? _self.lastPeriodStartDate : lastPeriodStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPeriodStartDate: freezed == nextPeriodStartDate ? _self.nextPeriodStartDate : nextPeriodStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPeriodEndDate: freezed == nextPeriodEndDate ? _self.nextPeriodEndDate : nextPeriodEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,daysUntilNextPeriod: freezed == daysUntilNextPeriod ? _self.daysUntilNextPeriod : daysUntilNextPeriod // ignore: cast_nullable_to_non_nullable
as int?,estimatedOvulationDate: freezed == estimatedOvulationDate ? _self.estimatedOvulationDate : estimatedOvulationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,fertileWindowStart: freezed == fertileWindowStart ? _self.fertileWindowStart : fertileWindowStart // ignore: cast_nullable_to_non_nullable
as DateTime?,fertileWindowEnd: freezed == fertileWindowEnd ? _self.fertileWindowEnd : fertileWindowEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,loggedPeriodDates: null == loggedPeriodDates ? _self.loggedPeriodDates : loggedPeriodDates // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,predictedPeriodDates: null == predictedPeriodDates ? _self.predictedPeriodDates : predictedPeriodDates // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,fertileDates: null == fertileDates ? _self.fertileDates : fertileDates // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,
  ));
}

}


/// Adds pattern-matching-related methods to [CyclePrediction].
extension CyclePredictionPatterns on CyclePrediction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CyclePrediction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CyclePrediction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CyclePrediction value)  $default,){
final _that = this;
switch (_that) {
case _CyclePrediction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CyclePrediction value)?  $default,){
final _that = this;
switch (_that) {
case _CyclePrediction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CyclePhase currentPhase,  int? currentCycleDay,  int effectiveCycleLength,  int effectivePeriodLength,  DateTime? lastPeriodStartDate,  DateTime? nextPeriodStartDate,  DateTime? nextPeriodEndDate,  int? daysUntilNextPeriod,  DateTime? estimatedOvulationDate,  DateTime? fertileWindowStart,  DateTime? fertileWindowEnd,  Set<DateTime> loggedPeriodDates,  Set<DateTime> predictedPeriodDates,  Set<DateTime> fertileDates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CyclePrediction() when $default != null:
return $default(_that.currentPhase,_that.currentCycleDay,_that.effectiveCycleLength,_that.effectivePeriodLength,_that.lastPeriodStartDate,_that.nextPeriodStartDate,_that.nextPeriodEndDate,_that.daysUntilNextPeriod,_that.estimatedOvulationDate,_that.fertileWindowStart,_that.fertileWindowEnd,_that.loggedPeriodDates,_that.predictedPeriodDates,_that.fertileDates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CyclePhase currentPhase,  int? currentCycleDay,  int effectiveCycleLength,  int effectivePeriodLength,  DateTime? lastPeriodStartDate,  DateTime? nextPeriodStartDate,  DateTime? nextPeriodEndDate,  int? daysUntilNextPeriod,  DateTime? estimatedOvulationDate,  DateTime? fertileWindowStart,  DateTime? fertileWindowEnd,  Set<DateTime> loggedPeriodDates,  Set<DateTime> predictedPeriodDates,  Set<DateTime> fertileDates)  $default,) {final _that = this;
switch (_that) {
case _CyclePrediction():
return $default(_that.currentPhase,_that.currentCycleDay,_that.effectiveCycleLength,_that.effectivePeriodLength,_that.lastPeriodStartDate,_that.nextPeriodStartDate,_that.nextPeriodEndDate,_that.daysUntilNextPeriod,_that.estimatedOvulationDate,_that.fertileWindowStart,_that.fertileWindowEnd,_that.loggedPeriodDates,_that.predictedPeriodDates,_that.fertileDates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CyclePhase currentPhase,  int? currentCycleDay,  int effectiveCycleLength,  int effectivePeriodLength,  DateTime? lastPeriodStartDate,  DateTime? nextPeriodStartDate,  DateTime? nextPeriodEndDate,  int? daysUntilNextPeriod,  DateTime? estimatedOvulationDate,  DateTime? fertileWindowStart,  DateTime? fertileWindowEnd,  Set<DateTime> loggedPeriodDates,  Set<DateTime> predictedPeriodDates,  Set<DateTime> fertileDates)?  $default,) {final _that = this;
switch (_that) {
case _CyclePrediction() when $default != null:
return $default(_that.currentPhase,_that.currentCycleDay,_that.effectiveCycleLength,_that.effectivePeriodLength,_that.lastPeriodStartDate,_that.nextPeriodStartDate,_that.nextPeriodEndDate,_that.daysUntilNextPeriod,_that.estimatedOvulationDate,_that.fertileWindowStart,_that.fertileWindowEnd,_that.loggedPeriodDates,_that.predictedPeriodDates,_that.fertileDates);case _:
  return null;

}
}

}

/// @nodoc


class _CyclePrediction implements CyclePrediction {
  const _CyclePrediction({required this.currentPhase, this.currentCycleDay, required this.effectiveCycleLength, required this.effectivePeriodLength, this.lastPeriodStartDate, this.nextPeriodStartDate, this.nextPeriodEndDate, this.daysUntilNextPeriod, this.estimatedOvulationDate, this.fertileWindowStart, this.fertileWindowEnd,  Set<DateTime> loggedPeriodDates = const <DateTime>{},  Set<DateTime> predictedPeriodDates = const <DateTime>{},  Set<DateTime> fertileDates = const <DateTime>{}}): _loggedPeriodDates = loggedPeriodDates,_predictedPeriodDates = predictedPeriodDates,_fertileDates = fertileDates;
  

@override final  CyclePhase currentPhase;
@override final  int? currentCycleDay;
@override final  int effectiveCycleLength;
@override final  int effectivePeriodLength;
@override final  DateTime? lastPeriodStartDate;
@override final  DateTime? nextPeriodStartDate;
@override final  DateTime? nextPeriodEndDate;
@override final  int? daysUntilNextPeriod;
@override final  DateTime? estimatedOvulationDate;
@override final  DateTime? fertileWindowStart;
@override final  DateTime? fertileWindowEnd;
 final  Set<DateTime> _loggedPeriodDates;
@override@JsonKey() Set<DateTime> get loggedPeriodDates {
  if (_loggedPeriodDates is EqualUnmodifiableSetView) return _loggedPeriodDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_loggedPeriodDates);
}

 final  Set<DateTime> _predictedPeriodDates;
@override@JsonKey() Set<DateTime> get predictedPeriodDates {
  if (_predictedPeriodDates is EqualUnmodifiableSetView) return _predictedPeriodDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_predictedPeriodDates);
}

 final  Set<DateTime> _fertileDates;
@override@JsonKey() Set<DateTime> get fertileDates {
  if (_fertileDates is EqualUnmodifiableSetView) return _fertileDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_fertileDates);
}


/// Create a copy of CyclePrediction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CyclePredictionCopyWith<_CyclePrediction> get copyWith => __$CyclePredictionCopyWithImpl<_CyclePrediction>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CyclePrediction&&(identical(other.currentPhase, currentPhase) || other.currentPhase == currentPhase)&&(identical(other.currentCycleDay, currentCycleDay) || other.currentCycleDay == currentCycleDay)&&(identical(other.effectiveCycleLength, effectiveCycleLength) || other.effectiveCycleLength == effectiveCycleLength)&&(identical(other.effectivePeriodLength, effectivePeriodLength) || other.effectivePeriodLength == effectivePeriodLength)&&(identical(other.lastPeriodStartDate, lastPeriodStartDate) || other.lastPeriodStartDate == lastPeriodStartDate)&&(identical(other.nextPeriodStartDate, nextPeriodStartDate) || other.nextPeriodStartDate == nextPeriodStartDate)&&(identical(other.nextPeriodEndDate, nextPeriodEndDate) || other.nextPeriodEndDate == nextPeriodEndDate)&&(identical(other.daysUntilNextPeriod, daysUntilNextPeriod) || other.daysUntilNextPeriod == daysUntilNextPeriod)&&(identical(other.estimatedOvulationDate, estimatedOvulationDate) || other.estimatedOvulationDate == estimatedOvulationDate)&&(identical(other.fertileWindowStart, fertileWindowStart) || other.fertileWindowStart == fertileWindowStart)&&(identical(other.fertileWindowEnd, fertileWindowEnd) || other.fertileWindowEnd == fertileWindowEnd)&&const DeepCollectionEquality().equals(other.loggedPeriodDates, _loggedPeriodDates)&&const DeepCollectionEquality().equals(other.predictedPeriodDates, _predictedPeriodDates)&&const DeepCollectionEquality().equals(other.fertileDates, _fertileDates));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currentPhase,currentCycleDay,effectiveCycleLength,effectivePeriodLength,lastPeriodStartDate,nextPeriodStartDate,nextPeriodEndDate,daysUntilNextPeriod,estimatedOvulationDate,fertileWindowStart,fertileWindowEnd,const DeepCollectionEquality().hash(_loggedPeriodDates),const DeepCollectionEquality().hash(_predictedPeriodDates),const DeepCollectionEquality().hash(_fertileDates));
}

@override
String toString() {
    return 'CyclePrediction(currentPhase: $currentPhase, currentCycleDay: $currentCycleDay, effectiveCycleLength: $effectiveCycleLength, effectivePeriodLength: $effectivePeriodLength, lastPeriodStartDate: $lastPeriodStartDate, nextPeriodStartDate: $nextPeriodStartDate, nextPeriodEndDate: $nextPeriodEndDate, daysUntilNextPeriod: $daysUntilNextPeriod, estimatedOvulationDate: $estimatedOvulationDate, fertileWindowStart: $fertileWindowStart, fertileWindowEnd: $fertileWindowEnd, loggedPeriodDates: $loggedPeriodDates, predictedPeriodDates: $predictedPeriodDates, fertileDates: $fertileDates)';
}


}

/// @nodoc
abstract mixin class _$CyclePredictionCopyWith<$Res> implements $CyclePredictionCopyWith<$Res> {
  factory _$CyclePredictionCopyWith(_CyclePrediction value, $Res Function(_CyclePrediction) _then) = __$CyclePredictionCopyWithImpl;
@override @useResult
$Res call({
 CyclePhase currentPhase, int? currentCycleDay, int effectiveCycleLength, int effectivePeriodLength, DateTime? lastPeriodStartDate, DateTime? nextPeriodStartDate, DateTime? nextPeriodEndDate, int? daysUntilNextPeriod, DateTime? estimatedOvulationDate, DateTime? fertileWindowStart, DateTime? fertileWindowEnd, Set<DateTime> loggedPeriodDates, Set<DateTime> predictedPeriodDates, Set<DateTime> fertileDates
});




}
/// @nodoc
class __$CyclePredictionCopyWithImpl<$Res>
    implements _$CyclePredictionCopyWith<$Res> {
  __$CyclePredictionCopyWithImpl(this._self, this._then);

  final _CyclePrediction _self;
  final $Res Function(_CyclePrediction) _then;

/// Create a copy of CyclePrediction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPhase = null,Object? currentCycleDay = freezed,Object? effectiveCycleLength = null,Object? effectivePeriodLength = null,Object? lastPeriodStartDate = freezed,Object? nextPeriodStartDate = freezed,Object? nextPeriodEndDate = freezed,Object? daysUntilNextPeriod = freezed,Object? estimatedOvulationDate = freezed,Object? fertileWindowStart = freezed,Object? fertileWindowEnd = freezed,Object? loggedPeriodDates = null,Object? predictedPeriodDates = null,Object? fertileDates = null,}) {
  return _then(_CyclePrediction(
currentPhase: null == currentPhase ? _self.currentPhase : currentPhase // ignore: cast_nullable_to_non_nullable
as CyclePhase,currentCycleDay: freezed == currentCycleDay ? _self.currentCycleDay : currentCycleDay // ignore: cast_nullable_to_non_nullable
as int?,effectiveCycleLength: null == effectiveCycleLength ? _self.effectiveCycleLength : effectiveCycleLength // ignore: cast_nullable_to_non_nullable
as int,effectivePeriodLength: null == effectivePeriodLength ? _self.effectivePeriodLength : effectivePeriodLength // ignore: cast_nullable_to_non_nullable
as int,lastPeriodStartDate: freezed == lastPeriodStartDate ? _self.lastPeriodStartDate : lastPeriodStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPeriodStartDate: freezed == nextPeriodStartDate ? _self.nextPeriodStartDate : nextPeriodStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,nextPeriodEndDate: freezed == nextPeriodEndDate ? _self.nextPeriodEndDate : nextPeriodEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,daysUntilNextPeriod: freezed == daysUntilNextPeriod ? _self.daysUntilNextPeriod : daysUntilNextPeriod // ignore: cast_nullable_to_non_nullable
as int?,estimatedOvulationDate: freezed == estimatedOvulationDate ? _self.estimatedOvulationDate : estimatedOvulationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,fertileWindowStart: freezed == fertileWindowStart ? _self.fertileWindowStart : fertileWindowStart // ignore: cast_nullable_to_non_nullable
as DateTime?,fertileWindowEnd: freezed == fertileWindowEnd ? _self.fertileWindowEnd : fertileWindowEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,loggedPeriodDates: null == loggedPeriodDates ? _self._loggedPeriodDates : loggedPeriodDates // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,predictedPeriodDates: null == predictedPeriodDates ? _self._predictedPeriodDates : predictedPeriodDates // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,fertileDates: null == fertileDates ? _self._fertileDates : fertileDates // ignore: cast_nullable_to_non_nullable
as Set<DateTime>,
  ));
}


}

// dart format on
