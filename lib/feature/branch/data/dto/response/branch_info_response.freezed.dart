// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_info_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BranchInfoResponse {

 String get id; String get name; String get address; double get longitude; double get latitude; BranchStatus get status;
/// Create a copy of BranchInfoResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<BranchInfoResponse> get copyWith => _$BranchInfoResponseCopyWithImpl<BranchInfoResponse>(this as BranchInfoResponse, _$identity);

  /// Serializes this BranchInfoResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchInfoResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,address,longitude,latitude,status);

@override
String toString() {
  return 'BranchInfoResponse(id: $id, name: $name, address: $address, longitude: $longitude, latitude: $latitude, status: $status)';
}


}

/// @nodoc
abstract mixin class $BranchInfoResponseCopyWith<$Res>  {
  factory $BranchInfoResponseCopyWith(BranchInfoResponse value, $Res Function(BranchInfoResponse) _then) = _$BranchInfoResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name, String address, double longitude, double latitude, BranchStatus status
});




}
/// @nodoc
class _$BranchInfoResponseCopyWithImpl<$Res>
    implements $BranchInfoResponseCopyWith<$Res> {
  _$BranchInfoResponseCopyWithImpl(this._self, this._then);

  final BranchInfoResponse _self;
  final $Res Function(BranchInfoResponse) _then;

/// Create a copy of BranchInfoResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? address = null,Object? longitude = null,Object? latitude = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [BranchInfoResponse].
extension BranchInfoResponsePatterns on BranchInfoResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchInfoResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchInfoResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchInfoResponse value)  $default,){
final _that = this;
switch (_that) {
case _BranchInfoResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchInfoResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BranchInfoResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String address,  double longitude,  double latitude,  BranchStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchInfoResponse() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.longitude,_that.latitude,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String address,  double longitude,  double latitude,  BranchStatus status)  $default,) {final _that = this;
switch (_that) {
case _BranchInfoResponse():
return $default(_that.id,_that.name,_that.address,_that.longitude,_that.latitude,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String address,  double longitude,  double latitude,  BranchStatus status)?  $default,) {final _that = this;
switch (_that) {
case _BranchInfoResponse() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.longitude,_that.latitude,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BranchInfoResponse implements BranchInfoResponse {
  const _BranchInfoResponse({required this.id, required this.name, required this.address, required this.longitude, required this.latitude, required this.status});
  factory _BranchInfoResponse.fromJson(Map<String, dynamic> json) => _$BranchInfoResponseFromJson(json);

@override final  String id;
@override final  String name;
@override final  String address;
@override final  double longitude;
@override final  double latitude;
@override final  BranchStatus status;

/// Create a copy of BranchInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchInfoResponseCopyWith<_BranchInfoResponse> get copyWith => __$BranchInfoResponseCopyWithImpl<_BranchInfoResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BranchInfoResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchInfoResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,address,longitude,latitude,status);

@override
String toString() {
  return 'BranchInfoResponse(id: $id, name: $name, address: $address, longitude: $longitude, latitude: $latitude, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BranchInfoResponseCopyWith<$Res> implements $BranchInfoResponseCopyWith<$Res> {
  factory _$BranchInfoResponseCopyWith(_BranchInfoResponse value, $Res Function(_BranchInfoResponse) _then) = __$BranchInfoResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String address, double longitude, double latitude, BranchStatus status
});




}
/// @nodoc
class __$BranchInfoResponseCopyWithImpl<$Res>
    implements _$BranchInfoResponseCopyWith<$Res> {
  __$BranchInfoResponseCopyWithImpl(this._self, this._then);

  final _BranchInfoResponse _self;
  final $Res Function(_BranchInfoResponse) _then;

/// Create a copy of BranchInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? address = null,Object? longitude = null,Object? latitude = null,Object? status = null,}) {
  return _then(_BranchInfoResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchStatus,
  ));
}


}

// dart format on
