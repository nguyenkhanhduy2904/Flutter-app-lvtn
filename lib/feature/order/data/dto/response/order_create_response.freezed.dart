// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_create_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderCreateResponse {

 String get orderId; String get message;@UtcDateTimeConverter() DateTime? get createdAt;@DecimalConverter() Decimal get totalPrice;@DecimalConverter() Decimal get discountedAmount;@DecimalConverter() Decimal get deliveryFee;@DecimalConverter() Decimal get deliveryDiscount; String? get vnpayUrl;
/// Create a copy of OrderCreateResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCreateResponseCopyWith<OrderCreateResponse> get copyWith => _$OrderCreateResponseCopyWithImpl<OrderCreateResponse>(this as OrderCreateResponse, _$identity);

  /// Serializes this OrderCreateResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCreateResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.message, message) || other.message == message)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.discountedAmount, discountedAmount) || other.discountedAmount == discountedAmount)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.deliveryDiscount, deliveryDiscount) || other.deliveryDiscount == deliveryDiscount)&&(identical(other.vnpayUrl, vnpayUrl) || other.vnpayUrl == vnpayUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,message,createdAt,totalPrice,discountedAmount,deliveryFee,deliveryDiscount,vnpayUrl);

@override
String toString() {
  return 'OrderCreateResponse(orderId: $orderId, message: $message, createdAt: $createdAt, totalPrice: $totalPrice, discountedAmount: $discountedAmount, deliveryFee: $deliveryFee, deliveryDiscount: $deliveryDiscount, vnpayUrl: $vnpayUrl)';
}


}

/// @nodoc
abstract mixin class $OrderCreateResponseCopyWith<$Res>  {
  factory $OrderCreateResponseCopyWith(OrderCreateResponse value, $Res Function(OrderCreateResponse) _then) = _$OrderCreateResponseCopyWithImpl;
@useResult
$Res call({
 String orderId, String message,@UtcDateTimeConverter() DateTime? createdAt,@DecimalConverter() Decimal totalPrice,@DecimalConverter() Decimal discountedAmount,@DecimalConverter() Decimal deliveryFee,@DecimalConverter() Decimal deliveryDiscount, String? vnpayUrl
});




}
/// @nodoc
class _$OrderCreateResponseCopyWithImpl<$Res>
    implements $OrderCreateResponseCopyWith<$Res> {
  _$OrderCreateResponseCopyWithImpl(this._self, this._then);

  final OrderCreateResponse _self;
  final $Res Function(OrderCreateResponse) _then;

/// Create a copy of OrderCreateResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? message = null,Object? createdAt = freezed,Object? totalPrice = null,Object? discountedAmount = null,Object? deliveryFee = null,Object? deliveryDiscount = null,Object? vnpayUrl = freezed,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,discountedAmount: null == discountedAmount ? _self.discountedAmount : discountedAmount // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryDiscount: null == deliveryDiscount ? _self.deliveryDiscount : deliveryDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,vnpayUrl: freezed == vnpayUrl ? _self.vnpayUrl : vnpayUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderCreateResponse].
extension OrderCreateResponsePatterns on OrderCreateResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCreateResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCreateResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCreateResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderCreateResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCreateResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCreateResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  String message, @UtcDateTimeConverter()  DateTime? createdAt, @DecimalConverter()  Decimal totalPrice, @DecimalConverter()  Decimal discountedAmount, @DecimalConverter()  Decimal deliveryFee, @DecimalConverter()  Decimal deliveryDiscount,  String? vnpayUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCreateResponse() when $default != null:
return $default(_that.orderId,_that.message,_that.createdAt,_that.totalPrice,_that.discountedAmount,_that.deliveryFee,_that.deliveryDiscount,_that.vnpayUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  String message, @UtcDateTimeConverter()  DateTime? createdAt, @DecimalConverter()  Decimal totalPrice, @DecimalConverter()  Decimal discountedAmount, @DecimalConverter()  Decimal deliveryFee, @DecimalConverter()  Decimal deliveryDiscount,  String? vnpayUrl)  $default,) {final _that = this;
switch (_that) {
case _OrderCreateResponse():
return $default(_that.orderId,_that.message,_that.createdAt,_that.totalPrice,_that.discountedAmount,_that.deliveryFee,_that.deliveryDiscount,_that.vnpayUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  String message, @UtcDateTimeConverter()  DateTime? createdAt, @DecimalConverter()  Decimal totalPrice, @DecimalConverter()  Decimal discountedAmount, @DecimalConverter()  Decimal deliveryFee, @DecimalConverter()  Decimal deliveryDiscount,  String? vnpayUrl)?  $default,) {final _that = this;
switch (_that) {
case _OrderCreateResponse() when $default != null:
return $default(_that.orderId,_that.message,_that.createdAt,_that.totalPrice,_that.discountedAmount,_that.deliveryFee,_that.deliveryDiscount,_that.vnpayUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderCreateResponse implements OrderCreateResponse {
  const _OrderCreateResponse({required this.orderId, required this.message, @UtcDateTimeConverter() this.createdAt, @DecimalConverter() required this.totalPrice, @DecimalConverter() required this.discountedAmount, @DecimalConverter() required this.deliveryFee, @DecimalConverter() required this.deliveryDiscount, this.vnpayUrl});
  factory _OrderCreateResponse.fromJson(Map<String, dynamic> json) => _$OrderCreateResponseFromJson(json);

@override final  String orderId;
@override final  String message;
@override@UtcDateTimeConverter() final  DateTime? createdAt;
@override@DecimalConverter() final  Decimal totalPrice;
@override@DecimalConverter() final  Decimal discountedAmount;
@override@DecimalConverter() final  Decimal deliveryFee;
@override@DecimalConverter() final  Decimal deliveryDiscount;
@override final  String? vnpayUrl;

/// Create a copy of OrderCreateResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCreateResponseCopyWith<_OrderCreateResponse> get copyWith => __$OrderCreateResponseCopyWithImpl<_OrderCreateResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderCreateResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCreateResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.message, message) || other.message == message)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&(identical(other.discountedAmount, discountedAmount) || other.discountedAmount == discountedAmount)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.deliveryDiscount, deliveryDiscount) || other.deliveryDiscount == deliveryDiscount)&&(identical(other.vnpayUrl, vnpayUrl) || other.vnpayUrl == vnpayUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,orderId,message,createdAt,totalPrice,discountedAmount,deliveryFee,deliveryDiscount,vnpayUrl);

@override
String toString() {
  return 'OrderCreateResponse(orderId: $orderId, message: $message, createdAt: $createdAt, totalPrice: $totalPrice, discountedAmount: $discountedAmount, deliveryFee: $deliveryFee, deliveryDiscount: $deliveryDiscount, vnpayUrl: $vnpayUrl)';
}


}

/// @nodoc
abstract mixin class _$OrderCreateResponseCopyWith<$Res> implements $OrderCreateResponseCopyWith<$Res> {
  factory _$OrderCreateResponseCopyWith(_OrderCreateResponse value, $Res Function(_OrderCreateResponse) _then) = __$OrderCreateResponseCopyWithImpl;
@override @useResult
$Res call({
 String orderId, String message,@UtcDateTimeConverter() DateTime? createdAt,@DecimalConverter() Decimal totalPrice,@DecimalConverter() Decimal discountedAmount,@DecimalConverter() Decimal deliveryFee,@DecimalConverter() Decimal deliveryDiscount, String? vnpayUrl
});




}
/// @nodoc
class __$OrderCreateResponseCopyWithImpl<$Res>
    implements _$OrderCreateResponseCopyWith<$Res> {
  __$OrderCreateResponseCopyWithImpl(this._self, this._then);

  final _OrderCreateResponse _self;
  final $Res Function(_OrderCreateResponse) _then;

/// Create a copy of OrderCreateResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? message = null,Object? createdAt = freezed,Object? totalPrice = null,Object? discountedAmount = null,Object? deliveryFee = null,Object? deliveryDiscount = null,Object? vnpayUrl = freezed,}) {
  return _then(_OrderCreateResponse(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,discountedAmount: null == discountedAmount ? _self.discountedAmount : discountedAmount // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryDiscount: null == deliveryDiscount ? _self.deliveryDiscount : deliveryDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,vnpayUrl: freezed == vnpayUrl ? _self.vnpayUrl : vnpayUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
