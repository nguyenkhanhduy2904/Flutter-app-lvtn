// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'claim_voucher_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClaimVoucherResponse {

 String get voucherName; VoucherType get voucherType;@UtcDateTimeConverter() DateTime get startAt;@UtcDateTimeConverter() DateTime get endAt; String get status; VoucherTarget get voucherTarget;
/// Create a copy of ClaimVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClaimVoucherResponseCopyWith<ClaimVoucherResponse> get copyWith => _$ClaimVoucherResponseCopyWithImpl<ClaimVoucherResponse>(this as ClaimVoucherResponse, _$identity);

  /// Serializes this ClaimVoucherResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimVoucherResponse&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.voucherTarget, voucherTarget) || other.voucherTarget == voucherTarget));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherName,voucherType,startAt,endAt,status,voucherTarget);

@override
String toString() {
  return 'ClaimVoucherResponse(voucherName: $voucherName, voucherType: $voucherType, startAt: $startAt, endAt: $endAt, status: $status, voucherTarget: $voucherTarget)';
}


}

/// @nodoc
abstract mixin class $ClaimVoucherResponseCopyWith<$Res>  {
  factory $ClaimVoucherResponseCopyWith(ClaimVoucherResponse value, $Res Function(ClaimVoucherResponse) _then) = _$ClaimVoucherResponseCopyWithImpl;
@useResult
$Res call({
 String voucherName, VoucherType voucherType,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, String status, VoucherTarget voucherTarget
});




}
/// @nodoc
class _$ClaimVoucherResponseCopyWithImpl<$Res>
    implements $ClaimVoucherResponseCopyWith<$Res> {
  _$ClaimVoucherResponseCopyWithImpl(this._self, this._then);

  final ClaimVoucherResponse _self;
  final $Res Function(ClaimVoucherResponse) _then;

/// Create a copy of ClaimVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherName = null,Object? voucherType = null,Object? startAt = null,Object? endAt = null,Object? status = null,Object? voucherTarget = null,}) {
  return _then(_self.copyWith(
voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as VoucherType,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,voucherTarget: null == voucherTarget ? _self.voucherTarget : voucherTarget // ignore: cast_nullable_to_non_nullable
as VoucherTarget,
  ));
}

}


/// Adds pattern-matching-related methods to [ClaimVoucherResponse].
extension ClaimVoucherResponsePatterns on ClaimVoucherResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClaimVoucherResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClaimVoucherResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClaimVoucherResponse value)  $default,){
final _that = this;
switch (_that) {
case _ClaimVoucherResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClaimVoucherResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ClaimVoucherResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherName,  VoucherType voucherType, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String status,  VoucherTarget voucherTarget)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClaimVoucherResponse() when $default != null:
return $default(_that.voucherName,_that.voucherType,_that.startAt,_that.endAt,_that.status,_that.voucherTarget);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherName,  VoucherType voucherType, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String status,  VoucherTarget voucherTarget)  $default,) {final _that = this;
switch (_that) {
case _ClaimVoucherResponse():
return $default(_that.voucherName,_that.voucherType,_that.startAt,_that.endAt,_that.status,_that.voucherTarget);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherName,  VoucherType voucherType, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String status,  VoucherTarget voucherTarget)?  $default,) {final _that = this;
switch (_that) {
case _ClaimVoucherResponse() when $default != null:
return $default(_that.voucherName,_that.voucherType,_that.startAt,_that.endAt,_that.status,_that.voucherTarget);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClaimVoucherResponse implements ClaimVoucherResponse {
  const _ClaimVoucherResponse({required this.voucherName, required this.voucherType, @UtcDateTimeConverter() required this.startAt, @UtcDateTimeConverter() required this.endAt, required this.status, required this.voucherTarget});
  factory _ClaimVoucherResponse.fromJson(Map<String, dynamic> json) => _$ClaimVoucherResponseFromJson(json);

@override final  String voucherName;
@override final  VoucherType voucherType;
@override@UtcDateTimeConverter() final  DateTime startAt;
@override@UtcDateTimeConverter() final  DateTime endAt;
@override final  String status;
@override final  VoucherTarget voucherTarget;

/// Create a copy of ClaimVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClaimVoucherResponseCopyWith<_ClaimVoucherResponse> get copyWith => __$ClaimVoucherResponseCopyWithImpl<_ClaimVoucherResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClaimVoucherResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClaimVoucherResponse&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.voucherTarget, voucherTarget) || other.voucherTarget == voucherTarget));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherName,voucherType,startAt,endAt,status,voucherTarget);

@override
String toString() {
  return 'ClaimVoucherResponse(voucherName: $voucherName, voucherType: $voucherType, startAt: $startAt, endAt: $endAt, status: $status, voucherTarget: $voucherTarget)';
}


}

/// @nodoc
abstract mixin class _$ClaimVoucherResponseCopyWith<$Res> implements $ClaimVoucherResponseCopyWith<$Res> {
  factory _$ClaimVoucherResponseCopyWith(_ClaimVoucherResponse value, $Res Function(_ClaimVoucherResponse) _then) = __$ClaimVoucherResponseCopyWithImpl;
@override @useResult
$Res call({
 String voucherName, VoucherType voucherType,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, String status, VoucherTarget voucherTarget
});




}
/// @nodoc
class __$ClaimVoucherResponseCopyWithImpl<$Res>
    implements _$ClaimVoucherResponseCopyWith<$Res> {
  __$ClaimVoucherResponseCopyWithImpl(this._self, this._then);

  final _ClaimVoucherResponse _self;
  final $Res Function(_ClaimVoucherResponse) _then;

/// Create a copy of ClaimVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherName = null,Object? voucherType = null,Object? startAt = null,Object? endAt = null,Object? status = null,Object? voucherTarget = null,}) {
  return _then(_ClaimVoucherResponse(
voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as VoucherType,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,voucherTarget: null == voucherTarget ? _self.voucherTarget : voucherTarget // ignore: cast_nullable_to_non_nullable
as VoucherTarget,
  ));
}


}

// dart format on
