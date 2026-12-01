// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_ingredient_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductIngredientResponse {

 String get id; IngredientDto get ingredient; double get quantity;
/// Create a copy of ProductIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductIngredientResponseCopyWith<ProductIngredientResponse> get copyWith => _$ProductIngredientResponseCopyWithImpl<ProductIngredientResponse>(this as ProductIngredientResponse, _$identity);

  /// Serializes this ProductIngredientResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductIngredientResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ingredient,quantity);

@override
String toString() {
  return 'ProductIngredientResponse(id: $id, ingredient: $ingredient, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $ProductIngredientResponseCopyWith<$Res>  {
  factory $ProductIngredientResponseCopyWith(ProductIngredientResponse value, $Res Function(ProductIngredientResponse) _then) = _$ProductIngredientResponseCopyWithImpl;
@useResult
$Res call({
 String id, IngredientDto ingredient, double quantity
});


$IngredientDtoCopyWith<$Res> get ingredient;

}
/// @nodoc
class _$ProductIngredientResponseCopyWithImpl<$Res>
    implements $ProductIngredientResponseCopyWith<$Res> {
  _$ProductIngredientResponseCopyWithImpl(this._self, this._then);

  final ProductIngredientResponse _self;
  final $Res Function(ProductIngredientResponse) _then;

/// Create a copy of ProductIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ingredient = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as IngredientDto,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of ProductIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res> get ingredient {
  
  return $IngredientDtoCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductIngredientResponse].
extension ProductIngredientResponsePatterns on ProductIngredientResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductIngredientResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductIngredientResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductIngredientResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductIngredientResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductIngredientResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductIngredientResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  IngredientDto ingredient,  double quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductIngredientResponse() when $default != null:
return $default(_that.id,_that.ingredient,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  IngredientDto ingredient,  double quantity)  $default,) {final _that = this;
switch (_that) {
case _ProductIngredientResponse():
return $default(_that.id,_that.ingredient,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  IngredientDto ingredient,  double quantity)?  $default,) {final _that = this;
switch (_that) {
case _ProductIngredientResponse() when $default != null:
return $default(_that.id,_that.ingredient,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductIngredientResponse implements ProductIngredientResponse {
  const _ProductIngredientResponse({required this.id, required this.ingredient, required this.quantity});
  factory _ProductIngredientResponse.fromJson(Map<String, dynamic> json) => _$ProductIngredientResponseFromJson(json);

@override final  String id;
@override final  IngredientDto ingredient;
@override final  double quantity;

/// Create a copy of ProductIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductIngredientResponseCopyWith<_ProductIngredientResponse> get copyWith => __$ProductIngredientResponseCopyWithImpl<_ProductIngredientResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductIngredientResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductIngredientResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ingredient,quantity);

@override
String toString() {
  return 'ProductIngredientResponse(id: $id, ingredient: $ingredient, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ProductIngredientResponseCopyWith<$Res> implements $ProductIngredientResponseCopyWith<$Res> {
  factory _$ProductIngredientResponseCopyWith(_ProductIngredientResponse value, $Res Function(_ProductIngredientResponse) _then) = __$ProductIngredientResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, IngredientDto ingredient, double quantity
});


@override $IngredientDtoCopyWith<$Res> get ingredient;

}
/// @nodoc
class __$ProductIngredientResponseCopyWithImpl<$Res>
    implements _$ProductIngredientResponseCopyWith<$Res> {
  __$ProductIngredientResponseCopyWithImpl(this._self, this._then);

  final _ProductIngredientResponse _self;
  final $Res Function(_ProductIngredientResponse) _then;

/// Create a copy of ProductIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ingredient = null,Object? quantity = null,}) {
  return _then(_ProductIngredientResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as IngredientDto,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of ProductIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res> get ingredient {
  
  return $IngredientDtoCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}

// dart format on
