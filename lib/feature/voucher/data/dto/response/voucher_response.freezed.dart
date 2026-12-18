// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoucherResponse {

 String get voucherId; String get voucherName; String get voucherCode; String? get description; String get voucherStatus; VoucherType get voucherType; VoucherTarget get voucherTarget;@UtcDateTimeConverter() DateTime get startAt;@UtcDateTimeConverter() DateTime get endAt; String? get userVoucherStatus; String? get userVoucherId;
/// Create a copy of VoucherResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<VoucherResponse> get copyWith => _$VoucherResponseCopyWithImpl<VoucherResponse>(this as VoucherResponse, _$identity);

  /// Serializes this VoucherResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoucherResponse&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.voucherCode, voucherCode) || other.voucherCode == voucherCode)&&(identical(other.description, description) || other.description == description)&&(identical(other.voucherStatus, voucherStatus) || other.voucherStatus == voucherStatus)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.voucherTarget, voucherTarget) || other.voucherTarget == voucherTarget)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.userVoucherStatus, userVoucherStatus) || other.userVoucherStatus == userVoucherStatus)&&(identical(other.userVoucherId, userVoucherId) || other.userVoucherId == userVoucherId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherId,voucherName,voucherCode,description,voucherStatus,voucherType,voucherTarget,startAt,endAt,userVoucherStatus,userVoucherId);

@override
String toString() {
  return 'VoucherResponse(voucherId: $voucherId, voucherName: $voucherName, voucherCode: $voucherCode, description: $description, voucherStatus: $voucherStatus, voucherType: $voucherType, voucherTarget: $voucherTarget, startAt: $startAt, endAt: $endAt, userVoucherStatus: $userVoucherStatus, userVoucherId: $userVoucherId)';
}


}

/// @nodoc
abstract mixin class $VoucherResponseCopyWith<$Res>  {
  factory $VoucherResponseCopyWith(VoucherResponse value, $Res Function(VoucherResponse) _then) = _$VoucherResponseCopyWithImpl;
@useResult
$Res call({
 String voucherId, String voucherName, String voucherCode, String? description, String voucherStatus, VoucherType voucherType, VoucherTarget voucherTarget,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, String? userVoucherStatus, String? userVoucherId
});




}
/// @nodoc
class _$VoucherResponseCopyWithImpl<$Res>
    implements $VoucherResponseCopyWith<$Res> {
  _$VoucherResponseCopyWithImpl(this._self, this._then);

  final VoucherResponse _self;
  final $Res Function(VoucherResponse) _then;

/// Create a copy of VoucherResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherId = null,Object? voucherName = null,Object? voucherCode = null,Object? description = freezed,Object? voucherStatus = null,Object? voucherType = null,Object? voucherTarget = null,Object? startAt = null,Object? endAt = null,Object? userVoucherStatus = freezed,Object? userVoucherId = freezed,}) {
  return _then(_self.copyWith(
voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as String,voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,voucherCode: null == voucherCode ? _self.voucherCode : voucherCode // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,voucherStatus: null == voucherStatus ? _self.voucherStatus : voucherStatus // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as VoucherType,voucherTarget: null == voucherTarget ? _self.voucherTarget : voucherTarget // ignore: cast_nullable_to_non_nullable
as VoucherTarget,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,userVoucherStatus: freezed == userVoucherStatus ? _self.userVoucherStatus : userVoucherStatus // ignore: cast_nullable_to_non_nullable
as String?,userVoucherId: freezed == userVoucherId ? _self.userVoucherId : userVoucherId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VoucherResponse].
extension VoucherResponsePatterns on VoucherResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoucherResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoucherResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoucherResponse value)  $default,){
final _that = this;
switch (_that) {
case _VoucherResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoucherResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VoucherResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherId,  String voucherName,  String voucherCode,  String? description,  String voucherStatus,  VoucherType voucherType,  VoucherTarget voucherTarget, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String? userVoucherStatus,  String? userVoucherId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoucherResponse() when $default != null:
return $default(_that.voucherId,_that.voucherName,_that.voucherCode,_that.description,_that.voucherStatus,_that.voucherType,_that.voucherTarget,_that.startAt,_that.endAt,_that.userVoucherStatus,_that.userVoucherId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherId,  String voucherName,  String voucherCode,  String? description,  String voucherStatus,  VoucherType voucherType,  VoucherTarget voucherTarget, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String? userVoucherStatus,  String? userVoucherId)  $default,) {final _that = this;
switch (_that) {
case _VoucherResponse():
return $default(_that.voucherId,_that.voucherName,_that.voucherCode,_that.description,_that.voucherStatus,_that.voucherType,_that.voucherTarget,_that.startAt,_that.endAt,_that.userVoucherStatus,_that.userVoucherId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherId,  String voucherName,  String voucherCode,  String? description,  String voucherStatus,  VoucherType voucherType,  VoucherTarget voucherTarget, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String? userVoucherStatus,  String? userVoucherId)?  $default,) {final _that = this;
switch (_that) {
case _VoucherResponse() when $default != null:
return $default(_that.voucherId,_that.voucherName,_that.voucherCode,_that.description,_that.voucherStatus,_that.voucherType,_that.voucherTarget,_that.startAt,_that.endAt,_that.userVoucherStatus,_that.userVoucherId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VoucherResponse implements VoucherResponse {
  const _VoucherResponse({required this.voucherId, required this.voucherName, required this.voucherCode, this.description, required this.voucherStatus, required this.voucherType, required this.voucherTarget, @UtcDateTimeConverter() required this.startAt, @UtcDateTimeConverter() required this.endAt, required this.userVoucherStatus, required this.userVoucherId});
  factory _VoucherResponse.fromJson(Map<String, dynamic> json) => _$VoucherResponseFromJson(json);

@override final  String voucherId;
@override final  String voucherName;
@override final  String voucherCode;
@override final  String? description;
@override final  String voucherStatus;
@override final  VoucherType voucherType;
@override final  VoucherTarget voucherTarget;
@override@UtcDateTimeConverter() final  DateTime startAt;
@override@UtcDateTimeConverter() final  DateTime endAt;
@override final  String? userVoucherStatus;
@override final  String? userVoucherId;

/// Create a copy of VoucherResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoucherResponseCopyWith<_VoucherResponse> get copyWith => __$VoucherResponseCopyWithImpl<_VoucherResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VoucherResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoucherResponse&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.voucherCode, voucherCode) || other.voucherCode == voucherCode)&&(identical(other.description, description) || other.description == description)&&(identical(other.voucherStatus, voucherStatus) || other.voucherStatus == voucherStatus)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.voucherTarget, voucherTarget) || other.voucherTarget == voucherTarget)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.userVoucherStatus, userVoucherStatus) || other.userVoucherStatus == userVoucherStatus)&&(identical(other.userVoucherId, userVoucherId) || other.userVoucherId == userVoucherId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherId,voucherName,voucherCode,description,voucherStatus,voucherType,voucherTarget,startAt,endAt,userVoucherStatus,userVoucherId);

@override
String toString() {
  return 'VoucherResponse(voucherId: $voucherId, voucherName: $voucherName, voucherCode: $voucherCode, description: $description, voucherStatus: $voucherStatus, voucherType: $voucherType, voucherTarget: $voucherTarget, startAt: $startAt, endAt: $endAt, userVoucherStatus: $userVoucherStatus, userVoucherId: $userVoucherId)';
}


}

/// @nodoc
abstract mixin class _$VoucherResponseCopyWith<$Res> implements $VoucherResponseCopyWith<$Res> {
  factory _$VoucherResponseCopyWith(_VoucherResponse value, $Res Function(_VoucherResponse) _then) = __$VoucherResponseCopyWithImpl;
@override @useResult
$Res call({
 String voucherId, String voucherName, String voucherCode, String? description, String voucherStatus, VoucherType voucherType, VoucherTarget voucherTarget,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, String? userVoucherStatus, String? userVoucherId
});




}
/// @nodoc
class __$VoucherResponseCopyWithImpl<$Res>
    implements _$VoucherResponseCopyWith<$Res> {
  __$VoucherResponseCopyWithImpl(this._self, this._then);

  final _VoucherResponse _self;
  final $Res Function(_VoucherResponse) _then;

/// Create a copy of VoucherResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherId = null,Object? voucherName = null,Object? voucherCode = null,Object? description = freezed,Object? voucherStatus = null,Object? voucherType = null,Object? voucherTarget = null,Object? startAt = null,Object? endAt = null,Object? userVoucherStatus = freezed,Object? userVoucherId = freezed,}) {
  return _then(_VoucherResponse(
voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as String,voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,voucherCode: null == voucherCode ? _self.voucherCode : voucherCode // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,voucherStatus: null == voucherStatus ? _self.voucherStatus : voucherStatus // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as VoucherType,voucherTarget: null == voucherTarget ? _self.voucherTarget : voucherTarget // ignore: cast_nullable_to_non_nullable
as VoucherTarget,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,userVoucherStatus: freezed == userVoucherStatus ? _self.userVoucherStatus : userVoucherStatus // ignore: cast_nullable_to_non_nullable
as String?,userVoucherId: freezed == userVoucherId ? _self.userVoucherId : userVoucherId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
