// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_voucher_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateVoucherRequest {

 String get voucherName; VoucherType get voucherType; VoucherTarget get voucherTarget; String? get description; String get code;@UtcDateTimeConverter() DateTime get startAt;@UtcDateTimeConverter() DateTime get endAt; int? get maxClaim; Map<String, Object> get params;
/// Create a copy of CreateVoucherRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateVoucherRequestCopyWith<CreateVoucherRequest> get copyWith => _$CreateVoucherRequestCopyWithImpl<CreateVoucherRequest>(this as CreateVoucherRequest, _$identity);

  /// Serializes this CreateVoucherRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateVoucherRequest&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.voucherTarget, voucherTarget) || other.voucherTarget == voucherTarget)&&(identical(other.description, description) || other.description == description)&&(identical(other.code, code) || other.code == code)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.maxClaim, maxClaim) || other.maxClaim == maxClaim)&&const DeepCollectionEquality().equals(other.params, params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherName,voucherType,voucherTarget,description,code,startAt,endAt,maxClaim,const DeepCollectionEquality().hash(params));

@override
String toString() {
  return 'CreateVoucherRequest(voucherName: $voucherName, voucherType: $voucherType, voucherTarget: $voucherTarget, description: $description, code: $code, startAt: $startAt, endAt: $endAt, maxClaim: $maxClaim, params: $params)';
}


}

/// @nodoc
abstract mixin class $CreateVoucherRequestCopyWith<$Res>  {
  factory $CreateVoucherRequestCopyWith(CreateVoucherRequest value, $Res Function(CreateVoucherRequest) _then) = _$CreateVoucherRequestCopyWithImpl;
@useResult
$Res call({
 String voucherName, VoucherType voucherType, VoucherTarget voucherTarget, String? description, String code,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, int? maxClaim, Map<String, Object> params
});




}
/// @nodoc
class _$CreateVoucherRequestCopyWithImpl<$Res>
    implements $CreateVoucherRequestCopyWith<$Res> {
  _$CreateVoucherRequestCopyWithImpl(this._self, this._then);

  final CreateVoucherRequest _self;
  final $Res Function(CreateVoucherRequest) _then;

/// Create a copy of CreateVoucherRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherName = null,Object? voucherType = null,Object? voucherTarget = null,Object? description = freezed,Object? code = null,Object? startAt = null,Object? endAt = null,Object? maxClaim = freezed,Object? params = null,}) {
  return _then(_self.copyWith(
voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as VoucherType,voucherTarget: null == voucherTarget ? _self.voucherTarget : voucherTarget // ignore: cast_nullable_to_non_nullable
as VoucherTarget,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxClaim: freezed == maxClaim ? _self.maxClaim : maxClaim // ignore: cast_nullable_to_non_nullable
as int?,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, Object>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateVoucherRequest].
extension CreateVoucherRequestPatterns on CreateVoucherRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateVoucherRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateVoucherRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateVoucherRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateVoucherRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherName,  VoucherType voucherType,  VoucherTarget voucherTarget,  String? description,  String code, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  int? maxClaim,  Map<String, Object> params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateVoucherRequest() when $default != null:
return $default(_that.voucherName,_that.voucherType,_that.voucherTarget,_that.description,_that.code,_that.startAt,_that.endAt,_that.maxClaim,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherName,  VoucherType voucherType,  VoucherTarget voucherTarget,  String? description,  String code, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  int? maxClaim,  Map<String, Object> params)  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherRequest():
return $default(_that.voucherName,_that.voucherType,_that.voucherTarget,_that.description,_that.code,_that.startAt,_that.endAt,_that.maxClaim,_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherName,  VoucherType voucherType,  VoucherTarget voucherTarget,  String? description,  String code, @UtcDateTimeConverter()  DateTime startAt, @UtcDateTimeConverter()  DateTime endAt,  int? maxClaim,  Map<String, Object> params)?  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherRequest() when $default != null:
return $default(_that.voucherName,_that.voucherType,_that.voucherTarget,_that.description,_that.code,_that.startAt,_that.endAt,_that.maxClaim,_that.params);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateVoucherRequest implements CreateVoucherRequest {
  const _CreateVoucherRequest({required this.voucherName, required this.voucherType, required this.voucherTarget, this.description, required this.code, @UtcDateTimeConverter() required this.startAt, @UtcDateTimeConverter() required this.endAt, this.maxClaim, required final  Map<String, Object> params}): _params = params;
  factory _CreateVoucherRequest.fromJson(Map<String, dynamic> json) => _$CreateVoucherRequestFromJson(json);

@override final  String voucherName;
@override final  VoucherType voucherType;
@override final  VoucherTarget voucherTarget;
@override final  String? description;
@override final  String code;
@override@UtcDateTimeConverter() final  DateTime startAt;
@override@UtcDateTimeConverter() final  DateTime endAt;
@override final  int? maxClaim;
 final  Map<String, Object> _params;
@override Map<String, Object> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of CreateVoucherRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateVoucherRequestCopyWith<_CreateVoucherRequest> get copyWith => __$CreateVoucherRequestCopyWithImpl<_CreateVoucherRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateVoucherRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateVoucherRequest&&(identical(other.voucherName, voucherName) || other.voucherName == voucherName)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.voucherTarget, voucherTarget) || other.voucherTarget == voucherTarget)&&(identical(other.description, description) || other.description == description)&&(identical(other.code, code) || other.code == code)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.maxClaim, maxClaim) || other.maxClaim == maxClaim)&&const DeepCollectionEquality().equals(other._params, _params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucherName,voucherType,voucherTarget,description,code,startAt,endAt,maxClaim,const DeepCollectionEquality().hash(_params));

@override
String toString() {
  return 'CreateVoucherRequest(voucherName: $voucherName, voucherType: $voucherType, voucherTarget: $voucherTarget, description: $description, code: $code, startAt: $startAt, endAt: $endAt, maxClaim: $maxClaim, params: $params)';
}


}

/// @nodoc
abstract mixin class _$CreateVoucherRequestCopyWith<$Res> implements $CreateVoucherRequestCopyWith<$Res> {
  factory _$CreateVoucherRequestCopyWith(_CreateVoucherRequest value, $Res Function(_CreateVoucherRequest) _then) = __$CreateVoucherRequestCopyWithImpl;
@override @useResult
$Res call({
 String voucherName, VoucherType voucherType, VoucherTarget voucherTarget, String? description, String code,@UtcDateTimeConverter() DateTime startAt,@UtcDateTimeConverter() DateTime endAt, int? maxClaim, Map<String, Object> params
});




}
/// @nodoc
class __$CreateVoucherRequestCopyWithImpl<$Res>
    implements _$CreateVoucherRequestCopyWith<$Res> {
  __$CreateVoucherRequestCopyWithImpl(this._self, this._then);

  final _CreateVoucherRequest _self;
  final $Res Function(_CreateVoucherRequest) _then;

/// Create a copy of CreateVoucherRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherName = null,Object? voucherType = null,Object? voucherTarget = null,Object? description = freezed,Object? code = null,Object? startAt = null,Object? endAt = null,Object? maxClaim = freezed,Object? params = null,}) {
  return _then(_CreateVoucherRequest(
voucherName: null == voucherName ? _self.voucherName : voucherName // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as VoucherType,voucherTarget: null == voucherTarget ? _self.voucherTarget : voucherTarget // ignore: cast_nullable_to_non_nullable
as VoucherTarget,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,maxClaim: freezed == maxClaim ? _self.maxClaim : maxClaim // ignore: cast_nullable_to_non_nullable
as int?,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, Object>,
  ));
}


}

// dart format on
