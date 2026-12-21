// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddressRequest {

 String get address; double get longitude; double get latitude; String get name; bool? get isDefault;
/// Create a copy of AddressRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressRequestCopyWith<AddressRequest> get copyWith => _$AddressRequestCopyWithImpl<AddressRequest>(this as AddressRequest, _$identity);

  /// Serializes this AddressRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressRequest&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.name, name) || other.name == name)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,longitude,latitude,name,isDefault);

@override
String toString() {
  return 'AddressRequest(address: $address, longitude: $longitude, latitude: $latitude, name: $name, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class $AddressRequestCopyWith<$Res>  {
  factory $AddressRequestCopyWith(AddressRequest value, $Res Function(AddressRequest) _then) = _$AddressRequestCopyWithImpl;
@useResult
$Res call({
 String address, double longitude, double latitude, String name, bool? isDefault
});




}
/// @nodoc
class _$AddressRequestCopyWithImpl<$Res>
    implements $AddressRequestCopyWith<$Res> {
  _$AddressRequestCopyWithImpl(this._self, this._then);

  final AddressRequest _self;
  final $Res Function(AddressRequest) _then;

/// Create a copy of AddressRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = null,Object? longitude = null,Object? latitude = null,Object? name = null,Object? isDefault = freezed,}) {
  return _then(_self.copyWith(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isDefault: freezed == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddressRequest].
extension AddressRequestPatterns on AddressRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressRequest value)  $default,){
final _that = this;
switch (_that) {
case _AddressRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AddressRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String address,  double longitude,  double latitude,  String name,  bool? isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressRequest() when $default != null:
return $default(_that.address,_that.longitude,_that.latitude,_that.name,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String address,  double longitude,  double latitude,  String name,  bool? isDefault)  $default,) {final _that = this;
switch (_that) {
case _AddressRequest():
return $default(_that.address,_that.longitude,_that.latitude,_that.name,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String address,  double longitude,  double latitude,  String name,  bool? isDefault)?  $default,) {final _that = this;
switch (_that) {
case _AddressRequest() when $default != null:
return $default(_that.address,_that.longitude,_that.latitude,_that.name,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddressRequest implements AddressRequest {
  const _AddressRequest({required this.address, required this.longitude, required this.latitude, required this.name, this.isDefault});
  factory _AddressRequest.fromJson(Map<String, dynamic> json) => _$AddressRequestFromJson(json);

@override final  String address;
@override final  double longitude;
@override final  double latitude;
@override final  String name;
@override final  bool? isDefault;

/// Create a copy of AddressRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressRequestCopyWith<_AddressRequest> get copyWith => __$AddressRequestCopyWithImpl<_AddressRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressRequest&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.name, name) || other.name == name)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,longitude,latitude,name,isDefault);

@override
String toString() {
  return 'AddressRequest(address: $address, longitude: $longitude, latitude: $latitude, name: $name, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$AddressRequestCopyWith<$Res> implements $AddressRequestCopyWith<$Res> {
  factory _$AddressRequestCopyWith(_AddressRequest value, $Res Function(_AddressRequest) _then) = __$AddressRequestCopyWithImpl;
@override @useResult
$Res call({
 String address, double longitude, double latitude, String name, bool? isDefault
});




}
/// @nodoc
class __$AddressRequestCopyWithImpl<$Res>
    implements _$AddressRequestCopyWith<$Res> {
  __$AddressRequestCopyWithImpl(this._self, this._then);

  final _AddressRequest _self;
  final $Res Function(_AddressRequest) _then;

/// Create a copy of AddressRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = null,Object? longitude = null,Object? latitude = null,Object? name = null,Object? isDefault = freezed,}) {
  return _then(_AddressRequest(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isDefault: freezed == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
