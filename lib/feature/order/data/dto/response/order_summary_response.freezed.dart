// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderSummaryResponse {

 String get orderId; OrderStatus get status;@DecimalConverter() Decimal get finalPrice; PaymentMethod get paymentMethod; PaymentStatus get paymentStatus;@UtcDateTimeConverter() DateTime get createdAt;
/// Create a copy of OrderSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderSummaryResponseCopyWith<OrderSummaryResponse> get copyWith => _$OrderSummaryResponseCopyWithImpl<OrderSummaryResponse>(this as OrderSummaryResponse, _$identity);

  /// Serializes this OrderSummaryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderSummaryResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.status, status) || other.status == status)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,status,finalPrice,paymentMethod,paymentStatus,createdAt);

@override
String toString() {
  return 'OrderSummaryResponse(orderId: $orderId, status: $status, finalPrice: $finalPrice, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OrderSummaryResponseCopyWith<$Res>  {
  factory $OrderSummaryResponseCopyWith(OrderSummaryResponse value, $Res Function(OrderSummaryResponse) _then) = _$OrderSummaryResponseCopyWithImpl;
@useResult
$Res call({
 String orderId, OrderStatus status,@DecimalConverter() Decimal finalPrice, PaymentMethod paymentMethod, PaymentStatus paymentStatus,@UtcDateTimeConverter() DateTime createdAt
});




}
/// @nodoc
class _$OrderSummaryResponseCopyWithImpl<$Res>
    implements $OrderSummaryResponseCopyWith<$Res> {
  _$OrderSummaryResponseCopyWithImpl(this._self, this._then);

  final OrderSummaryResponse _self;
  final $Res Function(OrderSummaryResponse) _then;

/// Create a copy of OrderSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? status = null,Object? finalPrice = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderSummaryResponse].
extension OrderSummaryResponsePatterns on OrderSummaryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderSummaryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderSummaryResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderSummaryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderSummaryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  OrderStatus status, @DecimalConverter()  Decimal finalPrice,  PaymentMethod paymentMethod,  PaymentStatus paymentStatus, @UtcDateTimeConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderSummaryResponse() when $default != null:
return $default(_that.orderId,_that.status,_that.finalPrice,_that.paymentMethod,_that.paymentStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  OrderStatus status, @DecimalConverter()  Decimal finalPrice,  PaymentMethod paymentMethod,  PaymentStatus paymentStatus, @UtcDateTimeConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _OrderSummaryResponse():
return $default(_that.orderId,_that.status,_that.finalPrice,_that.paymentMethod,_that.paymentStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  OrderStatus status, @DecimalConverter()  Decimal finalPrice,  PaymentMethod paymentMethod,  PaymentStatus paymentStatus, @UtcDateTimeConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderSummaryResponse() when $default != null:
return $default(_that.orderId,_that.status,_that.finalPrice,_that.paymentMethod,_that.paymentStatus,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderSummaryResponse implements OrderSummaryResponse {
  const _OrderSummaryResponse({required this.orderId, required this.status, @DecimalConverter() required this.finalPrice, required this.paymentMethod, required this.paymentStatus, @UtcDateTimeConverter() required this.createdAt});
  factory _OrderSummaryResponse.fromJson(Map<String, dynamic> json) => _$OrderSummaryResponseFromJson(json);

@override final  String orderId;
@override final  OrderStatus status;
@override@DecimalConverter() final  Decimal finalPrice;
@override final  PaymentMethod paymentMethod;
@override final  PaymentStatus paymentStatus;
@override@UtcDateTimeConverter() final  DateTime createdAt;

/// Create a copy of OrderSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderSummaryResponseCopyWith<_OrderSummaryResponse> get copyWith => __$OrderSummaryResponseCopyWithImpl<_OrderSummaryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderSummaryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderSummaryResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.status, status) || other.status == status)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,status,finalPrice,paymentMethod,paymentStatus,createdAt);

@override
String toString() {
  return 'OrderSummaryResponse(orderId: $orderId, status: $status, finalPrice: $finalPrice, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OrderSummaryResponseCopyWith<$Res> implements $OrderSummaryResponseCopyWith<$Res> {
  factory _$OrderSummaryResponseCopyWith(_OrderSummaryResponse value, $Res Function(_OrderSummaryResponse) _then) = __$OrderSummaryResponseCopyWithImpl;
@override @useResult
$Res call({
 String orderId, OrderStatus status,@DecimalConverter() Decimal finalPrice, PaymentMethod paymentMethod, PaymentStatus paymentStatus,@UtcDateTimeConverter() DateTime createdAt
});




}
/// @nodoc
class __$OrderSummaryResponseCopyWithImpl<$Res>
    implements _$OrderSummaryResponseCopyWith<$Res> {
  __$OrderSummaryResponseCopyWithImpl(this._self, this._then);

  final _OrderSummaryResponse _self;
  final $Res Function(_OrderSummaryResponse) _then;

/// Create a copy of OrderSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? status = null,Object? finalPrice = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? createdAt = null,}) {
  return _then(_OrderSummaryResponse(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
