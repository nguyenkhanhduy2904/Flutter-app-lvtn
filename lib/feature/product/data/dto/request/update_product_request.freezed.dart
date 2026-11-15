// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_product_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateProductRequest {

 String? get name; Decimal? get unitPrice; String? get description; Set<String>? get tagIds; Map<String, double>? get ingredientMap; Map<int, String>? get images; bool? get availableAtEveryBranch; Set<String>? get excludedBranchIds; ProductStatus? get status;
/// Create a copy of UpdateProductRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductRequestCopyWith<UpdateProductRequest> get copyWith => _$UpdateProductRequestCopyWithImpl<UpdateProductRequest>(this as UpdateProductRequest, _$identity);

  /// Serializes this UpdateProductRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.tagIds, tagIds)&&const DeepCollectionEquality().equals(other.ingredientMap, ingredientMap)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.availableAtEveryBranch, availableAtEveryBranch) || other.availableAtEveryBranch == availableAtEveryBranch)&&const DeepCollectionEquality().equals(other.excludedBranchIds, excludedBranchIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,unitPrice,description,const DeepCollectionEquality().hash(tagIds),const DeepCollectionEquality().hash(ingredientMap),const DeepCollectionEquality().hash(images),availableAtEveryBranch,const DeepCollectionEquality().hash(excludedBranchIds),status);

@override
String toString() {
  return 'UpdateProductRequest(name: $name, unitPrice: $unitPrice, description: $description, tagIds: $tagIds, ingredientMap: $ingredientMap, images: $images, availableAtEveryBranch: $availableAtEveryBranch, excludedBranchIds: $excludedBranchIds, status: $status)';
}


}

/// @nodoc
abstract mixin class $UpdateProductRequestCopyWith<$Res>  {
  factory $UpdateProductRequestCopyWith(UpdateProductRequest value, $Res Function(UpdateProductRequest) _then) = _$UpdateProductRequestCopyWithImpl;
@useResult
$Res call({
 String? name, Decimal? unitPrice, String? description, Set<String>? tagIds, Map<String, double>? ingredientMap, Map<int, String>? images, bool? availableAtEveryBranch, Set<String>? excludedBranchIds, ProductStatus? status
});




}
/// @nodoc
class _$UpdateProductRequestCopyWithImpl<$Res>
    implements $UpdateProductRequestCopyWith<$Res> {
  _$UpdateProductRequestCopyWithImpl(this._self, this._then);

  final UpdateProductRequest _self;
  final $Res Function(UpdateProductRequest) _then;

/// Create a copy of UpdateProductRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? unitPrice = freezed,Object? description = freezed,Object? tagIds = freezed,Object? ingredientMap = freezed,Object? images = freezed,Object? availableAtEveryBranch = freezed,Object? excludedBranchIds = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tagIds: freezed == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,ingredientMap: freezed == ingredientMap ? _self.ingredientMap : ingredientMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>?,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as Map<int, String>?,availableAtEveryBranch: freezed == availableAtEveryBranch ? _self.availableAtEveryBranch : availableAtEveryBranch // ignore: cast_nullable_to_non_nullable
as bool?,excludedBranchIds: freezed == excludedBranchIds ? _self.excludedBranchIds : excludedBranchIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductRequest].
extension UpdateProductRequestPatterns on UpdateProductRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  Decimal? unitPrice,  String? description,  Set<String>? tagIds,  Map<String, double>? ingredientMap,  Map<int, String>? images,  bool? availableAtEveryBranch,  Set<String>? excludedBranchIds,  ProductStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductRequest() when $default != null:
return $default(_that.name,_that.unitPrice,_that.description,_that.tagIds,_that.ingredientMap,_that.images,_that.availableAtEveryBranch,_that.excludedBranchIds,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  Decimal? unitPrice,  String? description,  Set<String>? tagIds,  Map<String, double>? ingredientMap,  Map<int, String>? images,  bool? availableAtEveryBranch,  Set<String>? excludedBranchIds,  ProductStatus? status)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductRequest():
return $default(_that.name,_that.unitPrice,_that.description,_that.tagIds,_that.ingredientMap,_that.images,_that.availableAtEveryBranch,_that.excludedBranchIds,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  Decimal? unitPrice,  String? description,  Set<String>? tagIds,  Map<String, double>? ingredientMap,  Map<int, String>? images,  bool? availableAtEveryBranch,  Set<String>? excludedBranchIds,  ProductStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductRequest() when $default != null:
return $default(_that.name,_that.unitPrice,_that.description,_that.tagIds,_that.ingredientMap,_that.images,_that.availableAtEveryBranch,_that.excludedBranchIds,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductRequest implements UpdateProductRequest {
  const _UpdateProductRequest({this.name, this.unitPrice, this.description, final  Set<String>? tagIds, final  Map<String, double>? ingredientMap, final  Map<int, String>? images, this.availableAtEveryBranch, final  Set<String>? excludedBranchIds, this.status}): _tagIds = tagIds,_ingredientMap = ingredientMap,_images = images,_excludedBranchIds = excludedBranchIds;
  factory _UpdateProductRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductRequestFromJson(json);

@override final  String? name;
@override final  Decimal? unitPrice;
@override final  String? description;
 final  Set<String>? _tagIds;
@override Set<String>? get tagIds {
  final value = _tagIds;
  if (value == null) return null;
  if (_tagIds is EqualUnmodifiableSetView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

 final  Map<String, double>? _ingredientMap;
@override Map<String, double>? get ingredientMap {
  final value = _ingredientMap;
  if (value == null) return null;
  if (_ingredientMap is EqualUnmodifiableMapView) return _ingredientMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<int, String>? _images;
@override Map<int, String>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableMapView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  bool? availableAtEveryBranch;
 final  Set<String>? _excludedBranchIds;
@override Set<String>? get excludedBranchIds {
  final value = _excludedBranchIds;
  if (value == null) return null;
  if (_excludedBranchIds is EqualUnmodifiableSetView) return _excludedBranchIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

@override final  ProductStatus? status;

/// Create a copy of UpdateProductRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductRequestCopyWith<_UpdateProductRequest> get copyWith => __$UpdateProductRequestCopyWithImpl<_UpdateProductRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._tagIds, _tagIds)&&const DeepCollectionEquality().equals(other._ingredientMap, _ingredientMap)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.availableAtEveryBranch, availableAtEveryBranch) || other.availableAtEveryBranch == availableAtEveryBranch)&&const DeepCollectionEquality().equals(other._excludedBranchIds, _excludedBranchIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,unitPrice,description,const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_ingredientMap),const DeepCollectionEquality().hash(_images),availableAtEveryBranch,const DeepCollectionEquality().hash(_excludedBranchIds),status);

@override
String toString() {
  return 'UpdateProductRequest(name: $name, unitPrice: $unitPrice, description: $description, tagIds: $tagIds, ingredientMap: $ingredientMap, images: $images, availableAtEveryBranch: $availableAtEveryBranch, excludedBranchIds: $excludedBranchIds, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductRequestCopyWith<$Res> implements $UpdateProductRequestCopyWith<$Res> {
  factory _$UpdateProductRequestCopyWith(_UpdateProductRequest value, $Res Function(_UpdateProductRequest) _then) = __$UpdateProductRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name, Decimal? unitPrice, String? description, Set<String>? tagIds, Map<String, double>? ingredientMap, Map<int, String>? images, bool? availableAtEveryBranch, Set<String>? excludedBranchIds, ProductStatus? status
});




}
/// @nodoc
class __$UpdateProductRequestCopyWithImpl<$Res>
    implements _$UpdateProductRequestCopyWith<$Res> {
  __$UpdateProductRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductRequest _self;
  final $Res Function(_UpdateProductRequest) _then;

/// Create a copy of UpdateProductRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? unitPrice = freezed,Object? description = freezed,Object? tagIds = freezed,Object? ingredientMap = freezed,Object? images = freezed,Object? availableAtEveryBranch = freezed,Object? excludedBranchIds = freezed,Object? status = freezed,}) {
  return _then(_UpdateProductRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: freezed == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,tagIds: freezed == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,ingredientMap: freezed == ingredientMap ? _self._ingredientMap : ingredientMap // ignore: cast_nullable_to_non_nullable
as Map<String, double>?,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as Map<int, String>?,availableAtEveryBranch: freezed == availableAtEveryBranch ? _self.availableAtEveryBranch : availableAtEveryBranch // ignore: cast_nullable_to_non_nullable
as bool?,excludedBranchIds: freezed == excludedBranchIds ? _self._excludedBranchIds : excludedBranchIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus?,
  ));
}


}

// dart format on
