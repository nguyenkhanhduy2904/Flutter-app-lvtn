// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_info_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserInfoResponse {

 String get id; String get displayName; String get role; String get status; String? get phone; GenderEnum? get gender; String? get avatarUrl; List<AddressResponse> get addresses; bool get isVerify;
/// Create a copy of UserInfoResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<UserInfoResponse> get copyWith => _$UserInfoResponseCopyWithImpl<UserInfoResponse>(this as UserInfoResponse, _$identity);

  /// Serializes this UserInfoResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserInfoResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&const DeepCollectionEquality().equals(other.addresses, addresses)&&(identical(other.isVerify, isVerify) || other.isVerify == isVerify));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,role,status,phone,gender,avatarUrl,const DeepCollectionEquality().hash(addresses),isVerify);

@override
String toString() {
  return 'UserInfoResponse(id: $id, displayName: $displayName, role: $role, status: $status, phone: $phone, gender: $gender, avatarUrl: $avatarUrl, addresses: $addresses, isVerify: $isVerify)';
}


}

/// @nodoc
abstract mixin class $UserInfoResponseCopyWith<$Res>  {
  factory $UserInfoResponseCopyWith(UserInfoResponse value, $Res Function(UserInfoResponse) _then) = _$UserInfoResponseCopyWithImpl;
@useResult
$Res call({
 String id, String displayName, String role, String status, String? phone, GenderEnum? gender, String? avatarUrl, List<AddressResponse> addresses, bool isVerify
});




}
/// @nodoc
class _$UserInfoResponseCopyWithImpl<$Res>
    implements $UserInfoResponseCopyWith<$Res> {
  _$UserInfoResponseCopyWithImpl(this._self, this._then);

  final UserInfoResponse _self;
  final $Res Function(UserInfoResponse) _then;

/// Create a copy of UserInfoResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = null,Object? role = null,Object? status = null,Object? phone = freezed,Object? gender = freezed,Object? avatarUrl = freezed,Object? addresses = null,Object? isVerify = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as GenderEnum?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,addresses: null == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<AddressResponse>,isVerify: null == isVerify ? _self.isVerify : isVerify // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserInfoResponse].
extension UserInfoResponsePatterns on UserInfoResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserInfoResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserInfoResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserInfoResponse value)  $default,){
final _that = this;
switch (_that) {
case _UserInfoResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserInfoResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UserInfoResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String displayName,  String role,  String status,  String? phone,  GenderEnum? gender,  String? avatarUrl,  List<AddressResponse> addresses,  bool isVerify)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserInfoResponse() when $default != null:
return $default(_that.id,_that.displayName,_that.role,_that.status,_that.phone,_that.gender,_that.avatarUrl,_that.addresses,_that.isVerify);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String displayName,  String role,  String status,  String? phone,  GenderEnum? gender,  String? avatarUrl,  List<AddressResponse> addresses,  bool isVerify)  $default,) {final _that = this;
switch (_that) {
case _UserInfoResponse():
return $default(_that.id,_that.displayName,_that.role,_that.status,_that.phone,_that.gender,_that.avatarUrl,_that.addresses,_that.isVerify);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String displayName,  String role,  String status,  String? phone,  GenderEnum? gender,  String? avatarUrl,  List<AddressResponse> addresses,  bool isVerify)?  $default,) {final _that = this;
switch (_that) {
case _UserInfoResponse() when $default != null:
return $default(_that.id,_that.displayName,_that.role,_that.status,_that.phone,_that.gender,_that.avatarUrl,_that.addresses,_that.isVerify);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserInfoResponse implements UserInfoResponse {
  const _UserInfoResponse({required this.id, required this.displayName, required this.role, required this.status, this.phone, this.gender, this.avatarUrl, final  List<AddressResponse> addresses = const [], required this.isVerify}): _addresses = addresses;
  factory _UserInfoResponse.fromJson(Map<String, dynamic> json) => _$UserInfoResponseFromJson(json);

@override final  String id;
@override final  String displayName;
@override final  String role;
@override final  String status;
@override final  String? phone;
@override final  GenderEnum? gender;
@override final  String? avatarUrl;
 final  List<AddressResponse> _addresses;
@override@JsonKey() List<AddressResponse> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}

@override final  bool isVerify;

/// Create a copy of UserInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserInfoResponseCopyWith<_UserInfoResponse> get copyWith => __$UserInfoResponseCopyWithImpl<_UserInfoResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserInfoResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserInfoResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&const DeepCollectionEquality().equals(other._addresses, _addresses)&&(identical(other.isVerify, isVerify) || other.isVerify == isVerify));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,role,status,phone,gender,avatarUrl,const DeepCollectionEquality().hash(_addresses),isVerify);

@override
String toString() {
  return 'UserInfoResponse(id: $id, displayName: $displayName, role: $role, status: $status, phone: $phone, gender: $gender, avatarUrl: $avatarUrl, addresses: $addresses, isVerify: $isVerify)';
}


}

/// @nodoc
abstract mixin class _$UserInfoResponseCopyWith<$Res> implements $UserInfoResponseCopyWith<$Res> {
  factory _$UserInfoResponseCopyWith(_UserInfoResponse value, $Res Function(_UserInfoResponse) _then) = __$UserInfoResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String displayName, String role, String status, String? phone, GenderEnum? gender, String? avatarUrl, List<AddressResponse> addresses, bool isVerify
});




}
/// @nodoc
class __$UserInfoResponseCopyWithImpl<$Res>
    implements _$UserInfoResponseCopyWith<$Res> {
  __$UserInfoResponseCopyWithImpl(this._self, this._then);

  final _UserInfoResponse _self;
  final $Res Function(_UserInfoResponse) _then;

/// Create a copy of UserInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = null,Object? role = null,Object? status = null,Object? phone = freezed,Object? gender = freezed,Object? avatarUrl = freezed,Object? addresses = null,Object? isVerify = null,}) {
  return _then(_UserInfoResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as GenderEnum?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,addresses: null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<AddressResponse>,isVerify: null == isVerify ? _self.isVerify : isVerify // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
