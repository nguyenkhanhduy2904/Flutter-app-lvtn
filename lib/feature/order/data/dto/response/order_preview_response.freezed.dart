// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_preview_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderPreviewResponse {

 BranchInfoResponse? get branchInfo; List<CartItemResponseDto> get items;@DecimalConverter() Decimal get subtotal;@DecimalConverter() Decimal? get deliveryFee;@DecimalConverter() Decimal? get total; PreviewVoucherDto? get orderVoucher; PreviewVoucherDto? get deliveryVoucher; List<PreviewErrorDto?>? get errors; bool get readyToPlaceOrder;@DecimalConverter() Decimal? get km;
/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderPreviewResponseCopyWith<OrderPreviewResponse> get copyWith => _$OrderPreviewResponseCopyWithImpl<OrderPreviewResponse>(this as OrderPreviewResponse, _$identity);

  /// Serializes this OrderPreviewResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderPreviewResponse&&(identical(other.branchInfo, branchInfo) || other.branchInfo == branchInfo)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.total, total) || other.total == total)&&(identical(other.orderVoucher, orderVoucher) || other.orderVoucher == orderVoucher)&&(identical(other.deliveryVoucher, deliveryVoucher) || other.deliveryVoucher == deliveryVoucher)&&const DeepCollectionEquality().equals(other.errors, errors)&&(identical(other.readyToPlaceOrder, readyToPlaceOrder) || other.readyToPlaceOrder == readyToPlaceOrder)&&(identical(other.km, km) || other.km == km));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchInfo,const DeepCollectionEquality().hash(items),subtotal,deliveryFee,total,orderVoucher,deliveryVoucher,const DeepCollectionEquality().hash(errors),readyToPlaceOrder,km);

@override
String toString() {
  return 'OrderPreviewResponse(branchInfo: $branchInfo, items: $items, subtotal: $subtotal, deliveryFee: $deliveryFee, total: $total, orderVoucher: $orderVoucher, deliveryVoucher: $deliveryVoucher, errors: $errors, readyToPlaceOrder: $readyToPlaceOrder, km: $km)';
}


}

/// @nodoc
abstract mixin class $OrderPreviewResponseCopyWith<$Res>  {
  factory $OrderPreviewResponseCopyWith(OrderPreviewResponse value, $Res Function(OrderPreviewResponse) _then) = _$OrderPreviewResponseCopyWithImpl;
@useResult
$Res call({
 BranchInfoResponse? branchInfo, List<CartItemResponseDto> items,@DecimalConverter() Decimal subtotal,@DecimalConverter() Decimal? deliveryFee,@DecimalConverter() Decimal? total, PreviewVoucherDto? orderVoucher, PreviewVoucherDto? deliveryVoucher, List<PreviewErrorDto?>? errors, bool readyToPlaceOrder,@DecimalConverter() Decimal? km
});


$BranchInfoResponseCopyWith<$Res>? get branchInfo;$PreviewVoucherDtoCopyWith<$Res>? get orderVoucher;$PreviewVoucherDtoCopyWith<$Res>? get deliveryVoucher;

}
/// @nodoc
class _$OrderPreviewResponseCopyWithImpl<$Res>
    implements $OrderPreviewResponseCopyWith<$Res> {
  _$OrderPreviewResponseCopyWithImpl(this._self, this._then);

  final OrderPreviewResponse _self;
  final $Res Function(OrderPreviewResponse) _then;

/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchInfo = freezed,Object? items = null,Object? subtotal = null,Object? deliveryFee = freezed,Object? total = freezed,Object? orderVoucher = freezed,Object? deliveryVoucher = freezed,Object? errors = freezed,Object? readyToPlaceOrder = null,Object? km = freezed,}) {
  return _then(_self.copyWith(
branchInfo: freezed == branchInfo ? _self.branchInfo : branchInfo // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CartItemResponseDto>,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryFee: freezed == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as Decimal?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal?,orderVoucher: freezed == orderVoucher ? _self.orderVoucher : orderVoucher // ignore: cast_nullable_to_non_nullable
as PreviewVoucherDto?,deliveryVoucher: freezed == deliveryVoucher ? _self.deliveryVoucher : deliveryVoucher // ignore: cast_nullable_to_non_nullable
as PreviewVoucherDto?,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<PreviewErrorDto?>?,readyToPlaceOrder: null == readyToPlaceOrder ? _self.readyToPlaceOrder : readyToPlaceOrder // ignore: cast_nullable_to_non_nullable
as bool,km: freezed == km ? _self.km : km // ignore: cast_nullable_to_non_nullable
as Decimal?,
  ));
}
/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res>? get branchInfo {
    if (_self.branchInfo == null) {
    return null;
  }

  return $BranchInfoResponseCopyWith<$Res>(_self.branchInfo!, (value) {
    return _then(_self.copyWith(branchInfo: value));
  });
}/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreviewVoucherDtoCopyWith<$Res>? get orderVoucher {
    if (_self.orderVoucher == null) {
    return null;
  }

  return $PreviewVoucherDtoCopyWith<$Res>(_self.orderVoucher!, (value) {
    return _then(_self.copyWith(orderVoucher: value));
  });
}/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreviewVoucherDtoCopyWith<$Res>? get deliveryVoucher {
    if (_self.deliveryVoucher == null) {
    return null;
  }

  return $PreviewVoucherDtoCopyWith<$Res>(_self.deliveryVoucher!, (value) {
    return _then(_self.copyWith(deliveryVoucher: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderPreviewResponse].
extension OrderPreviewResponsePatterns on OrderPreviewResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderPreviewResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderPreviewResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderPreviewResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderPreviewResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderPreviewResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderPreviewResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchInfoResponse? branchInfo,  List<CartItemResponseDto> items, @DecimalConverter()  Decimal subtotal, @DecimalConverter()  Decimal? deliveryFee, @DecimalConverter()  Decimal? total,  PreviewVoucherDto? orderVoucher,  PreviewVoucherDto? deliveryVoucher,  List<PreviewErrorDto?>? errors,  bool readyToPlaceOrder, @DecimalConverter()  Decimal? km)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderPreviewResponse() when $default != null:
return $default(_that.branchInfo,_that.items,_that.subtotal,_that.deliveryFee,_that.total,_that.orderVoucher,_that.deliveryVoucher,_that.errors,_that.readyToPlaceOrder,_that.km);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchInfoResponse? branchInfo,  List<CartItemResponseDto> items, @DecimalConverter()  Decimal subtotal, @DecimalConverter()  Decimal? deliveryFee, @DecimalConverter()  Decimal? total,  PreviewVoucherDto? orderVoucher,  PreviewVoucherDto? deliveryVoucher,  List<PreviewErrorDto?>? errors,  bool readyToPlaceOrder, @DecimalConverter()  Decimal? km)  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewResponse():
return $default(_that.branchInfo,_that.items,_that.subtotal,_that.deliveryFee,_that.total,_that.orderVoucher,_that.deliveryVoucher,_that.errors,_that.readyToPlaceOrder,_that.km);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchInfoResponse? branchInfo,  List<CartItemResponseDto> items, @DecimalConverter()  Decimal subtotal, @DecimalConverter()  Decimal? deliveryFee, @DecimalConverter()  Decimal? total,  PreviewVoucherDto? orderVoucher,  PreviewVoucherDto? deliveryVoucher,  List<PreviewErrorDto?>? errors,  bool readyToPlaceOrder, @DecimalConverter()  Decimal? km)?  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewResponse() when $default != null:
return $default(_that.branchInfo,_that.items,_that.subtotal,_that.deliveryFee,_that.total,_that.orderVoucher,_that.deliveryVoucher,_that.errors,_that.readyToPlaceOrder,_that.km);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderPreviewResponse implements OrderPreviewResponse {
  const _OrderPreviewResponse({this.branchInfo, required final  List<CartItemResponseDto> items, @DecimalConverter() required this.subtotal, @DecimalConverter() this.deliveryFee, @DecimalConverter() this.total, this.orderVoucher, this.deliveryVoucher, final  List<PreviewErrorDto?>? errors, required this.readyToPlaceOrder, @DecimalConverter() this.km}): _items = items,_errors = errors;
  factory _OrderPreviewResponse.fromJson(Map<String, dynamic> json) => _$OrderPreviewResponseFromJson(json);

@override final  BranchInfoResponse? branchInfo;
 final  List<CartItemResponseDto> _items;
@override List<CartItemResponseDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@DecimalConverter() final  Decimal subtotal;
@override@DecimalConverter() final  Decimal? deliveryFee;
@override@DecimalConverter() final  Decimal? total;
@override final  PreviewVoucherDto? orderVoucher;
@override final  PreviewVoucherDto? deliveryVoucher;
 final  List<PreviewErrorDto?>? _errors;
@override List<PreviewErrorDto?>? get errors {
  final value = _errors;
  if (value == null) return null;
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool readyToPlaceOrder;
@override@DecimalConverter() final  Decimal? km;

/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderPreviewResponseCopyWith<_OrderPreviewResponse> get copyWith => __$OrderPreviewResponseCopyWithImpl<_OrderPreviewResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderPreviewResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderPreviewResponse&&(identical(other.branchInfo, branchInfo) || other.branchInfo == branchInfo)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.total, total) || other.total == total)&&(identical(other.orderVoucher, orderVoucher) || other.orderVoucher == orderVoucher)&&(identical(other.deliveryVoucher, deliveryVoucher) || other.deliveryVoucher == deliveryVoucher)&&const DeepCollectionEquality().equals(other._errors, _errors)&&(identical(other.readyToPlaceOrder, readyToPlaceOrder) || other.readyToPlaceOrder == readyToPlaceOrder)&&(identical(other.km, km) || other.km == km));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchInfo,const DeepCollectionEquality().hash(_items),subtotal,deliveryFee,total,orderVoucher,deliveryVoucher,const DeepCollectionEquality().hash(_errors),readyToPlaceOrder,km);

@override
String toString() {
  return 'OrderPreviewResponse(branchInfo: $branchInfo, items: $items, subtotal: $subtotal, deliveryFee: $deliveryFee, total: $total, orderVoucher: $orderVoucher, deliveryVoucher: $deliveryVoucher, errors: $errors, readyToPlaceOrder: $readyToPlaceOrder, km: $km)';
}


}

/// @nodoc
abstract mixin class _$OrderPreviewResponseCopyWith<$Res> implements $OrderPreviewResponseCopyWith<$Res> {
  factory _$OrderPreviewResponseCopyWith(_OrderPreviewResponse value, $Res Function(_OrderPreviewResponse) _then) = __$OrderPreviewResponseCopyWithImpl;
@override @useResult
$Res call({
 BranchInfoResponse? branchInfo, List<CartItemResponseDto> items,@DecimalConverter() Decimal subtotal,@DecimalConverter() Decimal? deliveryFee,@DecimalConverter() Decimal? total, PreviewVoucherDto? orderVoucher, PreviewVoucherDto? deliveryVoucher, List<PreviewErrorDto?>? errors, bool readyToPlaceOrder,@DecimalConverter() Decimal? km
});


@override $BranchInfoResponseCopyWith<$Res>? get branchInfo;@override $PreviewVoucherDtoCopyWith<$Res>? get orderVoucher;@override $PreviewVoucherDtoCopyWith<$Res>? get deliveryVoucher;

}
/// @nodoc
class __$OrderPreviewResponseCopyWithImpl<$Res>
    implements _$OrderPreviewResponseCopyWith<$Res> {
  __$OrderPreviewResponseCopyWithImpl(this._self, this._then);

  final _OrderPreviewResponse _self;
  final $Res Function(_OrderPreviewResponse) _then;

/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchInfo = freezed,Object? items = null,Object? subtotal = null,Object? deliveryFee = freezed,Object? total = freezed,Object? orderVoucher = freezed,Object? deliveryVoucher = freezed,Object? errors = freezed,Object? readyToPlaceOrder = null,Object? km = freezed,}) {
  return _then(_OrderPreviewResponse(
branchInfo: freezed == branchInfo ? _self.branchInfo : branchInfo // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartItemResponseDto>,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryFee: freezed == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as Decimal?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Decimal?,orderVoucher: freezed == orderVoucher ? _self.orderVoucher : orderVoucher // ignore: cast_nullable_to_non_nullable
as PreviewVoucherDto?,deliveryVoucher: freezed == deliveryVoucher ? _self.deliveryVoucher : deliveryVoucher // ignore: cast_nullable_to_non_nullable
as PreviewVoucherDto?,errors: freezed == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<PreviewErrorDto?>?,readyToPlaceOrder: null == readyToPlaceOrder ? _self.readyToPlaceOrder : readyToPlaceOrder // ignore: cast_nullable_to_non_nullable
as bool,km: freezed == km ? _self.km : km // ignore: cast_nullable_to_non_nullable
as Decimal?,
  ));
}

/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res>? get branchInfo {
    if (_self.branchInfo == null) {
    return null;
  }

  return $BranchInfoResponseCopyWith<$Res>(_self.branchInfo!, (value) {
    return _then(_self.copyWith(branchInfo: value));
  });
}/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreviewVoucherDtoCopyWith<$Res>? get orderVoucher {
    if (_self.orderVoucher == null) {
    return null;
  }

  return $PreviewVoucherDtoCopyWith<$Res>(_self.orderVoucher!, (value) {
    return _then(_self.copyWith(orderVoucher: value));
  });
}/// Create a copy of OrderPreviewResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreviewVoucherDtoCopyWith<$Res>? get deliveryVoucher {
    if (_self.deliveryVoucher == null) {
    return null;
  }

  return $PreviewVoucherDtoCopyWith<$Res>(_self.deliveryVoucher!, (value) {
    return _then(_self.copyWith(deliveryVoucher: value));
  });
}
}

// dart format on
