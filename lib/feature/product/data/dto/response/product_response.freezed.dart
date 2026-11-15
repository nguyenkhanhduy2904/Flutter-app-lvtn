// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductResponse {

 String get id; String get name;@DecimalConverter() Decimal get unitPrice; String get description; String get status; Set<String> get tagIds; Map<int, String?>? get images; Map<String, double> get ingredientMap;
/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductResponseCopyWith<ProductResponse> get copyWith => _$ProductResponseCopyWithImpl<ProductResponse>(this as ProductResponse, _$identity);

  /// Serializes this ProductResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.tagIds, tagIds)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.ingredientMap, ingredientMap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitPrice,description,status,const DeepCollectionEquality().hash(tagIds),const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(ingredientMap));

@override
String toString() {
  return 'ProductResponse(id: $id, name: $name, unitPrice: $unitPrice, description: $description, status: $status, tagIds: $tagIds, images: $images, ingredientMap: $ingredientMap)';
}


}

/// @nodoc
abstract mixin class $ProductResponseCopyWith<$Res>  {
  factory $ProductResponseCopyWith(ProductResponse value, $Res Function(ProductResponse) _then) = _$ProductResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal unitPrice, String description, String status, Set<String> tagIds, Map<int, String?>? images, Map<String, double> ingredientMap
});




}
/// @nodoc
class _$ProductResponseCopyWithImpl<$Res>
    implements $ProductResponseCopyWith<$Res> {
  _$ProductResponseCopyWithImpl(this._self, this._then);

  final ProductResponse _self;
  final $Res Function(ProductResponse) _then;

/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitPrice = null,Object? description = null,Object? status = null,Object? tagIds = null,Object? images = freezed,Object? ingredientMap = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as Map<int, String?>?,ingredientMap: null == ingredientMap ? _self.ingredientMap : ingredientMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductResponse].
extension ProductResponsePatterns on ProductResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  String description,  String status,  Set<String> tagIds,  Map<int, String?>? images,  Map<String, double> ingredientMap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.description,_that.status,_that.tagIds,_that.images,_that.ingredientMap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  String description,  String status,  Set<String> tagIds,  Map<int, String?>? images,  Map<String, double> ingredientMap)  $default,) {final _that = this;
switch (_that) {
case _ProductResponse():
return $default(_that.id,_that.name,_that.unitPrice,_that.description,_that.status,_that.tagIds,_that.images,_that.ingredientMap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  String description,  String status,  Set<String> tagIds,  Map<int, String?>? images,  Map<String, double> ingredientMap)?  $default,) {final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.description,_that.status,_that.tagIds,_that.images,_that.ingredientMap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductResponse implements ProductResponse {
  const _ProductResponse({required this.id, required this.name, @DecimalConverter() required this.unitPrice, required this.description, required this.status, required final  Set<String> tagIds, final  Map<int, String?>? images, required final  Map<String, double> ingredientMap}): _tagIds = tagIds,_images = images,_ingredientMap = ingredientMap;
  factory _ProductResponse.fromJson(Map<String, dynamic> json) => _$ProductResponseFromJson(json);

@override final  String id;
@override final  String name;
@override@DecimalConverter() final  Decimal unitPrice;
@override final  String description;
@override final  String status;
 final  Set<String> _tagIds;
@override Set<String> get tagIds {
  if (_tagIds is EqualUnmodifiableSetView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_tagIds);
}

 final  Map<int, String?>? _images;
@override Map<int, String?>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableMapView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, double> _ingredientMap;
@override Map<String, double> get ingredientMap {
  if (_ingredientMap is EqualUnmodifiableMapView) return _ingredientMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ingredientMap);
}


/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductResponseCopyWith<_ProductResponse> get copyWith => __$ProductResponseCopyWithImpl<_ProductResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._tagIds, _tagIds)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._ingredientMap, _ingredientMap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitPrice,description,status,const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_ingredientMap));

@override
String toString() {
  return 'ProductResponse(id: $id, name: $name, unitPrice: $unitPrice, description: $description, status: $status, tagIds: $tagIds, images: $images, ingredientMap: $ingredientMap)';
}


}

/// @nodoc
abstract mixin class _$ProductResponseCopyWith<$Res> implements $ProductResponseCopyWith<$Res> {
  factory _$ProductResponseCopyWith(_ProductResponse value, $Res Function(_ProductResponse) _then) = __$ProductResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal unitPrice, String description, String status, Set<String> tagIds, Map<int, String?>? images, Map<String, double> ingredientMap
});




}
/// @nodoc
class __$ProductResponseCopyWithImpl<$Res>
    implements _$ProductResponseCopyWith<$Res> {
  __$ProductResponseCopyWithImpl(this._self, this._then);

  final _ProductResponse _self;
  final $Res Function(_ProductResponse) _then;

/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitPrice = null,Object? description = null,Object? status = null,Object? tagIds = null,Object? images = freezed,Object? ingredientMap = null,}) {
  return _then(_ProductResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as Map<int, String?>?,ingredientMap: null == ingredientMap ? _self._ingredientMap : ingredientMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}

// dart format on
