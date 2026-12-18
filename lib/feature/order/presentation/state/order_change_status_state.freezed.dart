// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_change_status_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderChangeStatusState {

 OrderChangeStatusStatus get statusStatus; String? get errorMessage; OrderDetailResponse? get orderResponse;
/// Create a copy of OrderChangeStatusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderChangeStatusStateCopyWith<OrderChangeStatusState> get copyWith => _$OrderChangeStatusStateCopyWithImpl<OrderChangeStatusState>(this as OrderChangeStatusState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderChangeStatusState&&(identical(other.statusStatus, statusStatus) || other.statusStatus == statusStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.orderResponse, orderResponse) || other.orderResponse == orderResponse));
}


@override
int get hashCode => Object.hash(runtimeType,statusStatus,errorMessage,orderResponse);

@override
String toString() {
  return 'OrderChangeStatusState(statusStatus: $statusStatus, errorMessage: $errorMessage, orderResponse: $orderResponse)';
}


}

/// @nodoc
abstract mixin class $OrderChangeStatusStateCopyWith<$Res>  {
  factory $OrderChangeStatusStateCopyWith(OrderChangeStatusState value, $Res Function(OrderChangeStatusState) _then) = _$OrderChangeStatusStateCopyWithImpl;
@useResult
$Res call({
 OrderChangeStatusStatus statusStatus, String? errorMessage, OrderDetailResponse? orderResponse
});


$OrderDetailResponseCopyWith<$Res>? get orderResponse;

}
/// @nodoc
class _$OrderChangeStatusStateCopyWithImpl<$Res>
    implements $OrderChangeStatusStateCopyWith<$Res> {
  _$OrderChangeStatusStateCopyWithImpl(this._self, this._then);

  final OrderChangeStatusState _self;
  final $Res Function(OrderChangeStatusState) _then;

/// Create a copy of OrderChangeStatusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusStatus = null,Object? errorMessage = freezed,Object? orderResponse = freezed,}) {
  return _then(_self.copyWith(
statusStatus: null == statusStatus ? _self.statusStatus : statusStatus // ignore: cast_nullable_to_non_nullable
as OrderChangeStatusStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,orderResponse: freezed == orderResponse ? _self.orderResponse : orderResponse // ignore: cast_nullable_to_non_nullable
as OrderDetailResponse?,
  ));
}
/// Create a copy of OrderChangeStatusState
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


/// Adds pattern-matching-related methods to [OrderChangeStatusState].
extension OrderChangeStatusStatePatterns on OrderChangeStatusState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderChangeStatusState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderChangeStatusState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderChangeStatusState value)  $default,){
final _that = this;
switch (_that) {
case _OrderChangeStatusState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderChangeStatusState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderChangeStatusState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderChangeStatusStatus statusStatus,  String? errorMessage,  OrderDetailResponse? orderResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderChangeStatusState() when $default != null:
return $default(_that.statusStatus,_that.errorMessage,_that.orderResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderChangeStatusStatus statusStatus,  String? errorMessage,  OrderDetailResponse? orderResponse)  $default,) {final _that = this;
switch (_that) {
case _OrderChangeStatusState():
return $default(_that.statusStatus,_that.errorMessage,_that.orderResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderChangeStatusStatus statusStatus,  String? errorMessage,  OrderDetailResponse? orderResponse)?  $default,) {final _that = this;
switch (_that) {
case _OrderChangeStatusState() when $default != null:
return $default(_that.statusStatus,_that.errorMessage,_that.orderResponse);case _:
  return null;

}
}

}

/// @nodoc


class _OrderChangeStatusState implements OrderChangeStatusState {
  const _OrderChangeStatusState({this.statusStatus = OrderChangeStatusStatus.idle, this.errorMessage, this.orderResponse});
  

@override@JsonKey() final  OrderChangeStatusStatus statusStatus;
@override final  String? errorMessage;
@override final  OrderDetailResponse? orderResponse;

/// Create a copy of OrderChangeStatusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderChangeStatusStateCopyWith<_OrderChangeStatusState> get copyWith => __$OrderChangeStatusStateCopyWithImpl<_OrderChangeStatusState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderChangeStatusState&&(identical(other.statusStatus, statusStatus) || other.statusStatus == statusStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.orderResponse, orderResponse) || other.orderResponse == orderResponse));
}


@override
int get hashCode => Object.hash(runtimeType,statusStatus,errorMessage,orderResponse);

@override
String toString() {
  return 'OrderChangeStatusState(statusStatus: $statusStatus, errorMessage: $errorMessage, orderResponse: $orderResponse)';
}


}

/// @nodoc
abstract mixin class _$OrderChangeStatusStateCopyWith<$Res> implements $OrderChangeStatusStateCopyWith<$Res> {
  factory _$OrderChangeStatusStateCopyWith(_OrderChangeStatusState value, $Res Function(_OrderChangeStatusState) _then) = __$OrderChangeStatusStateCopyWithImpl;
@override @useResult
$Res call({
 OrderChangeStatusStatus statusStatus, String? errorMessage, OrderDetailResponse? orderResponse
});


@override $OrderDetailResponseCopyWith<$Res>? get orderResponse;

}
/// @nodoc
class __$OrderChangeStatusStateCopyWithImpl<$Res>
    implements _$OrderChangeStatusStateCopyWith<$Res> {
  __$OrderChangeStatusStateCopyWithImpl(this._self, this._then);

  final _OrderChangeStatusState _self;
  final $Res Function(_OrderChangeStatusState) _then;

/// Create a copy of OrderChangeStatusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusStatus = null,Object? errorMessage = freezed,Object? orderResponse = freezed,}) {
  return _then(_OrderChangeStatusState(
statusStatus: null == statusStatus ? _self.statusStatus : statusStatus // ignore: cast_nullable_to_non_nullable
as OrderChangeStatusStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,orderResponse: freezed == orderResponse ? _self.orderResponse : orderResponse // ignore: cast_nullable_to_non_nullable
as OrderDetailResponse?,
  ));
}

/// Create a copy of OrderChangeStatusState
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
