// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_product_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateProductResponse {

 String get id; String get name;@DecimalConverter() Decimal get unitPrice; List<ProductOptionResponse> get options; List<ProductSizeResponse> get sizes; List<TagResponse> get tags; List<ProductImageResponse> get images;
/// Create a copy of CreateProductResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProductResponseCopyWith<CreateProductResponse> get copyWith => _$CreateProductResponseCopyWithImpl<CreateProductResponse>(this as CreateProductResponse, _$identity);

  /// Serializes this CreateProductResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProductResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other.options, options)&&const DeepCollectionEquality().equals(other.sizes, sizes)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.images, images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitPrice,const DeepCollectionEquality().hash(options),const DeepCollectionEquality().hash(sizes),const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(images));

@override
String toString() {
  return 'CreateProductResponse(id: $id, name: $name, unitPrice: $unitPrice, options: $options, sizes: $sizes, tags: $tags, images: $images)';
}


}

/// @nodoc
abstract mixin class $CreateProductResponseCopyWith<$Res>  {
  factory $CreateProductResponseCopyWith(CreateProductResponse value, $Res Function(CreateProductResponse) _then) = _$CreateProductResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal unitPrice, List<ProductOptionResponse> options, List<ProductSizeResponse> sizes, List<TagResponse> tags, List<ProductImageResponse> images
});




}
/// @nodoc
class _$CreateProductResponseCopyWithImpl<$Res>
    implements $CreateProductResponseCopyWith<$Res> {
  _$CreateProductResponseCopyWithImpl(this._self, this._then);

  final CreateProductResponse _self;
  final $Res Function(CreateProductResponse) _then;

/// Create a copy of CreateProductResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitPrice = null,Object? options = null,Object? sizes = null,Object? tags = null,Object? images = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOptionResponse>,sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<ProductSizeResponse>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ProductImageResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateProductResponse].
extension CreateProductResponsePatterns on CreateProductResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateProductResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProductResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateProductResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreateProductResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateProductResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreateProductResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  List<ProductOptionResponse> options,  List<ProductSizeResponse> sizes,  List<TagResponse> tags,  List<ProductImageResponse> images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProductResponse() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.options,_that.sizes,_that.tags,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  List<ProductOptionResponse> options,  List<ProductSizeResponse> sizes,  List<TagResponse> tags,  List<ProductImageResponse> images)  $default,) {final _that = this;
switch (_that) {
case _CreateProductResponse():
return $default(_that.id,_that.name,_that.unitPrice,_that.options,_that.sizes,_that.tags,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  List<ProductOptionResponse> options,  List<ProductSizeResponse> sizes,  List<TagResponse> tags,  List<ProductImageResponse> images)?  $default,) {final _that = this;
switch (_that) {
case _CreateProductResponse() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.options,_that.sizes,_that.tags,_that.images);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateProductResponse implements CreateProductResponse {
  const _CreateProductResponse({required this.id, required this.name, @DecimalConverter() required this.unitPrice, required final  List<ProductOptionResponse> options, required final  List<ProductSizeResponse> sizes, required final  List<TagResponse> tags, required final  List<ProductImageResponse> images}): _options = options,_sizes = sizes,_tags = tags,_images = images;
  factory _CreateProductResponse.fromJson(Map<String, dynamic> json) => _$CreateProductResponseFromJson(json);

@override final  String id;
@override final  String name;
@override@DecimalConverter() final  Decimal unitPrice;
 final  List<ProductOptionResponse> _options;
@override List<ProductOptionResponse> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<ProductSizeResponse> _sizes;
@override List<ProductSizeResponse> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}

 final  List<TagResponse> _tags;
@override List<TagResponse> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<ProductImageResponse> _images;
@override List<ProductImageResponse> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}


/// Create a copy of CreateProductResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProductResponseCopyWith<_CreateProductResponse> get copyWith => __$CreateProductResponseCopyWithImpl<_CreateProductResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateProductResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProductResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other._options, _options)&&const DeepCollectionEquality().equals(other._sizes, _sizes)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._images, _images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitPrice,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_sizes),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_images));

@override
String toString() {
  return 'CreateProductResponse(id: $id, name: $name, unitPrice: $unitPrice, options: $options, sizes: $sizes, tags: $tags, images: $images)';
}


}

/// @nodoc
abstract mixin class _$CreateProductResponseCopyWith<$Res> implements $CreateProductResponseCopyWith<$Res> {
  factory _$CreateProductResponseCopyWith(_CreateProductResponse value, $Res Function(_CreateProductResponse) _then) = __$CreateProductResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal unitPrice, List<ProductOptionResponse> options, List<ProductSizeResponse> sizes, List<TagResponse> tags, List<ProductImageResponse> images
});




}
/// @nodoc
class __$CreateProductResponseCopyWithImpl<$Res>
    implements _$CreateProductResponseCopyWith<$Res> {
  __$CreateProductResponseCopyWithImpl(this._self, this._then);

  final _CreateProductResponse _self;
  final $Res Function(_CreateProductResponse) _then;

/// Create a copy of CreateProductResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitPrice = null,Object? options = null,Object? sizes = null,Object? tags = null,Object? images = null,}) {
  return _then(_CreateProductResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOptionResponse>,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<ProductSizeResponse>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ProductImageResponse>,
  ));
}


}

// dart format on
