// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_product_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateProductRequest {

 Map<int, String> get uploadIds; String get name; String? get desc; Decimal get unitPrice; Set<String> get tagIds; List<ProductOptionRequest> get options; List<ProductSizeRequest> get sizes;
/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProductRequestCopyWith<CreateProductRequest> get copyWith => _$CreateProductRequestCopyWithImpl<CreateProductRequest>(this as CreateProductRequest, _$identity);

  /// Serializes this CreateProductRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProductRequest&&const DeepCollectionEquality().equals(other.uploadIds, uploadIds)&&(identical(other.name, name) || other.name == name)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other.tagIds, tagIds)&&const DeepCollectionEquality().equals(other.options, options)&&const DeepCollectionEquality().equals(other.sizes, sizes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(uploadIds),name,desc,unitPrice,const DeepCollectionEquality().hash(tagIds),const DeepCollectionEquality().hash(options),const DeepCollectionEquality().hash(sizes));

@override
String toString() {
  return 'CreateProductRequest(uploadIds: $uploadIds, name: $name, desc: $desc, unitPrice: $unitPrice, tagIds: $tagIds, options: $options, sizes: $sizes)';
}


}

/// @nodoc
abstract mixin class $CreateProductRequestCopyWith<$Res>  {
  factory $CreateProductRequestCopyWith(CreateProductRequest value, $Res Function(CreateProductRequest) _then) = _$CreateProductRequestCopyWithImpl;
@useResult
$Res call({
 Map<int, String> uploadIds, String name, String? desc, Decimal unitPrice, Set<String> tagIds, List<ProductOptionRequest> options, List<ProductSizeRequest> sizes
});




}
/// @nodoc
class _$CreateProductRequestCopyWithImpl<$Res>
    implements $CreateProductRequestCopyWith<$Res> {
  _$CreateProductRequestCopyWithImpl(this._self, this._then);

  final CreateProductRequest _self;
  final $Res Function(CreateProductRequest) _then;

/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadIds = null,Object? name = null,Object? desc = freezed,Object? unitPrice = null,Object? tagIds = null,Object? options = null,Object? sizes = null,}) {
  return _then(_self.copyWith(
uploadIds: null == uploadIds ? _self.uploadIds : uploadIds // ignore: cast_nullable_to_non_nullable
as Map<int, String>,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOptionRequest>,sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<ProductSizeRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateProductRequest].
extension CreateProductRequestPatterns on CreateProductRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateProductRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateProductRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateProductRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateProductRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, String> uploadIds,  String name,  String? desc,  Decimal unitPrice,  Set<String> tagIds,  List<ProductOptionRequest> options,  List<ProductSizeRequest> sizes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
return $default(_that.uploadIds,_that.name,_that.desc,_that.unitPrice,_that.tagIds,_that.options,_that.sizes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, String> uploadIds,  String name,  String? desc,  Decimal unitPrice,  Set<String> tagIds,  List<ProductOptionRequest> options,  List<ProductSizeRequest> sizes)  $default,) {final _that = this;
switch (_that) {
case _CreateProductRequest():
return $default(_that.uploadIds,_that.name,_that.desc,_that.unitPrice,_that.tagIds,_that.options,_that.sizes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, String> uploadIds,  String name,  String? desc,  Decimal unitPrice,  Set<String> tagIds,  List<ProductOptionRequest> options,  List<ProductSizeRequest> sizes)?  $default,) {final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
return $default(_that.uploadIds,_that.name,_that.desc,_that.unitPrice,_that.tagIds,_that.options,_that.sizes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateProductRequest implements CreateProductRequest {
  const _CreateProductRequest({required final  Map<int, String> uploadIds, required this.name, this.desc, required this.unitPrice, required final  Set<String> tagIds, required final  List<ProductOptionRequest> options, required final  List<ProductSizeRequest> sizes}): _uploadIds = uploadIds,_tagIds = tagIds,_options = options,_sizes = sizes;
  factory _CreateProductRequest.fromJson(Map<String, dynamic> json) => _$CreateProductRequestFromJson(json);

 final  Map<int, String> _uploadIds;
@override Map<int, String> get uploadIds {
  if (_uploadIds is EqualUnmodifiableMapView) return _uploadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_uploadIds);
}

@override final  String name;
@override final  String? desc;
@override final  Decimal unitPrice;
 final  Set<String> _tagIds;
@override Set<String> get tagIds {
  if (_tagIds is EqualUnmodifiableSetView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_tagIds);
}

 final  List<ProductOptionRequest> _options;
@override List<ProductOptionRequest> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<ProductSizeRequest> _sizes;
@override List<ProductSizeRequest> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}


/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProductRequestCopyWith<_CreateProductRequest> get copyWith => __$CreateProductRequestCopyWithImpl<_CreateProductRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateProductRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProductRequest&&const DeepCollectionEquality().equals(other._uploadIds, _uploadIds)&&(identical(other.name, name) || other.name == name)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other._tagIds, _tagIds)&&const DeepCollectionEquality().equals(other._options, _options)&&const DeepCollectionEquality().equals(other._sizes, _sizes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_uploadIds),name,desc,unitPrice,const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_sizes));

@override
String toString() {
  return 'CreateProductRequest(uploadIds: $uploadIds, name: $name, desc: $desc, unitPrice: $unitPrice, tagIds: $tagIds, options: $options, sizes: $sizes)';
}


}

/// @nodoc
abstract mixin class _$CreateProductRequestCopyWith<$Res> implements $CreateProductRequestCopyWith<$Res> {
  factory _$CreateProductRequestCopyWith(_CreateProductRequest value, $Res Function(_CreateProductRequest) _then) = __$CreateProductRequestCopyWithImpl;
@override @useResult
$Res call({
 Map<int, String> uploadIds, String name, String? desc, Decimal unitPrice, Set<String> tagIds, List<ProductOptionRequest> options, List<ProductSizeRequest> sizes
});




}
/// @nodoc
class __$CreateProductRequestCopyWithImpl<$Res>
    implements _$CreateProductRequestCopyWith<$Res> {
  __$CreateProductRequestCopyWithImpl(this._self, this._then);

  final _CreateProductRequest _self;
  final $Res Function(_CreateProductRequest) _then;

/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadIds = null,Object? name = null,Object? desc = freezed,Object? unitPrice = null,Object? tagIds = null,Object? options = null,Object? sizes = null,}) {
  return _then(_CreateProductRequest(
uploadIds: null == uploadIds ? _self._uploadIds : uploadIds // ignore: cast_nullable_to_non_nullable
as Map<int, String>,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as Set<String>,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOptionRequest>,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<ProductSizeRequest>,
  ));
}


}

// dart format on
