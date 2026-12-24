// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistic_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatisticState {

 StatisticLoadStatus get loadStatus; String? get error;/// First and last day of the requested range (local, both included).
 DateTime? get fromDay; DateTime? get toDay;/// Figures for [fromDay] to [toDay], null until they have loaded.
 StatisticResponse? get statistic;
/// Create a copy of StatisticState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticStateCopyWith<StatisticState> get copyWith => _$StatisticStateCopyWithImpl<StatisticState>(this as StatisticState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.error, error) || other.error == error)&&(identical(other.fromDay, fromDay) || other.fromDay == fromDay)&&(identical(other.toDay, toDay) || other.toDay == toDay)&&(identical(other.statistic, statistic) || other.statistic == statistic));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,error,fromDay,toDay,statistic);

@override
String toString() {
  return 'StatisticState(loadStatus: $loadStatus, error: $error, fromDay: $fromDay, toDay: $toDay, statistic: $statistic)';
}


}

/// @nodoc
abstract mixin class $StatisticStateCopyWith<$Res>  {
  factory $StatisticStateCopyWith(StatisticState value, $Res Function(StatisticState) _then) = _$StatisticStateCopyWithImpl;
@useResult
$Res call({
 StatisticLoadStatus loadStatus, String? error, DateTime? fromDay, DateTime? toDay, StatisticResponse? statistic
});


$StatisticResponseCopyWith<$Res>? get statistic;

}
/// @nodoc
class _$StatisticStateCopyWithImpl<$Res>
    implements $StatisticStateCopyWith<$Res> {
  _$StatisticStateCopyWithImpl(this._self, this._then);

  final StatisticState _self;
  final $Res Function(StatisticState) _then;

/// Create a copy of StatisticState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? error = freezed,Object? fromDay = freezed,Object? toDay = freezed,Object? statistic = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as StatisticLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,fromDay: freezed == fromDay ? _self.fromDay : fromDay // ignore: cast_nullable_to_non_nullable
as DateTime?,toDay: freezed == toDay ? _self.toDay : toDay // ignore: cast_nullable_to_non_nullable
as DateTime?,statistic: freezed == statistic ? _self.statistic : statistic // ignore: cast_nullable_to_non_nullable
as StatisticResponse?,
  ));
}
/// Create a copy of StatisticState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticResponseCopyWith<$Res>? get statistic {
    if (_self.statistic == null) {
    return null;
  }

  return $StatisticResponseCopyWith<$Res>(_self.statistic!, (value) {
    return _then(_self.copyWith(statistic: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatisticState].
extension StatisticStatePatterns on StatisticState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticState value)  $default,){
final _that = this;
switch (_that) {
case _StatisticState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticState value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatisticLoadStatus loadStatus,  String? error,  DateTime? fromDay,  DateTime? toDay,  StatisticResponse? statistic)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticState() when $default != null:
return $default(_that.loadStatus,_that.error,_that.fromDay,_that.toDay,_that.statistic);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatisticLoadStatus loadStatus,  String? error,  DateTime? fromDay,  DateTime? toDay,  StatisticResponse? statistic)  $default,) {final _that = this;
switch (_that) {
case _StatisticState():
return $default(_that.loadStatus,_that.error,_that.fromDay,_that.toDay,_that.statistic);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatisticLoadStatus loadStatus,  String? error,  DateTime? fromDay,  DateTime? toDay,  StatisticResponse? statistic)?  $default,) {final _that = this;
switch (_that) {
case _StatisticState() when $default != null:
return $default(_that.loadStatus,_that.error,_that.fromDay,_that.toDay,_that.statistic);case _:
  return null;

}
}

}

/// @nodoc


class _StatisticState implements StatisticState {
  const _StatisticState({this.loadStatus = StatisticLoadStatus.initial, this.error, this.fromDay, this.toDay, this.statistic});
  

@override@JsonKey() final  StatisticLoadStatus loadStatus;
@override final  String? error;
/// First and last day of the requested range (local, both included).
@override final  DateTime? fromDay;
@override final  DateTime? toDay;
/// Figures for [fromDay] to [toDay], null until they have loaded.
@override final  StatisticResponse? statistic;

/// Create a copy of StatisticState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticStateCopyWith<_StatisticState> get copyWith => __$StatisticStateCopyWithImpl<_StatisticState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.error, error) || other.error == error)&&(identical(other.fromDay, fromDay) || other.fromDay == fromDay)&&(identical(other.toDay, toDay) || other.toDay == toDay)&&(identical(other.statistic, statistic) || other.statistic == statistic));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,error,fromDay,toDay,statistic);

@override
String toString() {
  return 'StatisticState(loadStatus: $loadStatus, error: $error, fromDay: $fromDay, toDay: $toDay, statistic: $statistic)';
}


}

/// @nodoc
abstract mixin class _$StatisticStateCopyWith<$Res> implements $StatisticStateCopyWith<$Res> {
  factory _$StatisticStateCopyWith(_StatisticState value, $Res Function(_StatisticState) _then) = __$StatisticStateCopyWithImpl;
@override @useResult
$Res call({
 StatisticLoadStatus loadStatus, String? error, DateTime? fromDay, DateTime? toDay, StatisticResponse? statistic
});


@override $StatisticResponseCopyWith<$Res>? get statistic;

}
/// @nodoc
class __$StatisticStateCopyWithImpl<$Res>
    implements _$StatisticStateCopyWith<$Res> {
  __$StatisticStateCopyWithImpl(this._self, this._then);

  final _StatisticState _self;
  final $Res Function(_StatisticState) _then;

/// Create a copy of StatisticState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? error = freezed,Object? fromDay = freezed,Object? toDay = freezed,Object? statistic = freezed,}) {
  return _then(_StatisticState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as StatisticLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,fromDay: freezed == fromDay ? _self.fromDay : fromDay // ignore: cast_nullable_to_non_nullable
as DateTime?,toDay: freezed == toDay ? _self.toDay : toDay // ignore: cast_nullable_to_non_nullable
as DateTime?,statistic: freezed == statistic ? _self.statistic : statistic // ignore: cast_nullable_to_non_nullable
as StatisticResponse?,
  ));
}

/// Create a copy of StatisticState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatisticResponseCopyWith<$Res>? get statistic {
    if (_self.statistic == null) {
    return null;
  }

  return $StatisticResponseCopyWith<$Res>(_self.statistic!, (value) {
    return _then(_self.copyWith(statistic: value));
  });
}
}

// dart format on
