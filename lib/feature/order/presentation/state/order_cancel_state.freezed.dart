// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_cancel_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderCancelState {

 OrderCancelStatus get cancelStatus; String? get errorMessage; OrderDetailResponse? get response;
/// Create a copy of OrderCancelState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCancelStateCopyWith<OrderCancelState> get copyWith => _$OrderCancelStateCopyWithImpl<OrderCancelState>(this as OrderCancelState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCancelState&&(identical(other.cancelStatus, cancelStatus) || other.cancelStatus == cancelStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,cancelStatus,errorMessage,response);

@override
String toString() {
  return 'OrderCancelState(cancelStatus: $cancelStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $OrderCancelStateCopyWith<$Res>  {
  factory $OrderCancelStateCopyWith(OrderCancelState value, $Res Function(OrderCancelState) _then) = _$OrderCancelStateCopyWithImpl;
@useResult
$Res call({
 OrderCancelStatus cancelStatus, String? errorMessage, OrderDetailResponse? response
});


$OrderDetailResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$OrderCancelStateCopyWithImpl<$Res>
    implements $OrderCancelStateCopyWith<$Res> {
  _$OrderCancelStateCopyWithImpl(this._self, this._then);

  final OrderCancelState _self;
  final $Res Function(OrderCancelState) _then;

/// Create a copy of OrderCancelState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cancelStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
cancelStatus: null == cancelStatus ? _self.cancelStatus : cancelStatus // ignore: cast_nullable_to_non_nullable
as OrderCancelStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as OrderDetailResponse?,
  ));
}
/// Create a copy of OrderCancelState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDetailResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $OrderDetailResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderCancelState].
extension OrderCancelStatePatterns on OrderCancelState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCancelState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCancelState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCancelState value)  $default,){
final _that = this;
switch (_that) {
case _OrderCancelState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCancelState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCancelState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderCancelStatus cancelStatus,  String? errorMessage,  OrderDetailResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCancelState() when $default != null:
return $default(_that.cancelStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderCancelStatus cancelStatus,  String? errorMessage,  OrderDetailResponse? response)  $default,) {final _that = this;
switch (_that) {
case _OrderCancelState():
return $default(_that.cancelStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderCancelStatus cancelStatus,  String? errorMessage,  OrderDetailResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _OrderCancelState() when $default != null:
return $default(_that.cancelStatus,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _OrderCancelState implements OrderCancelState {
  const _OrderCancelState({this.cancelStatus = OrderCancelStatus.idle, this.errorMessage, this.response});
  

@override@JsonKey() final  OrderCancelStatus cancelStatus;
@override final  String? errorMessage;
@override final  OrderDetailResponse? response;

/// Create a copy of OrderCancelState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCancelStateCopyWith<_OrderCancelState> get copyWith => __$OrderCancelStateCopyWithImpl<_OrderCancelState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCancelState&&(identical(other.cancelStatus, cancelStatus) || other.cancelStatus == cancelStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,cancelStatus,errorMessage,response);

@override
String toString() {
  return 'OrderCancelState(cancelStatus: $cancelStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$OrderCancelStateCopyWith<$Res> implements $OrderCancelStateCopyWith<$Res> {
  factory _$OrderCancelStateCopyWith(_OrderCancelState value, $Res Function(_OrderCancelState) _then) = __$OrderCancelStateCopyWithImpl;
@override @useResult
$Res call({
 OrderCancelStatus cancelStatus, String? errorMessage, OrderDetailResponse? response
});


@override $OrderDetailResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$OrderCancelStateCopyWithImpl<$Res>
    implements _$OrderCancelStateCopyWith<$Res> {
  __$OrderCancelStateCopyWithImpl(this._self, this._then);

  final _OrderCancelState _self;
  final $Res Function(_OrderCancelState) _then;

/// Create a copy of OrderCancelState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cancelStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_OrderCancelState(
cancelStatus: null == cancelStatus ? _self.cancelStatus : cancelStatus // ignore: cast_nullable_to_non_nullable
as OrderCancelStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as OrderDetailResponse?,
  ));
}

/// Create a copy of OrderCancelState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDetailResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $OrderDetailResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
