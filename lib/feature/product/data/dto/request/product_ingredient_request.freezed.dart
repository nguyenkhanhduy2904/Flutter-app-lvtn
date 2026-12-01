// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_ingredient_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductIngredientRequest {

 Decimal get quantity; String get ingredientId;
/// Create a copy of ProductIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductIngredientRequestCopyWith<ProductIngredientRequest> get copyWith => _$ProductIngredientRequestCopyWithImpl<ProductIngredientRequest>(this as ProductIngredientRequest, _$identity);

  /// Serializes this ProductIngredientRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductIngredientRequest&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quantity,ingredientId);

@override
String toString() {
  return 'ProductIngredientRequest(quantity: $quantity, ingredientId: $ingredientId)';
}


}

/// @nodoc
abstract mixin class $ProductIngredientRequestCopyWith<$Res>  {
  factory $ProductIngredientRequestCopyWith(ProductIngredientRequest value, $Res Function(ProductIngredientRequest) _then) = _$ProductIngredientRequestCopyWithImpl;
@useResult
$Res call({
 Decimal quantity, String ingredientId
});




}
/// @nodoc
class _$ProductIngredientRequestCopyWithImpl<$Res>
    implements $ProductIngredientRequestCopyWith<$Res> {
  _$ProductIngredientRequestCopyWithImpl(this._self, this._then);

  final ProductIngredientRequest _self;
  final $Res Function(ProductIngredientRequest) _then;

/// Create a copy of ProductIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? ingredientId = null,}) {
  return _then(_self.copyWith(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductIngredientRequest].
extension ProductIngredientRequestPatterns on ProductIngredientRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductIngredientRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductIngredientRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProductIngredientRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductIngredientRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProductIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Decimal quantity,  String ingredientId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductIngredientRequest() when $default != null:
return $default(_that.quantity,_that.ingredientId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Decimal quantity,  String ingredientId)  $default,) {final _that = this;
switch (_that) {
case _ProductIngredientRequest():
return $default(_that.quantity,_that.ingredientId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Decimal quantity,  String ingredientId)?  $default,) {final _that = this;
switch (_that) {
case _ProductIngredientRequest() when $default != null:
return $default(_that.quantity,_that.ingredientId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductIngredientRequest implements ProductIngredientRequest {
  const _ProductIngredientRequest({required this.quantity, required this.ingredientId});
  factory _ProductIngredientRequest.fromJson(Map<String, dynamic> json) => _$ProductIngredientRequestFromJson(json);

@override final  Decimal quantity;
@override final  String ingredientId;

/// Create a copy of ProductIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductIngredientRequestCopyWith<_ProductIngredientRequest> get copyWith => __$ProductIngredientRequestCopyWithImpl<_ProductIngredientRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductIngredientRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductIngredientRequest&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quantity,ingredientId);

@override
String toString() {
  return 'ProductIngredientRequest(quantity: $quantity, ingredientId: $ingredientId)';
}


}

/// @nodoc
abstract mixin class _$ProductIngredientRequestCopyWith<$Res> implements $ProductIngredientRequestCopyWith<$Res> {
  factory _$ProductIngredientRequestCopyWith(_ProductIngredientRequest value, $Res Function(_ProductIngredientRequest) _then) = __$ProductIngredientRequestCopyWithImpl;
@override @useResult
$Res call({
 Decimal quantity, String ingredientId
});




}
/// @nodoc
class __$ProductIngredientRequestCopyWithImpl<$Res>
    implements _$ProductIngredientRequestCopyWith<$Res> {
  __$ProductIngredientRequestCopyWithImpl(this._self, this._then);

  final _ProductIngredientRequest _self;
  final $Res Function(_ProductIngredientRequest) _then;

/// Create a copy of ProductIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? ingredientId = null,}) {
  return _then(_ProductIngredientRequest(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
