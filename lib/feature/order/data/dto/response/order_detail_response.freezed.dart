// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_detail_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderDetailResponse {

 String get orderId; String get userId; String get branchId;@DecimalConverter() Decimal get priceBeforeDiscount; int get totalItemCount; OrderStatus get status; String? get address; double get longitude; double get latitude;@UtcDateTimeConverter() DateTime get createdAt; String get contactPhone; String get contactName;@DecimalConverter() Decimal get deliveryFee;@DecimalConverter() Decimal get deliveryDiscount;@DecimalConverter() Decimal get orderDiscount; VoucherResponse? get userOrderVoucher; VoucherResponse? get deliveryVoucher;@DecimalConverter() Decimal get finalPrice; PaymentDto get paymentDto; List<Order2ItemDto> get items; double get km;
/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailResponseCopyWith<OrderDetailResponse> get copyWith => _$OrderDetailResponseCopyWithImpl<OrderDetailResponse>(this as OrderDetailResponse, _$identity);

  /// Serializes this OrderDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.priceBeforeDiscount, priceBeforeDiscount) || other.priceBeforeDiscount == priceBeforeDiscount)&&(identical(other.totalItemCount, totalItemCount) || other.totalItemCount == totalItemCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.deliveryDiscount, deliveryDiscount) || other.deliveryDiscount == deliveryDiscount)&&(identical(other.orderDiscount, orderDiscount) || other.orderDiscount == orderDiscount)&&(identical(other.userOrderVoucher, userOrderVoucher) || other.userOrderVoucher == userOrderVoucher)&&(identical(other.deliveryVoucher, deliveryVoucher) || other.deliveryVoucher == deliveryVoucher)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.paymentDto, paymentDto) || other.paymentDto == paymentDto)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.km, km) || other.km == km));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,orderId,userId,branchId,priceBeforeDiscount,totalItemCount,status,address,longitude,latitude,createdAt,contactPhone,contactName,deliveryFee,deliveryDiscount,orderDiscount,userOrderVoucher,deliveryVoucher,finalPrice,paymentDto,const DeepCollectionEquality().hash(items),km]);

@override
String toString() {
  return 'OrderDetailResponse(orderId: $orderId, userId: $userId, branchId: $branchId, priceBeforeDiscount: $priceBeforeDiscount, totalItemCount: $totalItemCount, status: $status, address: $address, longitude: $longitude, latitude: $latitude, createdAt: $createdAt, contactPhone: $contactPhone, contactName: $contactName, deliveryFee: $deliveryFee, deliveryDiscount: $deliveryDiscount, orderDiscount: $orderDiscount, userOrderVoucher: $userOrderVoucher, deliveryVoucher: $deliveryVoucher, finalPrice: $finalPrice, paymentDto: $paymentDto, items: $items, km: $km)';
}


}

/// @nodoc
abstract mixin class $OrderDetailResponseCopyWith<$Res>  {
  factory $OrderDetailResponseCopyWith(OrderDetailResponse value, $Res Function(OrderDetailResponse) _then) = _$OrderDetailResponseCopyWithImpl;
@useResult
$Res call({
 String orderId, String userId, String branchId,@DecimalConverter() Decimal priceBeforeDiscount, int totalItemCount, OrderStatus status, String? address, double longitude, double latitude,@UtcDateTimeConverter() DateTime createdAt, String contactPhone, String contactName,@DecimalConverter() Decimal deliveryFee,@DecimalConverter() Decimal deliveryDiscount,@DecimalConverter() Decimal orderDiscount, VoucherResponse? userOrderVoucher, VoucherResponse? deliveryVoucher,@DecimalConverter() Decimal finalPrice, PaymentDto paymentDto, List<Order2ItemDto> items, double km
});


$VoucherResponseCopyWith<$Res>? get userOrderVoucher;$VoucherResponseCopyWith<$Res>? get deliveryVoucher;$PaymentDtoCopyWith<$Res> get paymentDto;

}
/// @nodoc
class _$OrderDetailResponseCopyWithImpl<$Res>
    implements $OrderDetailResponseCopyWith<$Res> {
  _$OrderDetailResponseCopyWithImpl(this._self, this._then);

  final OrderDetailResponse _self;
  final $Res Function(OrderDetailResponse) _then;

/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? userId = null,Object? branchId = null,Object? priceBeforeDiscount = null,Object? totalItemCount = null,Object? status = null,Object? address = freezed,Object? longitude = null,Object? latitude = null,Object? createdAt = null,Object? contactPhone = null,Object? contactName = null,Object? deliveryFee = null,Object? deliveryDiscount = null,Object? orderDiscount = null,Object? userOrderVoucher = freezed,Object? deliveryVoucher = freezed,Object? finalPrice = null,Object? paymentDto = null,Object? items = null,Object? km = null,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String,priceBeforeDiscount: null == priceBeforeDiscount ? _self.priceBeforeDiscount : priceBeforeDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,totalItemCount: null == totalItemCount ? _self.totalItemCount : totalItemCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,contactPhone: null == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryDiscount: null == deliveryDiscount ? _self.deliveryDiscount : deliveryDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,orderDiscount: null == orderDiscount ? _self.orderDiscount : orderDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,userOrderVoucher: freezed == userOrderVoucher ? _self.userOrderVoucher : userOrderVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,deliveryVoucher: freezed == deliveryVoucher ? _self.deliveryVoucher : deliveryVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,paymentDto: null == paymentDto ? _self.paymentDto : paymentDto // ignore: cast_nullable_to_non_nullable
as PaymentDto,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Order2ItemDto>,km: null == km ? _self.km : km // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get userOrderVoucher {
    if (_self.userOrderVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.userOrderVoucher!, (value) {
    return _then(_self.copyWith(userOrderVoucher: value));
  });
}/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get deliveryVoucher {
    if (_self.deliveryVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.deliveryVoucher!, (value) {
    return _then(_self.copyWith(deliveryVoucher: value));
  });
}/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDtoCopyWith<$Res> get paymentDto {
  
  return $PaymentDtoCopyWith<$Res>(_self.paymentDto, (value) {
    return _then(_self.copyWith(paymentDto: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderDetailResponse].
extension OrderDetailResponsePatterns on OrderDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  String userId,  String branchId, @DecimalConverter()  Decimal priceBeforeDiscount,  int totalItemCount,  OrderStatus status,  String? address,  double longitude,  double latitude, @UtcDateTimeConverter()  DateTime createdAt,  String contactPhone,  String contactName, @DecimalConverter()  Decimal deliveryFee, @DecimalConverter()  Decimal deliveryDiscount, @DecimalConverter()  Decimal orderDiscount,  VoucherResponse? userOrderVoucher,  VoucherResponse? deliveryVoucher, @DecimalConverter()  Decimal finalPrice,  PaymentDto paymentDto,  List<Order2ItemDto> items,  double km)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
return $default(_that.orderId,_that.userId,_that.branchId,_that.priceBeforeDiscount,_that.totalItemCount,_that.status,_that.address,_that.longitude,_that.latitude,_that.createdAt,_that.contactPhone,_that.contactName,_that.deliveryFee,_that.deliveryDiscount,_that.orderDiscount,_that.userOrderVoucher,_that.deliveryVoucher,_that.finalPrice,_that.paymentDto,_that.items,_that.km);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  String userId,  String branchId, @DecimalConverter()  Decimal priceBeforeDiscount,  int totalItemCount,  OrderStatus status,  String? address,  double longitude,  double latitude, @UtcDateTimeConverter()  DateTime createdAt,  String contactPhone,  String contactName, @DecimalConverter()  Decimal deliveryFee, @DecimalConverter()  Decimal deliveryDiscount, @DecimalConverter()  Decimal orderDiscount,  VoucherResponse? userOrderVoucher,  VoucherResponse? deliveryVoucher, @DecimalConverter()  Decimal finalPrice,  PaymentDto paymentDto,  List<Order2ItemDto> items,  double km)  $default,) {final _that = this;
switch (_that) {
case _OrderDetailResponse():
return $default(_that.orderId,_that.userId,_that.branchId,_that.priceBeforeDiscount,_that.totalItemCount,_that.status,_that.address,_that.longitude,_that.latitude,_that.createdAt,_that.contactPhone,_that.contactName,_that.deliveryFee,_that.deliveryDiscount,_that.orderDiscount,_that.userOrderVoucher,_that.deliveryVoucher,_that.finalPrice,_that.paymentDto,_that.items,_that.km);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  String userId,  String branchId, @DecimalConverter()  Decimal priceBeforeDiscount,  int totalItemCount,  OrderStatus status,  String? address,  double longitude,  double latitude, @UtcDateTimeConverter()  DateTime createdAt,  String contactPhone,  String contactName, @DecimalConverter()  Decimal deliveryFee, @DecimalConverter()  Decimal deliveryDiscount, @DecimalConverter()  Decimal orderDiscount,  VoucherResponse? userOrderVoucher,  VoucherResponse? deliveryVoucher, @DecimalConverter()  Decimal finalPrice,  PaymentDto paymentDto,  List<Order2ItemDto> items,  double km)?  $default,) {final _that = this;
switch (_that) {
case _OrderDetailResponse() when $default != null:
return $default(_that.orderId,_that.userId,_that.branchId,_that.priceBeforeDiscount,_that.totalItemCount,_that.status,_that.address,_that.longitude,_that.latitude,_that.createdAt,_that.contactPhone,_that.contactName,_that.deliveryFee,_that.deliveryDiscount,_that.orderDiscount,_that.userOrderVoucher,_that.deliveryVoucher,_that.finalPrice,_that.paymentDto,_that.items,_that.km);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderDetailResponse implements OrderDetailResponse {
  const _OrderDetailResponse({required this.orderId, required this.userId, required this.branchId, @DecimalConverter() required this.priceBeforeDiscount, required this.totalItemCount, required this.status, required this.address, required this.longitude, required this.latitude, @UtcDateTimeConverter() required this.createdAt, required this.contactPhone, required this.contactName, @DecimalConverter() required this.deliveryFee, @DecimalConverter() required this.deliveryDiscount, @DecimalConverter() required this.orderDiscount, this.userOrderVoucher, this.deliveryVoucher, @DecimalConverter() required this.finalPrice, required this.paymentDto, final  List<Order2ItemDto> items = const [], this.km = 0}): _items = items;
  factory _OrderDetailResponse.fromJson(Map<String, dynamic> json) => _$OrderDetailResponseFromJson(json);

@override final  String orderId;
@override final  String userId;
@override final  String branchId;
@override@DecimalConverter() final  Decimal priceBeforeDiscount;
@override final  int totalItemCount;
@override final  OrderStatus status;
@override final  String? address;
@override final  double longitude;
@override final  double latitude;
@override@UtcDateTimeConverter() final  DateTime createdAt;
@override final  String contactPhone;
@override final  String contactName;
@override@DecimalConverter() final  Decimal deliveryFee;
@override@DecimalConverter() final  Decimal deliveryDiscount;
@override@DecimalConverter() final  Decimal orderDiscount;
@override final  VoucherResponse? userOrderVoucher;
@override final  VoucherResponse? deliveryVoucher;
@override@DecimalConverter() final  Decimal finalPrice;
@override final  PaymentDto paymentDto;
 final  List<Order2ItemDto> _items;
@override@JsonKey() List<Order2ItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  double km;

/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDetailResponseCopyWith<_OrderDetailResponse> get copyWith => __$OrderDetailResponseCopyWithImpl<_OrderDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDetailResponse&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.priceBeforeDiscount, priceBeforeDiscount) || other.priceBeforeDiscount == priceBeforeDiscount)&&(identical(other.totalItemCount, totalItemCount) || other.totalItemCount == totalItemCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.address, address) || other.address == address)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.deliveryFee, deliveryFee) || other.deliveryFee == deliveryFee)&&(identical(other.deliveryDiscount, deliveryDiscount) || other.deliveryDiscount == deliveryDiscount)&&(identical(other.orderDiscount, orderDiscount) || other.orderDiscount == orderDiscount)&&(identical(other.userOrderVoucher, userOrderVoucher) || other.userOrderVoucher == userOrderVoucher)&&(identical(other.deliveryVoucher, deliveryVoucher) || other.deliveryVoucher == deliveryVoucher)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.paymentDto, paymentDto) || other.paymentDto == paymentDto)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.km, km) || other.km == km));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,orderId,userId,branchId,priceBeforeDiscount,totalItemCount,status,address,longitude,latitude,createdAt,contactPhone,contactName,deliveryFee,deliveryDiscount,orderDiscount,userOrderVoucher,deliveryVoucher,finalPrice,paymentDto,const DeepCollectionEquality().hash(_items),km]);

@override
String toString() {
  return 'OrderDetailResponse(orderId: $orderId, userId: $userId, branchId: $branchId, priceBeforeDiscount: $priceBeforeDiscount, totalItemCount: $totalItemCount, status: $status, address: $address, longitude: $longitude, latitude: $latitude, createdAt: $createdAt, contactPhone: $contactPhone, contactName: $contactName, deliveryFee: $deliveryFee, deliveryDiscount: $deliveryDiscount, orderDiscount: $orderDiscount, userOrderVoucher: $userOrderVoucher, deliveryVoucher: $deliveryVoucher, finalPrice: $finalPrice, paymentDto: $paymentDto, items: $items, km: $km)';
}


}

/// @nodoc
abstract mixin class _$OrderDetailResponseCopyWith<$Res> implements $OrderDetailResponseCopyWith<$Res> {
  factory _$OrderDetailResponseCopyWith(_OrderDetailResponse value, $Res Function(_OrderDetailResponse) _then) = __$OrderDetailResponseCopyWithImpl;
@override @useResult
$Res call({
 String orderId, String userId, String branchId,@DecimalConverter() Decimal priceBeforeDiscount, int totalItemCount, OrderStatus status, String? address, double longitude, double latitude,@UtcDateTimeConverter() DateTime createdAt, String contactPhone, String contactName,@DecimalConverter() Decimal deliveryFee,@DecimalConverter() Decimal deliveryDiscount,@DecimalConverter() Decimal orderDiscount, VoucherResponse? userOrderVoucher, VoucherResponse? deliveryVoucher,@DecimalConverter() Decimal finalPrice, PaymentDto paymentDto, List<Order2ItemDto> items, double km
});


@override $VoucherResponseCopyWith<$Res>? get userOrderVoucher;@override $VoucherResponseCopyWith<$Res>? get deliveryVoucher;@override $PaymentDtoCopyWith<$Res> get paymentDto;

}
/// @nodoc
class __$OrderDetailResponseCopyWithImpl<$Res>
    implements _$OrderDetailResponseCopyWith<$Res> {
  __$OrderDetailResponseCopyWithImpl(this._self, this._then);

  final _OrderDetailResponse _self;
  final $Res Function(_OrderDetailResponse) _then;

/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? userId = null,Object? branchId = null,Object? priceBeforeDiscount = null,Object? totalItemCount = null,Object? status = null,Object? address = freezed,Object? longitude = null,Object? latitude = null,Object? createdAt = null,Object? contactPhone = null,Object? contactName = null,Object? deliveryFee = null,Object? deliveryDiscount = null,Object? orderDiscount = null,Object? userOrderVoucher = freezed,Object? deliveryVoucher = freezed,Object? finalPrice = null,Object? paymentDto = null,Object? items = null,Object? km = null,}) {
  return _then(_OrderDetailResponse(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String,priceBeforeDiscount: null == priceBeforeDiscount ? _self.priceBeforeDiscount : priceBeforeDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,totalItemCount: null == totalItemCount ? _self.totalItemCount : totalItemCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,contactPhone: null == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String,contactName: null == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String,deliveryFee: null == deliveryFee ? _self.deliveryFee : deliveryFee // ignore: cast_nullable_to_non_nullable
as Decimal,deliveryDiscount: null == deliveryDiscount ? _self.deliveryDiscount : deliveryDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,orderDiscount: null == orderDiscount ? _self.orderDiscount : orderDiscount // ignore: cast_nullable_to_non_nullable
as Decimal,userOrderVoucher: freezed == userOrderVoucher ? _self.userOrderVoucher : userOrderVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,deliveryVoucher: freezed == deliveryVoucher ? _self.deliveryVoucher : deliveryVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,paymentDto: null == paymentDto ? _self.paymentDto : paymentDto // ignore: cast_nullable_to_non_nullable
as PaymentDto,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Order2ItemDto>,km: null == km ? _self.km : km // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get userOrderVoucher {
    if (_self.userOrderVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.userOrderVoucher!, (value) {
    return _then(_self.copyWith(userOrderVoucher: value));
  });
}/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get deliveryVoucher {
    if (_self.deliveryVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.deliveryVoucher!, (value) {
    return _then(_self.copyWith(deliveryVoucher: value));
  });
}/// Create a copy of OrderDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDtoCopyWith<$Res> get paymentDto {
  
  return $PaymentDtoCopyWith<$Res>(_self.paymentDto, (value) {
    return _then(_self.copyWith(paymentDto: value));
  });
}
}

// dart format on
