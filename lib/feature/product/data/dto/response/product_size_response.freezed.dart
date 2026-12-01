// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_size_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSizeResponse {

 String get id; String get name;@DecimalConverter() Decimal get additionPrice; List<ProductIngredientResponse> get ingredients;
/// Create a copy of ProductSizeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSizeResponseCopyWith<ProductSizeResponse> get copyWith => _$ProductSizeResponseCopyWithImpl<ProductSizeResponse>(this as ProductSizeResponse, _$identity);

  /// Serializes this ProductSizeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSizeResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.additionPrice, additionPrice) || other.additionPrice == additionPrice)&&const DeepCollectionEquality().equals(other.ingredients, ingredients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,additionPrice,const DeepCollectionEquality().hash(ingredients));

@override
String toString() {
  return 'ProductSizeResponse(id: $id, name: $name, additionPrice: $additionPrice, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class $ProductSizeResponseCopyWith<$Res>  {
  factory $ProductSizeResponseCopyWith(ProductSizeResponse value, $Res Function(ProductSizeResponse) _then) = _$ProductSizeResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal additionPrice, List<ProductIngredientResponse> ingredients
});




}
/// @nodoc
class _$ProductSizeResponseCopyWithImpl<$Res>
    implements $ProductSizeResponseCopyWith<$Res> {
  _$ProductSizeResponseCopyWithImpl(this._self, this._then);

  final ProductSizeResponse _self;
  final $Res Function(ProductSizeResponse) _then;

/// Create a copy of ProductSizeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? additionPrice = null,Object? ingredients = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,additionPrice: null == additionPrice ? _self.additionPrice : additionPrice // ignore: cast_nullable_to_non_nullable
as Decimal,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<ProductIngredientResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSizeResponse].
extension ProductSizeResponsePatterns on ProductSizeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSizeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSizeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSizeResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductSizeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSizeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSizeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal additionPrice,  List<ProductIngredientResponse> ingredients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSizeResponse() when $default != null:
return $default(_that.id,_that.name,_that.additionPrice,_that.ingredients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal additionPrice,  List<ProductIngredientResponse> ingredients)  $default,) {final _that = this;
switch (_that) {
case _ProductSizeResponse():
return $default(_that.id,_that.name,_that.additionPrice,_that.ingredients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @DecimalConverter()  Decimal additionPrice,  List<ProductIngredientResponse> ingredients)?  $default,) {final _that = this;
switch (_that) {
case _ProductSizeResponse() when $default != null:
return $default(_that.id,_that.name,_that.additionPrice,_that.ingredients);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSizeResponse implements ProductSizeResponse {
  const _ProductSizeResponse({required this.id, required this.name, @DecimalConverter() required this.additionPrice, required final  List<ProductIngredientResponse> ingredients}): _ingredients = ingredients;
  factory _ProductSizeResponse.fromJson(Map<String, dynamic> json) => _$ProductSizeResponseFromJson(json);

@override final  String id;
@override final  String name;
@override@DecimalConverter() final  Decimal additionPrice;
 final  List<ProductIngredientResponse> _ingredients;
@override List<ProductIngredientResponse> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}


/// Create a copy of ProductSizeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSizeResponseCopyWith<_ProductSizeResponse> get copyWith => __$ProductSizeResponseCopyWithImpl<_ProductSizeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSizeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSizeResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.additionPrice, additionPrice) || other.additionPrice == additionPrice)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,additionPrice,const DeepCollectionEquality().hash(_ingredients));

@override
String toString() {
  return 'ProductSizeResponse(id: $id, name: $name, additionPrice: $additionPrice, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class _$ProductSizeResponseCopyWith<$Res> implements $ProductSizeResponseCopyWith<$Res> {
  factory _$ProductSizeResponseCopyWith(_ProductSizeResponse value, $Res Function(_ProductSizeResponse) _then) = __$ProductSizeResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal additionPrice, List<ProductIngredientResponse> ingredients
});




}
/// @nodoc
class __$ProductSizeResponseCopyWithImpl<$Res>
    implements _$ProductSizeResponseCopyWith<$Res> {
  __$ProductSizeResponseCopyWithImpl(this._self, this._then);

  final _ProductSizeResponse _self;
  final $Res Function(_ProductSizeResponse) _then;

/// Create a copy of ProductSizeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? additionPrice = null,Object? ingredients = null,}) {
  return _then(_ProductSizeResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,additionPrice: null == additionPrice ? _self.additionPrice : additionPrice // ignore: cast_nullable_to_non_nullable
as Decimal,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<ProductIngredientResponse>,
  ));
}


}

// dart format on
