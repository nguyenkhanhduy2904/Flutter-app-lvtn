// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pickable_voucher.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PickableVoucher {

 VoucherResponse get voucher; bool get isPickable; PickableVoucherReason? get reason;
/// Create a copy of PickableVoucher
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickableVoucherCopyWith<PickableVoucher> get copyWith => _$PickableVoucherCopyWithImpl<PickableVoucher>(this as PickableVoucher, _$identity);

  /// Serializes this PickableVoucher to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickableVoucher&&(identical(other.voucher, voucher) || other.voucher == voucher)&&(identical(other.isPickable, isPickable) || other.isPickable == isPickable)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucher,isPickable,reason);

@override
String toString() {
  return 'PickableVoucher(voucher: $voucher, isPickable: $isPickable, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $PickableVoucherCopyWith<$Res>  {
  factory $PickableVoucherCopyWith(PickableVoucher value, $Res Function(PickableVoucher) _then) = _$PickableVoucherCopyWithImpl;
@useResult
$Res call({
 VoucherResponse voucher, bool isPickable, PickableVoucherReason? reason
});


$VoucherResponseCopyWith<$Res> get voucher;

}
/// @nodoc
class _$PickableVoucherCopyWithImpl<$Res>
    implements $PickableVoucherCopyWith<$Res> {
  _$PickableVoucherCopyWithImpl(this._self, this._then);

  final PickableVoucher _self;
  final $Res Function(PickableVoucher) _then;

/// Create a copy of PickableVoucher
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucher = null,Object? isPickable = null,Object? reason = freezed,}) {
  return _then(_self.copyWith(
voucher: null == voucher ? _self.voucher : voucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse,isPickable: null == isPickable ? _self.isPickable : isPickable // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as PickableVoucherReason?,
  ));
}
/// Create a copy of PickableVoucher
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res> get voucher {
  
  return $VoucherResponseCopyWith<$Res>(_self.voucher, (value) {
    return _then(_self.copyWith(voucher: value));
  });
}
}


/// Adds pattern-matching-related methods to [PickableVoucher].
extension PickableVoucherPatterns on PickableVoucher {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickableVoucher value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickableVoucher() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickableVoucher value)  $default,){
final _that = this;
switch (_that) {
case _PickableVoucher():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickableVoucher value)?  $default,){
final _that = this;
switch (_that) {
case _PickableVoucher() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VoucherResponse voucher,  bool isPickable,  PickableVoucherReason? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickableVoucher() when $default != null:
return $default(_that.voucher,_that.isPickable,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VoucherResponse voucher,  bool isPickable,  PickableVoucherReason? reason)  $default,) {final _that = this;
switch (_that) {
case _PickableVoucher():
return $default(_that.voucher,_that.isPickable,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VoucherResponse voucher,  bool isPickable,  PickableVoucherReason? reason)?  $default,) {final _that = this;
switch (_that) {
case _PickableVoucher() when $default != null:
return $default(_that.voucher,_that.isPickable,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PickableVoucher implements PickableVoucher {
  const _PickableVoucher({required this.voucher, required this.isPickable, this.reason});
  factory _PickableVoucher.fromJson(Map<String, dynamic> json) => _$PickableVoucherFromJson(json);

@override final  VoucherResponse voucher;
@override final  bool isPickable;
@override final  PickableVoucherReason? reason;

/// Create a copy of PickableVoucher
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickableVoucherCopyWith<_PickableVoucher> get copyWith => __$PickableVoucherCopyWithImpl<_PickableVoucher>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PickableVoucherToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickableVoucher&&(identical(other.voucher, voucher) || other.voucher == voucher)&&(identical(other.isPickable, isPickable) || other.isPickable == isPickable)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,voucher,isPickable,reason);

@override
String toString() {
  return 'PickableVoucher(voucher: $voucher, isPickable: $isPickable, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$PickableVoucherCopyWith<$Res> implements $PickableVoucherCopyWith<$Res> {
  factory _$PickableVoucherCopyWith(_PickableVoucher value, $Res Function(_PickableVoucher) _then) = __$PickableVoucherCopyWithImpl;
@override @useResult
$Res call({
 VoucherResponse voucher, bool isPickable, PickableVoucherReason? reason
});


@override $VoucherResponseCopyWith<$Res> get voucher;

}
/// @nodoc
class __$PickableVoucherCopyWithImpl<$Res>
    implements _$PickableVoucherCopyWith<$Res> {
  __$PickableVoucherCopyWithImpl(this._self, this._then);

  final _PickableVoucher _self;
  final $Res Function(_PickableVoucher) _then;

/// Create a copy of PickableVoucher
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucher = null,Object? isPickable = null,Object? reason = freezed,}) {
  return _then(_PickableVoucher(
voucher: null == voucher ? _self.voucher : voucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse,isPickable: null == isPickable ? _self.isPickable : isPickable // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as PickableVoucherReason?,
  ));
}

/// Create a copy of PickableVoucher
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res> get voucher {
  
  return $VoucherResponseCopyWith<$Res>(_self.voucher, (value) {
    return _then(_self.copyWith(voucher: value));
  });
}
}

// dart format on
