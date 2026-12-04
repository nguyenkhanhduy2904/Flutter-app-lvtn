// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderDetailState {

 OrderDetailLoadStatus get loadStatus; String? get error; OrderDetailResponse? get orderResponse;
/// Create a copy of OrderDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailStateCopyWith<OrderDetailState> get copyWith => _$OrderDetailStateCopyWithImpl<OrderDetailState>(this as OrderDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.error, error) || other.error == error)&&(identical(other.orderResponse, orderResponse) || other.orderResponse == orderResponse));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,error,orderResponse);

@override
String toString() {
  return 'OrderDetailState(loadStatus: $loadStatus, error: $error, orderResponse: $orderResponse)';
}


}

/// @nodoc
abstract mixin class $OrderDetailStateCopyWith<$Res>  {
  factory $OrderDetailStateCopyWith(OrderDetailState value, $Res Function(OrderDetailState) _then) = _$OrderDetailStateCopyWithImpl;
@useResult
$Res call({
 OrderDetailLoadStatus loadStatus, String? error, OrderDetailResponse? orderResponse
});


$OrderDetailResponseCopyWith<$Res>? get orderResponse;

}
/// @nodoc
class _$OrderDetailStateCopyWithImpl<$Res>
    implements $OrderDetailStateCopyWith<$Res> {
  _$OrderDetailStateCopyWithImpl(this._self, this._then);

  final OrderDetailState _self;
  final $Res Function(OrderDetailState) _then;

/// Create a copy of OrderDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? error = freezed,Object? orderResponse = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderDetailLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,orderResponse: freezed == orderResponse ? _self.orderResponse : orderResponse // ignore: cast_nullable_to_non_nullable
as OrderDetailResponse?,
  ));
}
/// Create a copy of OrderDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDetailResponseCopyWith<$Res>? get orderResponse {
    if (_self.orderResponse == null) {
    return null;
  }

  return $OrderDetailResponseCopyWith<$Res>(_self.orderResponse!, (value) {
    return _then(_self.copyWith(orderResponse: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderDetailState].
extension OrderDetailStatePatterns on OrderDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDetailState value)  $default,){
final _that = this;
switch (_that) {
case _OrderDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderDetailLoadStatus loadStatus,  String? error,  OrderDetailResponse? orderResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDetailState() when $default != null:
return $default(_that.loadStatus,_that.error,_that.orderResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderDetailLoadStatus loadStatus,  String? error,  OrderDetailResponse? orderResponse)  $default,) {final _that = this;
switch (_that) {
case _OrderDetailState():
return $default(_that.loadStatus,_that.error,_that.orderResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderDetailLoadStatus loadStatus,  String? error,  OrderDetailResponse? orderResponse)?  $default,) {final _that = this;
switch (_that) {
case _OrderDetailState() when $default != null:
return $default(_that.loadStatus,_that.error,_that.orderResponse);case _:
  return null;

}
}

}

/// @nodoc


class _OrderDetailState implements OrderDetailState {
  const _OrderDetailState({this.loadStatus = OrderDetailLoadStatus.initial, this.error, this.orderResponse});
  

@override@JsonKey() final  OrderDetailLoadStatus loadStatus;
@override final  String? error;
@override final  OrderDetailResponse? orderResponse;

/// Create a copy of OrderDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDetailStateCopyWith<_OrderDetailState> get copyWith => __$OrderDetailStateCopyWithImpl<_OrderDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDetailState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.error, error) || other.error == error)&&(identical(other.orderResponse, orderResponse) || other.orderResponse == orderResponse));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,error,orderResponse);

@override
String toString() {
  return 'OrderDetailState(loadStatus: $loadStatus, error: $error, orderResponse: $orderResponse)';
}


}

/// @nodoc
abstract mixin class _$OrderDetailStateCopyWith<$Res> implements $OrderDetailStateCopyWith<$Res> {
  factory _$OrderDetailStateCopyWith(_OrderDetailState value, $Res Function(_OrderDetailState) _then) = __$OrderDetailStateCopyWithImpl;
@override @useResult
$Res call({
 OrderDetailLoadStatus loadStatus, String? error, OrderDetailResponse? orderResponse
});


@override $OrderDetailResponseCopyWith<$Res>? get orderResponse;

}
/// @nodoc
class __$OrderDetailStateCopyWithImpl<$Res>
    implements _$OrderDetailStateCopyWith<$Res> {
  __$OrderDetailStateCopyWithImpl(this._self, this._then);

  final _OrderDetailState _self;
  final $Res Function(_OrderDetailState) _then;

/// Create a copy of OrderDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? error = freezed,Object? orderResponse = freezed,}) {
  return _then(_OrderDetailState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderDetailLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,orderResponse: freezed == orderResponse ? _self.orderResponse : orderResponse // ignore: cast_nullable_to_non_nullable
as OrderDetailResponse?,
  ));
}

/// Create a copy of OrderDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDetailResponseCopyWith<$Res>? get orderResponse {
    if (_self.orderResponse == null) {
    return null;
  }

  return $OrderDetailResponseCopyWith<$Res>(_self.orderResponse!, (value) {
    return _then(_self.copyWith(orderResponse: value));
  });
}
}

// dart format on
