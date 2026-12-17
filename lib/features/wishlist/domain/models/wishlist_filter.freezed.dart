// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistFilterState {

 WishlistStatusFilter get status; String? get category; WishlistPriority? get priority; WishlistSortBy get sortBy; String get searchQuery;
/// Create a copy of WishlistFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistFilterStateCopyWith<WishlistFilterState> get copyWith => _$WishlistFilterStateCopyWithImpl<WishlistFilterState>(this as WishlistFilterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WishlistFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistFilterState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.sortBy, _this.sortBy) || other.sortBy == _this.sortBy)&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery));
}


@override
int get hashCode {
  final _this = this as WishlistFilterState;
  return Object.hash(runtimeType,_this.status,_this.category,_this.priority,_this.sortBy,_this.searchQuery);
}

@override
String toString() {
  final _this = this as WishlistFilterState;
  return 'WishlistFilterState(status: ${_this.status}, category: ${_this.category}, priority: ${_this.priority}, sortBy: ${_this.sortBy}, searchQuery: ${_this.searchQuery})';
}


}

/// @nodoc
abstract mixin class $WishlistFilterStateCopyWith<$Res>  {
  factory $WishlistFilterStateCopyWith(WishlistFilterState value, $Res Function(WishlistFilterState) _then) = _$WishlistFilterStateCopyWithImpl;
@useResult
$Res call({
 WishlistStatusFilter status, String? category, WishlistPriority? priority, WishlistSortBy sortBy, String searchQuery
});




}
/// @nodoc
class _$WishlistFilterStateCopyWithImpl<$Res>
    implements $WishlistFilterStateCopyWith<$Res> {
  _$WishlistFilterStateCopyWithImpl(this._self, this._then);

  final WishlistFilterState _self;
  final $Res Function(WishlistFilterState) _then;

/// Create a copy of WishlistFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? category = freezed,Object? priority = freezed,Object? sortBy = null,Object? searchQuery = null,}) {
  return _then(WishlistFilterState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WishlistStatusFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as WishlistPriority?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as WishlistSortBy,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistFilterState].
extension WishlistFilterStatePatterns on WishlistFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistFilterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistFilterState value)  $default,){
final _that = this;
switch (_that) {
case _WishlistFilterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistFilterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WishlistStatusFilter status,  String? category,  WishlistPriority? priority,  WishlistSortBy sortBy,  String searchQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistFilterState() when $default != null:
return $default(_that.status,_that.category,_that.priority,_that.sortBy,_that.searchQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WishlistStatusFilter status,  String? category,  WishlistPriority? priority,  WishlistSortBy sortBy,  String searchQuery)  $default,) {final _that = this;
switch (_that) {
case _WishlistFilterState():
return $default(_that.status,_that.category,_that.priority,_that.sortBy,_that.searchQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WishlistStatusFilter status,  String? category,  WishlistPriority? priority,  WishlistSortBy sortBy,  String searchQuery)?  $default,) {final _that = this;
switch (_that) {
case _WishlistFilterState() when $default != null:
return $default(_that.status,_that.category,_that.priority,_that.sortBy,_that.searchQuery);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistFilterState implements WishlistFilterState {
  const _WishlistFilterState({this.status = WishlistStatusFilter.wanted, this.category, this.priority, this.sortBy = WishlistSortBy.priorityDesc, this.searchQuery = ''});
  

@override@JsonKey() final  WishlistStatusFilter status;
@override final  String? category;
@override final  WishlistPriority? priority;
@override@JsonKey() final  WishlistSortBy sortBy;
@override@JsonKey() final  String searchQuery;

/// Create a copy of WishlistFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistFilterStateCopyWith<_WishlistFilterState> get copyWith => __$WishlistFilterStateCopyWithImpl<_WishlistFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistFilterState&&(identical(other.status, status) || other.status == status)&&(identical(other.category, category) || other.category == category)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,category,priority,sortBy,searchQuery);
}

@override
String toString() {
    return 'WishlistFilterState(status: $status, category: $category, priority: $priority, sortBy: $sortBy, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class _$WishlistFilterStateCopyWith<$Res> implements $WishlistFilterStateCopyWith<$Res> {
  factory _$WishlistFilterStateCopyWith(_WishlistFilterState value, $Res Function(_WishlistFilterState) _then) = __$WishlistFilterStateCopyWithImpl;
@override @useResult
$Res call({
 WishlistStatusFilter status, String? category, WishlistPriority? priority, WishlistSortBy sortBy, String searchQuery
});




}
/// @nodoc
class __$WishlistFilterStateCopyWithImpl<$Res>
    implements _$WishlistFilterStateCopyWith<$Res> {
  __$WishlistFilterStateCopyWithImpl(this._self, this._then);

  final _WishlistFilterState _self;
  final $Res Function(_WishlistFilterState) _then;

/// Create a copy of WishlistFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? category = freezed,Object? priority = freezed,Object? sortBy = null,Object? searchQuery = null,}) {
  return _then(_WishlistFilterState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WishlistStatusFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as WishlistPriority?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as WishlistSortBy,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
