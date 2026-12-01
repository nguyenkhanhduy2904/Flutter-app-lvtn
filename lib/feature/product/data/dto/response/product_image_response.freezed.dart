// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_image_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductImageResponse {

 String get id; String get imageUrl; int get displayOrder;
/// Create a copy of ProductImageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductImageResponseCopyWith<ProductImageResponse> get copyWith => _$ProductImageResponseCopyWithImpl<ProductImageResponse>(this as ProductImageResponse, _$identity);

  /// Serializes this ProductImageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductImageResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,imageUrl,displayOrder);

@override
String toString() {
  return 'ProductImageResponse(id: $id, imageUrl: $imageUrl, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class $ProductImageResponseCopyWith<$Res>  {
  factory $ProductImageResponseCopyWith(ProductImageResponse value, $Res Function(ProductImageResponse) _then) = _$ProductImageResponseCopyWithImpl;
@useResult
$Res call({
 String id, String imageUrl, int displayOrder
});




}
/// @nodoc
class _$ProductImageResponseCopyWithImpl<$Res>
    implements $ProductImageResponseCopyWith<$Res> {
  _$ProductImageResponseCopyWithImpl(this._self, this._then);

  final ProductImageResponse _self;
  final $Res Function(ProductImageResponse) _then;

/// Create a copy of ProductImageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? imageUrl = null,Object? displayOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductImageResponse].
extension ProductImageResponsePatterns on ProductImageResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductImageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductImageResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductImageResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductImageResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductImageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductImageResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String imageUrl,  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductImageResponse() when $default != null:
return $default(_that.id,_that.imageUrl,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String imageUrl,  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _ProductImageResponse():
return $default(_that.id,_that.imageUrl,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String imageUrl,  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _ProductImageResponse() when $default != null:
return $default(_that.id,_that.imageUrl,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductImageResponse implements ProductImageResponse {
  const _ProductImageResponse({required this.id, required this.imageUrl, required this.displayOrder});
  factory _ProductImageResponse.fromJson(Map<String, dynamic> json) => _$ProductImageResponseFromJson(json);

@override final  String id;
@override final  String imageUrl;
@override final  int displayOrder;

/// Create a copy of ProductImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductImageResponseCopyWith<_ProductImageResponse> get copyWith => __$ProductImageResponseCopyWithImpl<_ProductImageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductImageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductImageResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,imageUrl,displayOrder);

@override
String toString() {
  return 'ProductImageResponse(id: $id, imageUrl: $imageUrl, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$ProductImageResponseCopyWith<$Res> implements $ProductImageResponseCopyWith<$Res> {
  factory _$ProductImageResponseCopyWith(_ProductImageResponse value, $Res Function(_ProductImageResponse) _then) = __$ProductImageResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String imageUrl, int displayOrder
});




}
/// @nodoc
class __$ProductImageResponseCopyWithImpl<$Res>
    implements _$ProductImageResponseCopyWith<$Res> {
  __$ProductImageResponseCopyWithImpl(this._self, this._then);

  final _ProductImageResponse _self;
  final $Res Function(_ProductImageResponse) _then;

/// Create a copy of ProductImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? imageUrl = null,Object? displayOrder = null,}) {
  return _then(_ProductImageResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
