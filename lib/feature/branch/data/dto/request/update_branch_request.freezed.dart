// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_branch_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateBranchRequest {

 String? get name; String? get address; double? get longitude; double? get latitude; bool? get haveEveryProduct; Set<String>? get excludedProductIds; BranchStatus? get status;
/// Create a copy of UpdateBranchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateBranchRequestCopyWith<UpdateBranchRequest> get copyWith => _$UpdateBranchRequestCopyWithImpl<UpdateBranchRequest>(this as UpdateBranchRequest, _$identity);

  /// Serializes this UpdateBranchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateBranchRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.haveEveryProduct, haveEveryProduct) || other.haveEveryProduct == haveEveryProduct)&&const DeepCollectionEquality().equals(other.excludedProductIds, excludedProductIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,address,longitude,latitude,haveEveryProduct,const DeepCollectionEquality().hash(excludedProductIds),status);

@override
String toString() {
  return 'UpdateBranchRequest(name: $name, address: $address, longitude: $longitude, latitude: $latitude, haveEveryProduct: $haveEveryProduct, excludedProductIds: $excludedProductIds, status: $status)';
}


}

/// @nodoc
abstract mixin class $UpdateBranchRequestCopyWith<$Res>  {
  factory $UpdateBranchRequestCopyWith(UpdateBranchRequest value, $Res Function(UpdateBranchRequest) _then) = _$UpdateBranchRequestCopyWithImpl;
@useResult
$Res call({
 String? name, String? address, double? longitude, double? latitude, bool? haveEveryProduct, Set<String>? excludedProductIds, BranchStatus? status
});




}
/// @nodoc
class _$UpdateBranchRequestCopyWithImpl<$Res>
    implements $UpdateBranchRequestCopyWith<$Res> {
  _$UpdateBranchRequestCopyWithImpl(this._self, this._then);

  final UpdateBranchRequest _self;
  final $Res Function(UpdateBranchRequest) _then;

/// Create a copy of UpdateBranchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? address = freezed,Object? longitude = freezed,Object? latitude = freezed,Object? haveEveryProduct = freezed,Object? excludedProductIds = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,haveEveryProduct: freezed == haveEveryProduct ? _self.haveEveryProduct : haveEveryProduct // ignore: cast_nullable_to_non_nullable
as bool?,excludedProductIds: freezed == excludedProductIds ? _self.excludedProductIds : excludedProductIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateBranchRequest].
extension UpdateBranchRequestPatterns on UpdateBranchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateBranchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateBranchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateBranchRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateBranchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateBranchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateBranchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? address,  double? longitude,  double? latitude,  bool? haveEveryProduct,  Set<String>? excludedProductIds,  BranchStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateBranchRequest() when $default != null:
return $default(_that.name,_that.address,_that.longitude,_that.latitude,_that.haveEveryProduct,_that.excludedProductIds,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? address,  double? longitude,  double? latitude,  bool? haveEveryProduct,  Set<String>? excludedProductIds,  BranchStatus? status)  $default,) {final _that = this;
switch (_that) {
case _UpdateBranchRequest():
return $default(_that.name,_that.address,_that.longitude,_that.latitude,_that.haveEveryProduct,_that.excludedProductIds,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? address,  double? longitude,  double? latitude,  bool? haveEveryProduct,  Set<String>? excludedProductIds,  BranchStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateBranchRequest() when $default != null:
return $default(_that.name,_that.address,_that.longitude,_that.latitude,_that.haveEveryProduct,_that.excludedProductIds,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateBranchRequest implements UpdateBranchRequest {
  const _UpdateBranchRequest({this.name, this.address, this.longitude, this.latitude, this.haveEveryProduct, final  Set<String>? excludedProductIds, this.status}): _excludedProductIds = excludedProductIds;
  factory _UpdateBranchRequest.fromJson(Map<String, dynamic> json) => _$UpdateBranchRequestFromJson(json);

@override final  String? name;
@override final  String? address;
@override final  double? longitude;
@override final  double? latitude;
@override final  bool? haveEveryProduct;
 final  Set<String>? _excludedProductIds;
@override Set<String>? get excludedProductIds {
  final value = _excludedProductIds;
  if (value == null) return null;
  if (_excludedProductIds is EqualUnmodifiableSetView) return _excludedProductIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(value);
}

@override final  BranchStatus? status;

/// Create a copy of UpdateBranchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateBranchRequestCopyWith<_UpdateBranchRequest> get copyWith => __$UpdateBranchRequestCopyWithImpl<_UpdateBranchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateBranchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateBranchRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.haveEveryProduct, haveEveryProduct) || other.haveEveryProduct == haveEveryProduct)&&const DeepCollectionEquality().equals(other._excludedProductIds, _excludedProductIds)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,address,longitude,latitude,haveEveryProduct,const DeepCollectionEquality().hash(_excludedProductIds),status);

@override
String toString() {
  return 'UpdateBranchRequest(name: $name, address: $address, longitude: $longitude, latitude: $latitude, haveEveryProduct: $haveEveryProduct, excludedProductIds: $excludedProductIds, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateBranchRequestCopyWith<$Res> implements $UpdateBranchRequestCopyWith<$Res> {
  factory _$UpdateBranchRequestCopyWith(_UpdateBranchRequest value, $Res Function(_UpdateBranchRequest) _then) = __$UpdateBranchRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? address, double? longitude, double? latitude, bool? haveEveryProduct, Set<String>? excludedProductIds, BranchStatus? status
});




}
/// @nodoc
class __$UpdateBranchRequestCopyWithImpl<$Res>
    implements _$UpdateBranchRequestCopyWith<$Res> {
  __$UpdateBranchRequestCopyWithImpl(this._self, this._then);

  final _UpdateBranchRequest _self;
  final $Res Function(_UpdateBranchRequest) _then;

/// Create a copy of UpdateBranchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? address = freezed,Object? longitude = freezed,Object? latitude = freezed,Object? haveEveryProduct = freezed,Object? excludedProductIds = freezed,Object? status = freezed,}) {
  return _then(_UpdateBranchRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,haveEveryProduct: freezed == haveEveryProduct ? _self.haveEveryProduct : haveEveryProduct // ignore: cast_nullable_to_non_nullable
as bool?,excludedProductIds: freezed == excludedProductIds ? _self._excludedProductIds : excludedProductIds // ignore: cast_nullable_to_non_nullable
as Set<String>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchStatus?,
  ));
}


}

// dart format on
