// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_item_review_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderItemReviewRequest {

 int get rating; String? get comment; String get orderItemId;
/// Create a copy of OrderItemReviewRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemReviewRequestCopyWith<OrderItemReviewRequest> get copyWith => _$OrderItemReviewRequestCopyWithImpl<OrderItemReviewRequest>(this as OrderItemReviewRequest, _$identity);

  /// Serializes this OrderItemReviewRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemReviewRequest&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rating,comment,orderItemId);

@override
String toString() {
  return 'OrderItemReviewRequest(rating: $rating, comment: $comment, orderItemId: $orderItemId)';
}


}

/// @nodoc
abstract mixin class $OrderItemReviewRequestCopyWith<$Res>  {
  factory $OrderItemReviewRequestCopyWith(OrderItemReviewRequest value, $Res Function(OrderItemReviewRequest) _then) = _$OrderItemReviewRequestCopyWithImpl;
@useResult
$Res call({
 int rating, String? comment, String orderItemId
});




}
/// @nodoc
class _$OrderItemReviewRequestCopyWithImpl<$Res>
    implements $OrderItemReviewRequestCopyWith<$Res> {
  _$OrderItemReviewRequestCopyWithImpl(this._self, this._then);

  final OrderItemReviewRequest _self;
  final $Res Function(OrderItemReviewRequest) _then;

/// Create a copy of OrderItemReviewRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rating = null,Object? comment = freezed,Object? orderItemId = null,}) {
  return _then(_self.copyWith(
rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,orderItemId: null == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItemReviewRequest].
extension OrderItemReviewRequestPatterns on OrderItemReviewRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemReviewRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemReviewRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemReviewRequest value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemReviewRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemReviewRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemReviewRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int rating,  String? comment,  String orderItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemReviewRequest() when $default != null:
return $default(_that.rating,_that.comment,_that.orderItemId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int rating,  String? comment,  String orderItemId)  $default,) {final _that = this;
switch (_that) {
case _OrderItemReviewRequest():
return $default(_that.rating,_that.comment,_that.orderItemId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int rating,  String? comment,  String orderItemId)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemReviewRequest() when $default != null:
return $default(_that.rating,_that.comment,_that.orderItemId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemReviewRequest implements OrderItemReviewRequest {
  const _OrderItemReviewRequest({required this.rating, this.comment, required this.orderItemId});
  factory _OrderItemReviewRequest.fromJson(Map<String, dynamic> json) => _$OrderItemReviewRequestFromJson(json);

@override final  int rating;
@override final  String? comment;
@override final  String orderItemId;

/// Create a copy of OrderItemReviewRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemReviewRequestCopyWith<_OrderItemReviewRequest> get copyWith => __$OrderItemReviewRequestCopyWithImpl<_OrderItemReviewRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemReviewRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemReviewRequest&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rating,comment,orderItemId);

@override
String toString() {
  return 'OrderItemReviewRequest(rating: $rating, comment: $comment, orderItemId: $orderItemId)';
}


}

/// @nodoc
abstract mixin class _$OrderItemReviewRequestCopyWith<$Res> implements $OrderItemReviewRequestCopyWith<$Res> {
  factory _$OrderItemReviewRequestCopyWith(_OrderItemReviewRequest value, $Res Function(_OrderItemReviewRequest) _then) = __$OrderItemReviewRequestCopyWithImpl;
@override @useResult
$Res call({
 int rating, String? comment, String orderItemId
});




}
/// @nodoc
class __$OrderItemReviewRequestCopyWithImpl<$Res>
    implements _$OrderItemReviewRequestCopyWith<$Res> {
  __$OrderItemReviewRequestCopyWithImpl(this._self, this._then);

  final _OrderItemReviewRequest _self;
  final $Res Function(_OrderItemReviewRequest) _then;

/// Create a copy of OrderItemReviewRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rating = null,Object? comment = freezed,Object? orderItemId = null,}) {
  return _then(_OrderItemReviewRequest(
rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,orderItemId: null == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
