// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cycle_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CycleProfile {

 String get id; String get name; String get relationshipLabel; String get avatarKey; int get colorValue; int get averageCycleLength; int get averagePeriodLength; bool get remindersEnabled; int get reminderDaysBefore;@TimestampConverter() DateTime get createdAt;
/// Create a copy of CycleProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CycleProfileCopyWith<CycleProfile> get copyWith => _$CycleProfileCopyWithImpl<CycleProfile>(this as CycleProfile, _$identity);

  /// Serializes this CycleProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CycleProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CycleProfile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.relationshipLabel, _this.relationshipLabel) || other.relationshipLabel == _this.relationshipLabel)&&(identical(other.avatarKey, _this.avatarKey) || other.avatarKey == _this.avatarKey)&&(identical(other.colorValue, _this.colorValue) || other.colorValue == _this.colorValue)&&(identical(other.averageCycleLength, _this.averageCycleLength) || other.averageCycleLength == _this.averageCycleLength)&&(identical(other.averagePeriodLength, _this.averagePeriodLength) || other.averagePeriodLength == _this.averagePeriodLength)&&(identical(other.remindersEnabled, _this.remindersEnabled) || other.remindersEnabled == _this.remindersEnabled)&&(identical(other.reminderDaysBefore, _this.reminderDaysBefore) || other.reminderDaysBefore == _this.reminderDaysBefore)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CycleProfile;
  return Object.hash(runtimeType,_this.id,_this.name,_this.relationshipLabel,_this.avatarKey,_this.colorValue,_this.averageCycleLength,_this.averagePeriodLength,_this.remindersEnabled,_this.reminderDaysBefore,_this.createdAt);
}

@override
String toString() {
  final _this = this as CycleProfile;
  return 'CycleProfile(id: ${_this.id}, name: ${_this.name}, relationshipLabel: ${_this.relationshipLabel}, avatarKey: ${_this.avatarKey}, colorValue: ${_this.colorValue}, averageCycleLength: ${_this.averageCycleLength}, averagePeriodLength: ${_this.averagePeriodLength}, remindersEnabled: ${_this.remindersEnabled}, reminderDaysBefore: ${_this.reminderDaysBefore}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $CycleProfileCopyWith<$Res>  {
  factory $CycleProfileCopyWith(CycleProfile value, $Res Function(CycleProfile) _then) = _$CycleProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, String relationshipLabel, String avatarKey, int colorValue, int averageCycleLength, int averagePeriodLength, bool remindersEnabled, int reminderDaysBefore,@TimestampConverter() DateTime createdAt
});




}
/// @nodoc
class _$CycleProfileCopyWithImpl<$Res>
    implements $CycleProfileCopyWith<$Res> {
  _$CycleProfileCopyWithImpl(this._self, this._then);

  final CycleProfile _self;
  final $Res Function(CycleProfile) _then;

/// Create a copy of CycleProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? relationshipLabel = null,Object? avatarKey = null,Object? colorValue = null,Object? averageCycleLength = null,Object? averagePeriodLength = null,Object? remindersEnabled = null,Object? reminderDaysBefore = null,Object? createdAt = null,}) {
  return _then(CycleProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,relationshipLabel: null == relationshipLabel ? _self.relationshipLabel : relationshipLabel // ignore: cast_nullable_to_non_nullable
as String,avatarKey: null == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,averageCycleLength: null == averageCycleLength ? _self.averageCycleLength : averageCycleLength // ignore: cast_nullable_to_non_nullable
as int,averagePeriodLength: null == averagePeriodLength ? _self.averagePeriodLength : averagePeriodLength // ignore: cast_nullable_to_non_nullable
as int,remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDaysBefore: null == reminderDaysBefore ? _self.reminderDaysBefore : reminderDaysBefore // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CycleProfile].
extension CycleProfilePatterns on CycleProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CycleProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CycleProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CycleProfile value)  $default,){
final _that = this;
switch (_that) {
case _CycleProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CycleProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CycleProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String relationshipLabel,  String avatarKey,  int colorValue,  int averageCycleLength,  int averagePeriodLength,  bool remindersEnabled,  int reminderDaysBefore, @TimestampConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CycleProfile() when $default != null:
return $default(_that.id,_that.name,_that.relationshipLabel,_that.avatarKey,_that.colorValue,_that.averageCycleLength,_that.averagePeriodLength,_that.remindersEnabled,_that.reminderDaysBefore,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String relationshipLabel,  String avatarKey,  int colorValue,  int averageCycleLength,  int averagePeriodLength,  bool remindersEnabled,  int reminderDaysBefore, @TimestampConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CycleProfile():
return $default(_that.id,_that.name,_that.relationshipLabel,_that.avatarKey,_that.colorValue,_that.averageCycleLength,_that.averagePeriodLength,_that.remindersEnabled,_that.reminderDaysBefore,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String relationshipLabel,  String avatarKey,  int colorValue,  int averageCycleLength,  int averagePeriodLength,  bool remindersEnabled,  int reminderDaysBefore, @TimestampConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CycleProfile() when $default != null:
return $default(_that.id,_that.name,_that.relationshipLabel,_that.avatarKey,_that.colorValue,_that.averageCycleLength,_that.averagePeriodLength,_that.remindersEnabled,_that.reminderDaysBefore,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CycleProfile implements CycleProfile {
  const _CycleProfile({required this.id, required this.name, this.relationshipLabel = 'Self', this.avatarKey = 'person', this.colorValue = 0xFFE11D48, this.averageCycleLength = AppConstants.defaultCycleLengthDays, this.averagePeriodLength = AppConstants.defaultPeriodLengthDays, this.remindersEnabled = true, this.reminderDaysBefore = AppConstants.defaultCycleReminderDaysBefore, @TimestampConverter() required this.createdAt});
  factory _CycleProfile.fromJson(Map<String, dynamic> json) => _$CycleProfileFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  String relationshipLabel;
@override@JsonKey() final  String avatarKey;
@override@JsonKey() final  int colorValue;
@override@JsonKey() final  int averageCycleLength;
@override@JsonKey() final  int averagePeriodLength;
@override@JsonKey() final  bool remindersEnabled;
@override@JsonKey() final  int reminderDaysBefore;
@override@TimestampConverter() final  DateTime createdAt;

/// Create a copy of CycleProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CycleProfileCopyWith<_CycleProfile> get copyWith => __$CycleProfileCopyWithImpl<_CycleProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CycleProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CycleProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.relationshipLabel, relationshipLabel) || other.relationshipLabel == relationshipLabel)&&(identical(other.avatarKey, avatarKey) || other.avatarKey == avatarKey)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.averageCycleLength, averageCycleLength) || other.averageCycleLength == averageCycleLength)&&(identical(other.averagePeriodLength, averagePeriodLength) || other.averagePeriodLength == averagePeriodLength)&&(identical(other.remindersEnabled, remindersEnabled) || other.remindersEnabled == remindersEnabled)&&(identical(other.reminderDaysBefore, reminderDaysBefore) || other.reminderDaysBefore == reminderDaysBefore)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,relationshipLabel,avatarKey,colorValue,averageCycleLength,averagePeriodLength,remindersEnabled,reminderDaysBefore,createdAt);
}

@override
String toString() {
    return 'CycleProfile(id: $id, name: $name, relationshipLabel: $relationshipLabel, avatarKey: $avatarKey, colorValue: $colorValue, averageCycleLength: $averageCycleLength, averagePeriodLength: $averagePeriodLength, remindersEnabled: $remindersEnabled, reminderDaysBefore: $reminderDaysBefore, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CycleProfileCopyWith<$Res> implements $CycleProfileCopyWith<$Res> {
  factory _$CycleProfileCopyWith(_CycleProfile value, $Res Function(_CycleProfile) _then) = __$CycleProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String relationshipLabel, String avatarKey, int colorValue, int averageCycleLength, int averagePeriodLength, bool remindersEnabled, int reminderDaysBefore,@TimestampConverter() DateTime createdAt
});




}
/// @nodoc
class __$CycleProfileCopyWithImpl<$Res>
    implements _$CycleProfileCopyWith<$Res> {
  __$CycleProfileCopyWithImpl(this._self, this._then);

  final _CycleProfile _self;
  final $Res Function(_CycleProfile) _then;

/// Create a copy of CycleProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? relationshipLabel = null,Object? avatarKey = null,Object? colorValue = null,Object? averageCycleLength = null,Object? averagePeriodLength = null,Object? remindersEnabled = null,Object? reminderDaysBefore = null,Object? createdAt = null,}) {
  return _then(_CycleProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,relationshipLabel: null == relationshipLabel ? _self.relationshipLabel : relationshipLabel // ignore: cast_nullable_to_non_nullable
as String,avatarKey: null == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String,colorValue: null == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int,averageCycleLength: null == averageCycleLength ? _self.averageCycleLength : averageCycleLength // ignore: cast_nullable_to_non_nullable
as int,averagePeriodLength: null == averagePeriodLength ? _self.averagePeriodLength : averagePeriodLength // ignore: cast_nullable_to_non_nullable
as int,remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDaysBefore: null == reminderDaysBefore ? _self.reminderDaysBefore : reminderDaysBefore // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
