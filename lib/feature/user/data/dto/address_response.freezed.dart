// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddressResponse {

 String get id; String get name; String get address; bool get isDefault;@DecimalConverter() Decimal get longitude;@DecimalConverter() Decimal get latitude;
/// Create a copy of AddressResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressResponseCopyWith<AddressResponse> get copyWith => _$AddressResponseCopyWithImpl<AddressResponse>(this as AddressResponse, _$identity);

  /// Serializes this AddressResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,address,isDefault,longitude,latitude);

@override
String toString() {
  return 'AddressResponse(id: $id, name: $name, address: $address, isDefault: $isDefault, longitude: $longitude, latitude: $latitude)';
}


}

/// @nodoc
abstract mixin class $AddressResponseCopyWith<$Res>  {
  factory $AddressResponseCopyWith(AddressResponse value, $Res Function(AddressResponse) _then) = _$AddressResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name, String address, bool isDefault,@DecimalConverter() Decimal longitude,@DecimalConverter() Decimal latitude
});




}
/// @nodoc
class _$AddressResponseCopyWithImpl<$Res>
    implements $AddressResponseCopyWith<$Res> {
  _$AddressResponseCopyWithImpl(this._self, this._then);

  final AddressResponse _self;
  final $Res Function(AddressResponse) _then;

/// Create a copy of AddressResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? address = null,Object? isDefault = null,Object? longitude = null,Object? latitude = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as Decimal,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [AddressResponse].
extension AddressResponsePatterns on AddressResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressResponse value)  $default,){
final _that = this;
switch (_that) {
case _AddressResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AddressResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String address,  bool isDefault, @DecimalConverter()  Decimal longitude, @DecimalConverter()  Decimal latitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressResponse() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.isDefault,_that.longitude,_that.latitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String address,  bool isDefault, @DecimalConverter()  Decimal longitude, @DecimalConverter()  Decimal latitude)  $default,) {final _that = this;
switch (_that) {
case _AddressResponse():
return $default(_that.id,_that.name,_that.address,_that.isDefault,_that.longitude,_that.latitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String address,  bool isDefault, @DecimalConverter()  Decimal longitude, @DecimalConverter()  Decimal latitude)?  $default,) {final _that = this;
switch (_that) {
case _AddressResponse() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.isDefault,_that.longitude,_that.latitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddressResponse implements AddressResponse {
  const _AddressResponse({required this.id, required this.name, required this.address, required this.isDefault, @DecimalConverter() required this.longitude, @DecimalConverter() required this.latitude});
  factory _AddressResponse.fromJson(Map<String, dynamic> json) => _$AddressResponseFromJson(json);

@override final  String id;
@override final  String name;
@override final  String address;
@override final  bool isDefault;
@override@DecimalConverter() final  Decimal longitude;
@override@DecimalConverter() final  Decimal latitude;

/// Create a copy of AddressResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressResponseCopyWith<_AddressResponse> get copyWith => __$AddressResponseCopyWithImpl<_AddressResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,address,isDefault,longitude,latitude);

@override
String toString() {
  return 'AddressResponse(id: $id, name: $name, address: $address, isDefault: $isDefault, longitude: $longitude, latitude: $latitude)';
}


}

/// @nodoc
abstract mixin class _$AddressResponseCopyWith<$Res> implements $AddressResponseCopyWith<$Res> {
  factory _$AddressResponseCopyWith(_AddressResponse value, $Res Function(_AddressResponse) _then) = __$AddressResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String address, bool isDefault,@DecimalConverter() Decimal longitude,@DecimalConverter() Decimal latitude
});




}
/// @nodoc
class __$AddressResponseCopyWithImpl<$Res>
    implements _$AddressResponseCopyWith<$Res> {
  __$AddressResponseCopyWithImpl(this._self, this._then);

  final _AddressResponse _self;
  final $Res Function(_AddressResponse) _then;

/// Create a copy of AddressResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? address = null,Object? isDefault = null,Object? longitude = null,Object? latitude = null,}) {
  return _then(_AddressResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as Decimal,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}

// dart format on
