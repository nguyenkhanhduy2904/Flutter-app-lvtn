// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSummaryResponse {

 String get id; String get name;@DecimalConverter() Decimal get unitPrice; ProductStatus get status; Set<String> get tagIds; String? get thumbnailImageUrl;
/// Create a copy of ProductSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSummaryResponseCopyWith<ProductSummaryResponse> get copyWith => _$ProductSummaryResponseCopyWithImpl<ProductSummaryResponse>(this as ProductSummaryResponse, _$identity);

  /// Serializes this ProductSummaryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSummaryResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.tagIds, tagIds)&&(identical(other.thumbnailImageUrl, thumbnailImageUrl) || other.thumbnailImageUrl == thumbnailImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitPrice,status,const DeepCollectionEquality().hash(tagIds),thumbnailImageUrl);

@override
String toString() {
  return 'ProductSummaryResponse(id: $id, name: $name, unitPrice: $unitPrice, status: $status, tagIds: $tagIds, thumbnailImageUrl: $thumbnailImageUrl)';
}


}

/// @nodoc
abstract mixin class $ProductSummaryResponseCopyWith<$Res>  {
  factory $ProductSummaryResponseCopyWith(ProductSummaryResponse value, $Res Function(ProductSummaryResponse) _then) = _$ProductSummaryResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal unitPrice, ProductStatus status, Set<String> tagIds, String? thumbnailImageUrl
});




}
/// @nodoc
class _$ProductSummaryResponseCopyWithImpl<$Res>
    implements $ProductSummaryResponseCopyWith<$Res> {
  _$ProductSummaryResponseCopyWithImpl(this._self, this._then);

  final ProductSummaryResponse _self;
  final $Res Function(ProductSummaryResponse) _then;

/// Create a copy of ProductSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unitPrice = null,Object? status = null,Object? tagIds = null,Object? thumbnailImageUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,thumbnailImageUrl: freezed == thumbnailImageUrl ? _self.thumbnailImageUrl : thumbnailImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSummaryResponse].
extension ProductSummaryResponsePatterns on ProductSummaryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSummaryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSummaryResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductSummaryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSummaryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  ProductStatus status,  Set<String> tagIds,  String? thumbnailImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSummaryResponse() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.status,_that.tagIds,_that.thumbnailImageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  ProductStatus status,  Set<String> tagIds,  String? thumbnailImageUrl)  $default,) {final _that = this;
switch (_that) {
case _ProductSummaryResponse():
return $default(_that.id,_that.name,_that.unitPrice,_that.status,_that.tagIds,_that.thumbnailImageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @DecimalConverter()  Decimal unitPrice,  ProductStatus status,  Set<String> tagIds,  String? thumbnailImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _ProductSummaryResponse() when $default != null:
return $default(_that.id,_that.name,_that.unitPrice,_that.status,_that.tagIds,_that.thumbnailImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSummaryResponse implements ProductSummaryResponse {
  const _ProductSummaryResponse({required this.id, required this.name, @DecimalConverter() required this.unitPrice, required this.status, required final  Set<String> tagIds, this.thumbnailImageUrl}): _tagIds = tagIds;
  factory _ProductSummaryResponse.fromJson(Map<String, dynamic> json) => _$ProductSummaryResponseFromJson(json);

@override final  String id;
@override final  String name;
@override@DecimalConverter() final  Decimal unitPrice;
@override final  ProductStatus status;
 final  Set<String> _tagIds;
@override Set<String> get tagIds {
  if (_tagIds is EqualUnmodifiableSetView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_tagIds);
}

@override final  String? thumbnailImageUrl;

/// Create a copy of ProductSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSummaryResponseCopyWith<_ProductSummaryResponse> get copyWith => __$ProductSummaryResponseCopyWithImpl<_ProductSummaryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSummaryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSummaryResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._tagIds, _tagIds)&&(identical(other.thumbnailImageUrl, thumbnailImageUrl) || other.thumbnailImageUrl == thumbnailImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,unitPrice,status,const DeepCollectionEquality().hash(_tagIds),thumbnailImageUrl);

@override
String toString() {
  return 'ProductSummaryResponse(id: $id, name: $name, unitPrice: $unitPrice, status: $status, tagIds: $tagIds, thumbnailImageUrl: $thumbnailImageUrl)';
}


}

/// @nodoc
abstract mixin class _$ProductSummaryResponseCopyWith<$Res> implements $ProductSummaryResponseCopyWith<$Res> {
  factory _$ProductSummaryResponseCopyWith(_ProductSummaryResponse value, $Res Function(_ProductSummaryResponse) _then) = __$ProductSummaryResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@DecimalConverter() Decimal unitPrice, ProductStatus status, Set<String> tagIds, String? thumbnailImageUrl
});




}
/// @nodoc
class __$ProductSummaryResponseCopyWithImpl<$Res>
    implements _$ProductSummaryResponseCopyWith<$Res> {
  __$ProductSummaryResponseCopyWithImpl(this._self, this._then);

  final _ProductSummaryResponse _self;
  final $Res Function(_ProductSummaryResponse) _then;

/// Create a copy of ProductSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unitPrice = null,Object? status = null,Object? tagIds = null,Object? thumbnailImageUrl = freezed,}) {
  return _then(_ProductSummaryResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,thumbnailImageUrl: freezed == thumbnailImageUrl ? _self.thumbnailImageUrl : thumbnailImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
