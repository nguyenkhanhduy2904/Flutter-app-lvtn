// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderCreateRequest {

 OrderPreviewRequest get previewRequest; PaymentMethod get paymentMethod; String? get transactionRef;
/// Create a copy of OrderCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCreateRequestCopyWith<OrderCreateRequest> get copyWith => _$OrderCreateRequestCopyWithImpl<OrderCreateRequest>(this as OrderCreateRequest, _$identity);

  /// Serializes this OrderCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderCreateRequest&&(identical(other.previewRequest, previewRequest) || other.previewRequest == previewRequest)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionRef, transactionRef) || other.transactionRef == transactionRef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,previewRequest,paymentMethod,transactionRef);

@override
String toString() {
  return 'OrderCreateRequest(previewRequest: $previewRequest, paymentMethod: $paymentMethod, transactionRef: $transactionRef)';
}


}

/// @nodoc
abstract mixin class $OrderCreateRequestCopyWith<$Res>  {
  factory $OrderCreateRequestCopyWith(OrderCreateRequest value, $Res Function(OrderCreateRequest) _then) = _$OrderCreateRequestCopyWithImpl;
@useResult
$Res call({
 OrderPreviewRequest previewRequest, PaymentMethod paymentMethod, String? transactionRef
});


$OrderPreviewRequestCopyWith<$Res> get previewRequest;

}
/// @nodoc
class _$OrderCreateRequestCopyWithImpl<$Res>
    implements $OrderCreateRequestCopyWith<$Res> {
  _$OrderCreateRequestCopyWithImpl(this._self, this._then);

  final OrderCreateRequest _self;
  final $Res Function(OrderCreateRequest) _then;

/// Create a copy of OrderCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? previewRequest = null,Object? paymentMethod = null,Object? transactionRef = freezed,}) {
  return _then(_self.copyWith(
previewRequest: null == previewRequest ? _self.previewRequest : previewRequest // ignore: cast_nullable_to_non_nullable
as OrderPreviewRequest,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,transactionRef: freezed == transactionRef ? _self.transactionRef : transactionRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrderCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderPreviewRequestCopyWith<$Res> get previewRequest {
  
  return $OrderPreviewRequestCopyWith<$Res>(_self.previewRequest, (value) {
    return _then(_self.copyWith(previewRequest: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderCreateRequest].
extension OrderCreateRequestPatterns on OrderCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _OrderCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OrderCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderPreviewRequest previewRequest,  PaymentMethod paymentMethod,  String? transactionRef)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderCreateRequest() when $default != null:
return $default(_that.previewRequest,_that.paymentMethod,_that.transactionRef);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderPreviewRequest previewRequest,  PaymentMethod paymentMethod,  String? transactionRef)  $default,) {final _that = this;
switch (_that) {
case _OrderCreateRequest():
return $default(_that.previewRequest,_that.paymentMethod,_that.transactionRef);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderPreviewRequest previewRequest,  PaymentMethod paymentMethod,  String? transactionRef)?  $default,) {final _that = this;
switch (_that) {
case _OrderCreateRequest() when $default != null:
return $default(_that.previewRequest,_that.paymentMethod,_that.transactionRef);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderCreateRequest implements OrderCreateRequest {
  const _OrderCreateRequest({required this.previewRequest, required this.paymentMethod, this.transactionRef});
  factory _OrderCreateRequest.fromJson(Map<String, dynamic> json) => _$OrderCreateRequestFromJson(json);

@override final  OrderPreviewRequest previewRequest;
@override final  PaymentMethod paymentMethod;
@override final  String? transactionRef;

/// Create a copy of OrderCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCreateRequestCopyWith<_OrderCreateRequest> get copyWith => __$OrderCreateRequestCopyWithImpl<_OrderCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderCreateRequest&&(identical(other.previewRequest, previewRequest) || other.previewRequest == previewRequest)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionRef, transactionRef) || other.transactionRef == transactionRef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,previewRequest,paymentMethod,transactionRef);

@override
String toString() {
  return 'OrderCreateRequest(previewRequest: $previewRequest, paymentMethod: $paymentMethod, transactionRef: $transactionRef)';
}


}

/// @nodoc
abstract mixin class _$OrderCreateRequestCopyWith<$Res> implements $OrderCreateRequestCopyWith<$Res> {
  factory _$OrderCreateRequestCopyWith(_OrderCreateRequest value, $Res Function(_OrderCreateRequest) _then) = __$OrderCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 OrderPreviewRequest previewRequest, PaymentMethod paymentMethod, String? transactionRef
});


@override $OrderPreviewRequestCopyWith<$Res> get previewRequest;

}
/// @nodoc
class __$OrderCreateRequestCopyWithImpl<$Res>
    implements _$OrderCreateRequestCopyWith<$Res> {
  __$OrderCreateRequestCopyWithImpl(this._self, this._then);

  final _OrderCreateRequest _self;
  final $Res Function(_OrderCreateRequest) _then;

/// Create a copy of OrderCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? previewRequest = null,Object? paymentMethod = null,Object? transactionRef = freezed,}) {
  return _then(_OrderCreateRequest(
previewRequest: null == previewRequest ? _self.previewRequest : previewRequest // ignore: cast_nullable_to_non_nullable
as OrderPreviewRequest,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,transactionRef: freezed == transactionRef ? _self.transactionRef : transactionRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrderCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderPreviewRequestCopyWith<$Res> get previewRequest {
  
  return $OrderPreviewRequestCopyWith<$Res>(_self.previewRequest, (value) {
    return _then(_self.copyWith(previewRequest: value));
  });
}
}

// dart format on
