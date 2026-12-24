// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_product_section_requests.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateProductMetaRequest {

 String get name; String get description; Decimal get unitPrice; List<String> get tagIds; ProductStatus get status;
/// Create a copy of UpdateProductMetaRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductMetaRequestCopyWith<UpdateProductMetaRequest> get copyWith => _$UpdateProductMetaRequestCopyWithImpl<UpdateProductMetaRequest>(this as UpdateProductMetaRequest, _$identity);

  /// Serializes this UpdateProductMetaRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductMetaRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other.tagIds, tagIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,unitPrice,const DeepCollectionEquality().hash(tagIds),status);

@override
String toString() {
  return 'UpdateProductMetaRequest(name: $name, description: $description, unitPrice: $unitPrice, tagIds: $tagIds, status: $status)';
}


}

/// @nodoc
abstract mixin class $UpdateProductMetaRequestCopyWith<$Res>  {
  factory $UpdateProductMetaRequestCopyWith(UpdateProductMetaRequest value, $Res Function(UpdateProductMetaRequest) _then) = _$UpdateProductMetaRequestCopyWithImpl;
@useResult
$Res call({
 String name, String description, Decimal unitPrice, List<String> tagIds, ProductStatus status
});




}
/// @nodoc
class _$UpdateProductMetaRequestCopyWithImpl<$Res>
    implements $UpdateProductMetaRequestCopyWith<$Res> {
  _$UpdateProductMetaRequestCopyWithImpl(this._self, this._then);

  final UpdateProductMetaRequest _self;
  final $Res Function(UpdateProductMetaRequest) _then;

/// Create a copy of UpdateProductMetaRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? unitPrice = null,Object? tagIds = null,Object? status = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductMetaRequest].
extension UpdateProductMetaRequestPatterns on UpdateProductMetaRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductMetaRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductMetaRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductMetaRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductMetaRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductMetaRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductMetaRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  Decimal unitPrice,  List<String> tagIds,  ProductStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductMetaRequest() when $default != null:
return $default(_that.name,_that.description,_that.unitPrice,_that.tagIds,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  Decimal unitPrice,  List<String> tagIds,  ProductStatus status)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductMetaRequest():
return $default(_that.name,_that.description,_that.unitPrice,_that.tagIds,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  Decimal unitPrice,  List<String> tagIds,  ProductStatus status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductMetaRequest() when $default != null:
return $default(_that.name,_that.description,_that.unitPrice,_that.tagIds,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductMetaRequest implements UpdateProductMetaRequest {
  const _UpdateProductMetaRequest({required this.name, required this.description, required this.unitPrice, required final  List<String> tagIds, required this.status}): _tagIds = tagIds;
  factory _UpdateProductMetaRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductMetaRequestFromJson(json);

@override final  String name;
@override final  String description;
@override final  Decimal unitPrice;
 final  List<String> _tagIds;
@override List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

@override final  ProductStatus status;

/// Create a copy of UpdateProductMetaRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductMetaRequestCopyWith<_UpdateProductMetaRequest> get copyWith => __$UpdateProductMetaRequestCopyWithImpl<_UpdateProductMetaRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductMetaRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductMetaRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other._tagIds, _tagIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,unitPrice,const DeepCollectionEquality().hash(_tagIds),status);

@override
String toString() {
  return 'UpdateProductMetaRequest(name: $name, description: $description, unitPrice: $unitPrice, tagIds: $tagIds, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductMetaRequestCopyWith<$Res> implements $UpdateProductMetaRequestCopyWith<$Res> {
  factory _$UpdateProductMetaRequestCopyWith(_UpdateProductMetaRequest value, $Res Function(_UpdateProductMetaRequest) _then) = __$UpdateProductMetaRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, Decimal unitPrice, List<String> tagIds, ProductStatus status
});




}
/// @nodoc
class __$UpdateProductMetaRequestCopyWithImpl<$Res>
    implements _$UpdateProductMetaRequestCopyWith<$Res> {
  __$UpdateProductMetaRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductMetaRequest _self;
  final $Res Function(_UpdateProductMetaRequest) _then;

/// Create a copy of UpdateProductMetaRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? unitPrice = null,Object? tagIds = null,Object? status = null,}) {
  return _then(_UpdateProductMetaRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus,
  ));
}


}


/// @nodoc
mixin _$UpdateProductImagesRequest {

 Map<int, String> get uploadIds;
/// Create a copy of UpdateProductImagesRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductImagesRequestCopyWith<UpdateProductImagesRequest> get copyWith => _$UpdateProductImagesRequestCopyWithImpl<UpdateProductImagesRequest>(this as UpdateProductImagesRequest, _$identity);

  /// Serializes this UpdateProductImagesRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductImagesRequest&&const DeepCollectionEquality().equals(other.uploadIds, uploadIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(uploadIds));

@override
String toString() {
  return 'UpdateProductImagesRequest(uploadIds: $uploadIds)';
}


}

/// @nodoc
abstract mixin class $UpdateProductImagesRequestCopyWith<$Res>  {
  factory $UpdateProductImagesRequestCopyWith(UpdateProductImagesRequest value, $Res Function(UpdateProductImagesRequest) _then) = _$UpdateProductImagesRequestCopyWithImpl;
@useResult
$Res call({
 Map<int, String> uploadIds
});




}
/// @nodoc
class _$UpdateProductImagesRequestCopyWithImpl<$Res>
    implements $UpdateProductImagesRequestCopyWith<$Res> {
  _$UpdateProductImagesRequestCopyWithImpl(this._self, this._then);

  final UpdateProductImagesRequest _self;
  final $Res Function(UpdateProductImagesRequest) _then;

/// Create a copy of UpdateProductImagesRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadIds = null,}) {
  return _then(_self.copyWith(
uploadIds: null == uploadIds ? _self.uploadIds : uploadIds // ignore: cast_nullable_to_non_nullable
as Map<int, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductImagesRequest].
extension UpdateProductImagesRequestPatterns on UpdateProductImagesRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductImagesRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductImagesRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductImagesRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductImagesRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductImagesRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductImagesRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, String> uploadIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductImagesRequest() when $default != null:
return $default(_that.uploadIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, String> uploadIds)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductImagesRequest():
return $default(_that.uploadIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, String> uploadIds)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductImagesRequest() when $default != null:
return $default(_that.uploadIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductImagesRequest implements UpdateProductImagesRequest {
  const _UpdateProductImagesRequest({required final  Map<int, String> uploadIds}): _uploadIds = uploadIds;
  factory _UpdateProductImagesRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductImagesRequestFromJson(json);

 final  Map<int, String> _uploadIds;
@override Map<int, String> get uploadIds {
  if (_uploadIds is EqualUnmodifiableMapView) return _uploadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_uploadIds);
}


/// Create a copy of UpdateProductImagesRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductImagesRequestCopyWith<_UpdateProductImagesRequest> get copyWith => __$UpdateProductImagesRequestCopyWithImpl<_UpdateProductImagesRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductImagesRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductImagesRequest&&const DeepCollectionEquality().equals(other._uploadIds, _uploadIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_uploadIds));

@override
String toString() {
  return 'UpdateProductImagesRequest(uploadIds: $uploadIds)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductImagesRequestCopyWith<$Res> implements $UpdateProductImagesRequestCopyWith<$Res> {
  factory _$UpdateProductImagesRequestCopyWith(_UpdateProductImagesRequest value, $Res Function(_UpdateProductImagesRequest) _then) = __$UpdateProductImagesRequestCopyWithImpl;
@override @useResult
$Res call({
 Map<int, String> uploadIds
});




}
/// @nodoc
class __$UpdateProductImagesRequestCopyWithImpl<$Res>
    implements _$UpdateProductImagesRequestCopyWith<$Res> {
  __$UpdateProductImagesRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductImagesRequest _self;
  final $Res Function(_UpdateProductImagesRequest) _then;

/// Create a copy of UpdateProductImagesRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadIds = null,}) {
  return _then(_UpdateProductImagesRequest(
uploadIds: null == uploadIds ? _self._uploadIds : uploadIds // ignore: cast_nullable_to_non_nullable
as Map<int, String>,
  ));
}


}


/// @nodoc
mixin _$UpdateProductOptionsRequest {

 List<ProductOptionRequest> get options;
/// Create a copy of UpdateProductOptionsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductOptionsRequestCopyWith<UpdateProductOptionsRequest> get copyWith => _$UpdateProductOptionsRequestCopyWithImpl<UpdateProductOptionsRequest>(this as UpdateProductOptionsRequest, _$identity);

  /// Serializes this UpdateProductOptionsRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductOptionsRequest&&const DeepCollectionEquality().equals(other.options, options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(options));

@override
String toString() {
  return 'UpdateProductOptionsRequest(options: $options)';
}


}

/// @nodoc
abstract mixin class $UpdateProductOptionsRequestCopyWith<$Res>  {
  factory $UpdateProductOptionsRequestCopyWith(UpdateProductOptionsRequest value, $Res Function(UpdateProductOptionsRequest) _then) = _$UpdateProductOptionsRequestCopyWithImpl;
@useResult
$Res call({
 List<ProductOptionRequest> options
});




}
/// @nodoc
class _$UpdateProductOptionsRequestCopyWithImpl<$Res>
    implements $UpdateProductOptionsRequestCopyWith<$Res> {
  _$UpdateProductOptionsRequestCopyWithImpl(this._self, this._then);

  final UpdateProductOptionsRequest _self;
  final $Res Function(UpdateProductOptionsRequest) _then;

/// Create a copy of UpdateProductOptionsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? options = null,}) {
  return _then(_self.copyWith(
options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOptionRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductOptionsRequest].
extension UpdateProductOptionsRequestPatterns on UpdateProductOptionsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductOptionsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductOptionsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductOptionsRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductOptionsRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductOptionsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductOptionsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductOptionRequest> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductOptionsRequest() when $default != null:
return $default(_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductOptionRequest> options)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductOptionsRequest():
return $default(_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductOptionRequest> options)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductOptionsRequest() when $default != null:
return $default(_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductOptionsRequest implements UpdateProductOptionsRequest {
  const _UpdateProductOptionsRequest({required final  List<ProductOptionRequest> options}): _options = options;
  factory _UpdateProductOptionsRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductOptionsRequestFromJson(json);

 final  List<ProductOptionRequest> _options;
@override List<ProductOptionRequest> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of UpdateProductOptionsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductOptionsRequestCopyWith<_UpdateProductOptionsRequest> get copyWith => __$UpdateProductOptionsRequestCopyWithImpl<_UpdateProductOptionsRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductOptionsRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductOptionsRequest&&const DeepCollectionEquality().equals(other._options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_options));

@override
String toString() {
  return 'UpdateProductOptionsRequest(options: $options)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductOptionsRequestCopyWith<$Res> implements $UpdateProductOptionsRequestCopyWith<$Res> {
  factory _$UpdateProductOptionsRequestCopyWith(_UpdateProductOptionsRequest value, $Res Function(_UpdateProductOptionsRequest) _then) = __$UpdateProductOptionsRequestCopyWithImpl;
@override @useResult
$Res call({
 List<ProductOptionRequest> options
});




}
/// @nodoc
class __$UpdateProductOptionsRequestCopyWithImpl<$Res>
    implements _$UpdateProductOptionsRequestCopyWith<$Res> {
  __$UpdateProductOptionsRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductOptionsRequest _self;
  final $Res Function(_UpdateProductOptionsRequest) _then;

/// Create a copy of UpdateProductOptionsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? options = null,}) {
  return _then(_UpdateProductOptionsRequest(
options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<ProductOptionRequest>,
  ));
}


}


/// @nodoc
mixin _$UpdateProductSizesRequest {

 List<ProductSizeRequest> get sizes;
/// Create a copy of UpdateProductSizesRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductSizesRequestCopyWith<UpdateProductSizesRequest> get copyWith => _$UpdateProductSizesRequestCopyWithImpl<UpdateProductSizesRequest>(this as UpdateProductSizesRequest, _$identity);

  /// Serializes this UpdateProductSizesRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductSizesRequest&&const DeepCollectionEquality().equals(other.sizes, sizes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(sizes));

@override
String toString() {
  return 'UpdateProductSizesRequest(sizes: $sizes)';
}


}

/// @nodoc
abstract mixin class $UpdateProductSizesRequestCopyWith<$Res>  {
  factory $UpdateProductSizesRequestCopyWith(UpdateProductSizesRequest value, $Res Function(UpdateProductSizesRequest) _then) = _$UpdateProductSizesRequestCopyWithImpl;
@useResult
$Res call({
 List<ProductSizeRequest> sizes
});




}
/// @nodoc
class _$UpdateProductSizesRequestCopyWithImpl<$Res>
    implements $UpdateProductSizesRequestCopyWith<$Res> {
  _$UpdateProductSizesRequestCopyWithImpl(this._self, this._then);

  final UpdateProductSizesRequest _self;
  final $Res Function(UpdateProductSizesRequest) _then;

/// Create a copy of UpdateProductSizesRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sizes = null,}) {
  return _then(_self.copyWith(
sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<ProductSizeRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductSizesRequest].
extension UpdateProductSizesRequestPatterns on UpdateProductSizesRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductSizesRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductSizesRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductSizesRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductSizesRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductSizesRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductSizesRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductSizeRequest> sizes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductSizesRequest() when $default != null:
return $default(_that.sizes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductSizeRequest> sizes)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductSizesRequest():
return $default(_that.sizes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductSizeRequest> sizes)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductSizesRequest() when $default != null:
return $default(_that.sizes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductSizesRequest implements UpdateProductSizesRequest {
  const _UpdateProductSizesRequest({required final  List<ProductSizeRequest> sizes}): _sizes = sizes;
  factory _UpdateProductSizesRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductSizesRequestFromJson(json);

 final  List<ProductSizeRequest> _sizes;
@override List<ProductSizeRequest> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}


/// Create a copy of UpdateProductSizesRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductSizesRequestCopyWith<_UpdateProductSizesRequest> get copyWith => __$UpdateProductSizesRequestCopyWithImpl<_UpdateProductSizesRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductSizesRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductSizesRequest&&const DeepCollectionEquality().equals(other._sizes, _sizes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_sizes));

@override
String toString() {
  return 'UpdateProductSizesRequest(sizes: $sizes)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductSizesRequestCopyWith<$Res> implements $UpdateProductSizesRequestCopyWith<$Res> {
  factory _$UpdateProductSizesRequestCopyWith(_UpdateProductSizesRequest value, $Res Function(_UpdateProductSizesRequest) _then) = __$UpdateProductSizesRequestCopyWithImpl;
@override @useResult
$Res call({
 List<ProductSizeRequest> sizes
});




}
/// @nodoc
class __$UpdateProductSizesRequestCopyWithImpl<$Res>
    implements _$UpdateProductSizesRequestCopyWith<$Res> {
  __$UpdateProductSizesRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductSizesRequest _self;
  final $Res Function(_UpdateProductSizesRequest) _then;

/// Create a copy of UpdateProductSizesRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sizes = null,}) {
  return _then(_UpdateProductSizesRequest(
sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<ProductSizeRequest>,
  ));
}


}

// dart format on
