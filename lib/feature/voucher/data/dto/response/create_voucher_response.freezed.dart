// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_voucher_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateVoucherResponse {

 String get voucherId; String get voucherCode; String get voucherName; String? get desc; VoucherType get type; VoucherTarget get target;@UtcDateTimeConverter() DateTime get startAt;@UtcDateTimeConverter() DateTime get endAt; String get status;
/// Create a copy of CreateVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateVoucherResponseCopyWith<CreateVoucherResponse> get copyWith => _$CreateVoucherResponseCopyWithImpl<CreateVoucherResponse>(this as CreateVoucherResponse, _$identity);

  /// Serializes this CreateVoucherResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateVoucherResponse&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.voucherCode, voucherCode) || other.voucherCode == voucherCode)&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.type, type) || other.type == type)&&(identical(other.target, target) || other.target == target)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherId,voucherCode,voucherName,desc,type,target,startAt,endAt,status);

@override
String toString() {
  return 'CreateVoucherResponse(voucherId: $voucherId, voucherCode: $voucherCode, voucherName: $voucherName, desc: $desc, type: $type, target: $target, startAt: $startAt, endAt: $endAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $CreateVoucherResponseCopyWith<$Res>  {
  factory $CreateVoucherResponseCopyWith(CreateVoucherResponse value, $Res Function(CreateVoucherResponse) _then) = _$CreateVoucherResponseCopyWithImpl;
@useResult
$Res call({
 String voucherId, String voucherCode, String voucherName, String? desc, VoucherType type, VoucherTarget target,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, String status
});




}
/// @nodoc
class _$CreateVoucherResponseCopyWithImpl<$Res>
    implements $CreateVoucherResponseCopyWith<$Res> {
  _$CreateVoucherResponseCopyWithImpl(this._self, this._then);

  final CreateVoucherResponse _self;
  final $Res Function(CreateVoucherResponse) _then;

/// Create a copy of CreateVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherId = null,Object? voucherCode = null,Object? voucherName = null,Object? desc = freezed,Object? type = null,Object? target = null,Object? startAt = null,Object? endAt = null,Object? status = null,}) {
  return _then(_self.copyWith(
voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as String,voucherCode: null == voucherCode ? _self.voucherCode : voucherCode // ignore: cast_nullable_to_non_nullable
as String,voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VoucherType,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as VoucherTarget,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateVoucherResponse].
extension CreateVoucherResponsePatterns on CreateVoucherResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateVoucherResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateVoucherResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateVoucherResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateVoucherResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherId,  String voucherCode,  String voucherName,  String? desc,  VoucherType type,  VoucherTarget target, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateVoucherResponse() when $default != null:
return $default(_that.voucherId,_that.voucherCode,_that.voucherName,_that.desc,_that.type,_that.target,_that.startAt,_that.endAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherId,  String voucherCode,  String voucherName,  String? desc,  VoucherType type,  VoucherTarget target, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String status)  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherResponse():
return $default(_that.voucherId,_that.voucherCode,_that.voucherName,_that.desc,_that.type,_that.target,_that.startAt,_that.endAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherId,  String voucherCode,  String voucherName,  String? desc,  VoucherType type,  VoucherTarget target, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  String status)?  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherResponse() when $default != null:
return $default(_that.voucherId,_that.voucherCode,_that.voucherName,_that.desc,_that.type,_that.target,_that.startAt,_that.endAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateVoucherResponse implements CreateVoucherResponse {
  const _CreateVoucherResponse({required this.voucherId, required this.voucherCode, required this.voucherName, this.desc, required this.type, required this.target, @UtcDateTimeConverter() required this.startAt, @UtcDateTimeConverter() required this.endAt, required this.status});
  factory _CreateVoucherResponse.fromJson(Map<String, dynamic> json) => _$CreateVoucherResponseFromJson(json);

@override final  String voucherId;
@override final  String voucherCode;
@override final  String voucherName;
@override final  String? desc;
@override final  VoucherType type;
@override final  VoucherTarget target;
@override@UtcDateTimeConverter() final  DateTime startAt;
@override@UtcDateTimeConverter() final  DateTime endAt;
@override final  String status;

/// Create a copy of CreateVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateVoucherResponseCopyWith<_CreateVoucherResponse> get copyWith => __$CreateVoucherResponseCopyWithImpl<_CreateVoucherResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateVoucherResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateVoucherResponse&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.voucherCode, voucherCode) || other.voucherCode == voucherCode)&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.type, type) || other.type == type)&&(identical(other.target, target) || other.target == target)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherId,voucherCode,voucherName,desc,type,target,startAt,endAt,status);

@override
String toString() {
  return 'CreateVoucherResponse(voucherId: $voucherId, voucherCode: $voucherCode, voucherName: $voucherName, desc: $desc, type: $type, target: $target, startAt: $startAt, endAt: $endAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$CreateVoucherResponseCopyWith<$Res> implements $CreateVoucherResponseCopyWith<$Res> {
  factory _$CreateVoucherResponseCopyWith(_CreateVoucherResponse value, $Res Function(_CreateVoucherResponse) _then) = __$CreateVoucherResponseCopyWithImpl;
@override @useResult
$Res call({
 String voucherId, String voucherCode, String voucherName, String? desc, VoucherType type, VoucherTarget target,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, String status
});




}
/// @nodoc
class __$CreateVoucherResponseCopyWithImpl<$Res>
    implements _$CreateVoucherResponseCopyWith<$Res> {
  __$CreateVoucherResponseCopyWithImpl(this._self, this._then);

  final _CreateVoucherResponse _self;
  final $Res Function(_CreateVoucherResponse) _then;

/// Create a copy of CreateVoucherResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherId = null,Object? voucherCode = null,Object? voucherName = null,Object? desc = freezed,Object? type = null,Object? target = null,Object? startAt = null,Object? endAt = null,Object? status = null,}) {
  return _then(_CreateVoucherResponse(
voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as String,voucherCode: null == voucherCode ? _self.voucherCode : voucherCode // ignore: cast_nullable_to_non_nullable
as String,voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VoucherType,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as VoucherTarget,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
