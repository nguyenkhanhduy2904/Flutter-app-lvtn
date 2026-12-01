// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preview_voucher_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PreviewVoucherDto {

 String get userVoucherId; String get name; String? get desc; VoucherType get type;// temp, might change later
 VoucherApplyStatus get status;@DecimalConverter() Decimal get totalDiscountAmount;@DecimalMapConverter() Map<String, Decimal> get discountAmountByLineId;// lineId -> discountAmount
 VoucherRejectReason get rejectReason; String? get message;
/// Create a copy of PreviewVoucherDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreviewVoucherDtoCopyWith<PreviewVoucherDto> get copyWith => _$PreviewVoucherDtoCopyWithImpl<PreviewVoucherDto>(this as PreviewVoucherDto, _$identity);

  /// Serializes this PreviewVoucherDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreviewVoucherDto&&(identical(other.userVoucherId, userVoucherId) || other.userVoucherId == userVoucherId)&&(identical(other.name, name) || other.name == name)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalDiscountAmount, totalDiscountAmount) || other.totalDiscountAmount == totalDiscountAmount)&&const DeepCollectionEquality().equals(other.discountAmountByLineId, discountAmountByLineId)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userVoucherId,name,desc,type,status,totalDiscountAmount,const DeepCollectionEquality().hash(discountAmountByLineId),rejectReason,message);

@override
String toString() {
  return 'PreviewVoucherDto(userVoucherId: $userVoucherId, name: $name, desc: $desc, type: $type, status: $status, totalDiscountAmount: $totalDiscountAmount, discountAmountByLineId: $discountAmountByLineId, rejectReason: $rejectReason, message: $message)';
}


}

/// @nodoc
abstract mixin class $PreviewVoucherDtoCopyWith<$Res>  {
  factory $PreviewVoucherDtoCopyWith(PreviewVoucherDto value, $Res Function(PreviewVoucherDto) _then) = _$PreviewVoucherDtoCopyWithImpl;
@useResult
$Res call({
 String userVoucherId, String name, String? desc, VoucherType type, VoucherApplyStatus status,@DecimalConverter() Decimal totalDiscountAmount,@DecimalMapConverter() Map<String, Decimal> discountAmountByLineId, VoucherRejectReason rejectReason, String? message
});




}
/// @nodoc
class _$PreviewVoucherDtoCopyWithImpl<$Res>
    implements $PreviewVoucherDtoCopyWith<$Res> {
  _$PreviewVoucherDtoCopyWithImpl(this._self, this._then);

  final PreviewVoucherDto _self;
  final $Res Function(PreviewVoucherDto) _then;

/// Create a copy of PreviewVoucherDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userVoucherId = null,Object? name = null,Object? desc = freezed,Object? type = null,Object? status = null,Object? totalDiscountAmount = null,Object? discountAmountByLineId = null,Object? rejectReason = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
userVoucherId: null == userVoucherId ? _self.userVoucherId : userVoucherId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VoucherType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VoucherApplyStatus,totalDiscountAmount: null == totalDiscountAmount ? _self.totalDiscountAmount : totalDiscountAmount // ignore: cast_nullable_to_non_nullable
as Decimal,discountAmountByLineId: null == discountAmountByLineId ? _self.discountAmountByLineId : discountAmountByLineId // ignore: cast_nullable_to_non_nullable
as Map<String, Decimal>,rejectReason: null == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as VoucherRejectReason,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PreviewVoucherDto].
extension PreviewVoucherDtoPatterns on PreviewVoucherDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreviewVoucherDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreviewVoucherDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreviewVoucherDto value)  $default,){
final _that = this;
switch (_that) {
case _PreviewVoucherDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreviewVoucherDto value)?  $default,){
final _that = this;
switch (_that) {
case _PreviewVoucherDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userVoucherId,  String name,  String? desc,  VoucherType type,  VoucherApplyStatus status, @DecimalConverter()  Decimal totalDiscountAmount, @DecimalMapConverter()  Map<String, Decimal> discountAmountByLineId,  VoucherRejectReason rejectReason,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreviewVoucherDto() when $default != null:
return $default(_that.userVoucherId,_that.name,_that.desc,_that.type,_that.status,_that.totalDiscountAmount,_that.discountAmountByLineId,_that.rejectReason,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userVoucherId,  String name,  String? desc,  VoucherType type,  VoucherApplyStatus status, @DecimalConverter()  Decimal totalDiscountAmount, @DecimalMapConverter()  Map<String, Decimal> discountAmountByLineId,  VoucherRejectReason rejectReason,  String? message)  $default,) {final _that = this;
switch (_that) {
case _PreviewVoucherDto():
return $default(_that.userVoucherId,_that.name,_that.desc,_that.type,_that.status,_that.totalDiscountAmount,_that.discountAmountByLineId,_that.rejectReason,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userVoucherId,  String name,  String? desc,  VoucherType type,  VoucherApplyStatus status, @DecimalConverter()  Decimal totalDiscountAmount, @DecimalMapConverter()  Map<String, Decimal> discountAmountByLineId,  VoucherRejectReason rejectReason,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _PreviewVoucherDto() when $default != null:
return $default(_that.userVoucherId,_that.name,_that.desc,_that.type,_that.status,_that.totalDiscountAmount,_that.discountAmountByLineId,_that.rejectReason,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreviewVoucherDto implements PreviewVoucherDto {
  const _PreviewVoucherDto({required this.userVoucherId, required this.name, this.desc, required this.type, required this.status, @DecimalConverter() required this.totalDiscountAmount, @DecimalMapConverter() required final  Map<String, Decimal> discountAmountByLineId, required this.rejectReason, this.message}): _discountAmountByLineId = discountAmountByLineId;
  factory _PreviewVoucherDto.fromJson(Map<String, dynamic> json) => _$PreviewVoucherDtoFromJson(json);

@override final  String userVoucherId;
@override final  String name;
@override final  String? desc;
@override final  VoucherType type;
// temp, might change later
@override final  VoucherApplyStatus status;
@override@DecimalConverter() final  Decimal totalDiscountAmount;
 final  Map<String, Decimal> _discountAmountByLineId;
@override@DecimalMapConverter() Map<String, Decimal> get discountAmountByLineId {
  if (_discountAmountByLineId is EqualUnmodifiableMapView) return _discountAmountByLineId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_discountAmountByLineId);
}

// lineId -> discountAmount
@override final  VoucherRejectReason rejectReason;
@override final  String? message;

/// Create a copy of PreviewVoucherDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreviewVoucherDtoCopyWith<_PreviewVoucherDto> get copyWith => __$PreviewVoucherDtoCopyWithImpl<_PreviewVoucherDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreviewVoucherDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviewVoucherDto&&(identical(other.userVoucherId, userVoucherId) || other.userVoucherId == userVoucherId)&&(identical(other.name, name) || other.name == name)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalDiscountAmount, totalDiscountAmount) || other.totalDiscountAmount == totalDiscountAmount)&&const DeepCollectionEquality().equals(other._discountAmountByLineId, _discountAmountByLineId)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userVoucherId,name,desc,type,status,totalDiscountAmount,const DeepCollectionEquality().hash(_discountAmountByLineId),rejectReason,message);

@override
String toString() {
  return 'PreviewVoucherDto(userVoucherId: $userVoucherId, name: $name, desc: $desc, type: $type, status: $status, totalDiscountAmount: $totalDiscountAmount, discountAmountByLineId: $discountAmountByLineId, rejectReason: $rejectReason, message: $message)';
}


}

/// @nodoc
abstract mixin class _$PreviewVoucherDtoCopyWith<$Res> implements $PreviewVoucherDtoCopyWith<$Res> {
  factory _$PreviewVoucherDtoCopyWith(_PreviewVoucherDto value, $Res Function(_PreviewVoucherDto) _then) = __$PreviewVoucherDtoCopyWithImpl;
@override @useResult
$Res call({
 String userVoucherId, String name, String? desc, VoucherType type, VoucherApplyStatus status,@DecimalConverter() Decimal totalDiscountAmount,@DecimalMapConverter() Map<String, Decimal> discountAmountByLineId, VoucherRejectReason rejectReason, String? message
});




}
/// @nodoc
class __$PreviewVoucherDtoCopyWithImpl<$Res>
    implements _$PreviewVoucherDtoCopyWith<$Res> {
  __$PreviewVoucherDtoCopyWithImpl(this._self, this._then);

  final _PreviewVoucherDto _self;
  final $Res Function(_PreviewVoucherDto) _then;

/// Create a copy of PreviewVoucherDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userVoucherId = null,Object? name = null,Object? desc = freezed,Object? type = null,Object? status = null,Object? totalDiscountAmount = null,Object? discountAmountByLineId = null,Object? rejectReason = null,Object? message = freezed,}) {
  return _then(_PreviewVoucherDto(
userVoucherId: null == userVoucherId ? _self.userVoucherId : userVoucherId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VoucherType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VoucherApplyStatus,totalDiscountAmount: null == totalDiscountAmount ? _self.totalDiscountAmount : totalDiscountAmount // ignore: cast_nullable_to_non_nullable
as Decimal,discountAmountByLineId: null == discountAmountByLineId ? _self._discountAmountByLineId : discountAmountByLineId // ignore: cast_nullable_to_non_nullable
as Map<String, Decimal>,rejectReason: null == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as VoucherRejectReason,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
