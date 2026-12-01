// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_size_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSizeRequest {

 String get name; Decimal get additionalPrice; List<ProductIngredientRequest> get ingredients;
/// Create a copy of ProductSizeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSizeRequestCopyWith<ProductSizeRequest> get copyWith => _$ProductSizeRequestCopyWithImpl<ProductSizeRequest>(this as ProductSizeRequest, _$identity);

  /// Serializes this ProductSizeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSizeRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.additionalPrice, additionalPrice) || other.additionalPrice == additionalPrice)&&const DeepCollectionEquality().equals(other.ingredients, ingredients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,additionalPrice,const DeepCollectionEquality().hash(ingredients));

@override
String toString() {
  return 'ProductSizeRequest(name: $name, additionalPrice: $additionalPrice, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class $ProductSizeRequestCopyWith<$Res>  {
  factory $ProductSizeRequestCopyWith(ProductSizeRequest value, $Res Function(ProductSizeRequest) _then) = _$ProductSizeRequestCopyWithImpl;
@useResult
$Res call({
 String name, Decimal additionalPrice, List<ProductIngredientRequest> ingredients
});




}
/// @nodoc
class _$ProductSizeRequestCopyWithImpl<$Res>
    implements $ProductSizeRequestCopyWith<$Res> {
  _$ProductSizeRequestCopyWithImpl(this._self, this._then);

  final ProductSizeRequest _self;
  final $Res Function(ProductSizeRequest) _then;

/// Create a copy of ProductSizeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? additionalPrice = null,Object? ingredients = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,additionalPrice: null == additionalPrice ? _self.additionalPrice : additionalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<ProductIngredientRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSizeRequest].
extension ProductSizeRequestPatterns on ProductSizeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSizeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSizeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSizeRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProductSizeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSizeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSizeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Decimal additionalPrice,  List<ProductIngredientRequest> ingredients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSizeRequest() when $default != null:
return $default(_that.name,_that.additionalPrice,_that.ingredients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Decimal additionalPrice,  List<ProductIngredientRequest> ingredients)  $default,) {final _that = this;
switch (_that) {
case _ProductSizeRequest():
return $default(_that.name,_that.additionalPrice,_that.ingredients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Decimal additionalPrice,  List<ProductIngredientRequest> ingredients)?  $default,) {final _that = this;
switch (_that) {
case _ProductSizeRequest() when $default != null:
return $default(_that.name,_that.additionalPrice,_that.ingredients);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSizeRequest implements ProductSizeRequest {
  const _ProductSizeRequest({required this.name, required this.additionalPrice, required final  List<ProductIngredientRequest> ingredients}): _ingredients = ingredients;
  factory _ProductSizeRequest.fromJson(Map<String, dynamic> json) => _$ProductSizeRequestFromJson(json);

@override final  String name;
@override final  Decimal additionalPrice;
 final  List<ProductIngredientRequest> _ingredients;
@override List<ProductIngredientRequest> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}


/// Create a copy of ProductSizeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSizeRequestCopyWith<_ProductSizeRequest> get copyWith => __$ProductSizeRequestCopyWithImpl<_ProductSizeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSizeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSizeRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.additionalPrice, additionalPrice) || other.additionalPrice == additionalPrice)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,additionalPrice,const DeepCollectionEquality().hash(_ingredients));

@override
String toString() {
  return 'ProductSizeRequest(name: $name, additionalPrice: $additionalPrice, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class _$ProductSizeRequestCopyWith<$Res> implements $ProductSizeRequestCopyWith<$Res> {
  factory _$ProductSizeRequestCopyWith(_ProductSizeRequest value, $Res Function(_ProductSizeRequest) _then) = __$ProductSizeRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, Decimal additionalPrice, List<ProductIngredientRequest> ingredients
});




}
/// @nodoc
class __$ProductSizeRequestCopyWithImpl<$Res>
    implements _$ProductSizeRequestCopyWith<$Res> {
  __$ProductSizeRequestCopyWithImpl(this._self, this._then);

  final _ProductSizeRequest _self;
  final $Res Function(_ProductSizeRequest) _then;

/// Create a copy of ProductSizeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? additionalPrice = null,Object? ingredients = null,}) {
  return _then(_ProductSizeRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,additionalPrice: null == additionalPrice ? _self.additionalPrice : additionalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<ProductIngredientRequest>,
  ));
}


}

// dart format on
