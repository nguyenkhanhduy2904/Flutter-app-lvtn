// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_preview_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderPreviewRequest {

 String? get branchId; String? get address; String? get phone; String? get contactName; double? get longitude; double? get latitude; String? get userOrderVoucherId; String? get userDeliveryVoucherId; List<CartItemRequestDto> get items;
/// Create a copy of OrderPreviewRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderPreviewRequestCopyWith<OrderPreviewRequest> get copyWith => _$OrderPreviewRequestCopyWithImpl<OrderPreviewRequest>(this as OrderPreviewRequest, _$identity);

  /// Serializes this OrderPreviewRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderPreviewRequest&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.userOrderVoucherId, userOrderVoucherId) || other.userOrderVoucherId == userOrderVoucherId)&&(identical(other.userDeliveryVoucherId, userDeliveryVoucherId) || other.userDeliveryVoucherId == userDeliveryVoucherId)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchId,address,phone,contactName,longitude,latitude,userOrderVoucherId,userDeliveryVoucherId,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'OrderPreviewRequest(branchId: $branchId, address: $address, phone: $phone, contactName: $contactName, longitude: $longitude, latitude: $latitude, userOrderVoucherId: $userOrderVoucherId, userDeliveryVoucherId: $userDeliveryVoucherId, items: $items)';
}


}

/// @nodoc
abstract mixin class $OrderPreviewRequestCopyWith<$Res>  {
  factory $OrderPreviewRequestCopyWith(OrderPreviewRequest value, $Res Function(OrderPreviewRequest) _then) = _$OrderPreviewRequestCopyWithImpl;
@useResult
$Res call({
 String? branchId, String? address, String? phone, String? contactName, double? longitude, double? latitude, String? userOrderVoucherId, String? userDeliveryVoucherId, List<CartItemRequestDto> items
});




}
/// @nodoc
class _$OrderPreviewRequestCopyWithImpl<$Res>
    implements $OrderPreviewRequestCopyWith<$Res> {
  _$OrderPreviewRequestCopyWithImpl(this._self, this._then);

  final OrderPreviewRequest _self;
  final $Res Function(OrderPreviewRequest) _then;

/// Create a copy of OrderPreviewRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchId = freezed,Object? address = freezed,Object? phone = freezed,Object? contactName = freezed,Object? longitude = freezed,Object? latitude = freezed,Object? userOrderVoucherId = freezed,Object? userDeliveryVoucherId = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,userOrderVoucherId: freezed == userOrderVoucherId ? _self.userOrderVoucherId : userOrderVoucherId // ignore: cast_nullable_to_non_nullable
as String?,userDeliveryVoucherId: freezed == userDeliveryVoucherId ? _self.userDeliveryVoucherId : userDeliveryVoucherId // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CartItemRequestDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderPreviewRequest].
extension OrderPreviewRequestPatterns on OrderPreviewRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderPreviewRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderPreviewRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderPreviewRequest value)  $default,){
final _that = this;
switch (_that) {
case _OrderPreviewRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderPreviewRequest value)?  $default,){
final _that = this;
switch (_that) {
case _OrderPreviewRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? branchId,  String? address,  String? phone,  String? contactName,  double? longitude,  double? latitude,  String? userOrderVoucherId,  String? userDeliveryVoucherId,  List<CartItemRequestDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderPreviewRequest() when $default != null:
return $default(_that.branchId,_that.address,_that.phone,_that.contactName,_that.longitude,_that.latitude,_that.userOrderVoucherId,_that.userDeliveryVoucherId,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? branchId,  String? address,  String? phone,  String? contactName,  double? longitude,  double? latitude,  String? userOrderVoucherId,  String? userDeliveryVoucherId,  List<CartItemRequestDto> items)  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewRequest():
return $default(_that.branchId,_that.address,_that.phone,_that.contactName,_that.longitude,_that.latitude,_that.userOrderVoucherId,_that.userDeliveryVoucherId,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? branchId,  String? address,  String? phone,  String? contactName,  double? longitude,  double? latitude,  String? userOrderVoucherId,  String? userDeliveryVoucherId,  List<CartItemRequestDto> items)?  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewRequest() when $default != null:
return $default(_that.branchId,_that.address,_that.phone,_that.contactName,_that.longitude,_that.latitude,_that.userOrderVoucherId,_that.userDeliveryVoucherId,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderPreviewRequest implements OrderPreviewRequest {
  const _OrderPreviewRequest({this.branchId, this.address, this.phone, this.contactName, this.longitude, this.latitude, required this.userOrderVoucherId, required this.userDeliveryVoucherId, required final  List<CartItemRequestDto> items}): _items = items;
  factory _OrderPreviewRequest.fromJson(Map<String, dynamic> json) => _$OrderPreviewRequestFromJson(json);

@override final  String? branchId;
@override final  String? address;
@override final  String? phone;
@override final  String? contactName;
@override final  double? longitude;
@override final  double? latitude;
@override final  String? userOrderVoucherId;
@override final  String? userDeliveryVoucherId;
 final  List<CartItemRequestDto> _items;
@override List<CartItemRequestDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OrderPreviewRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderPreviewRequestCopyWith<_OrderPreviewRequest> get copyWith => __$OrderPreviewRequestCopyWithImpl<_OrderPreviewRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderPreviewRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderPreviewRequest&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.userOrderVoucherId, userOrderVoucherId) || other.userOrderVoucherId == userOrderVoucherId)&&(identical(other.userDeliveryVoucherId, userDeliveryVoucherId) || other.userDeliveryVoucherId == userDeliveryVoucherId)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchId,address,phone,contactName,longitude,latitude,userOrderVoucherId,userDeliveryVoucherId,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'OrderPreviewRequest(branchId: $branchId, address: $address, phone: $phone, contactName: $contactName, longitude: $longitude, latitude: $latitude, userOrderVoucherId: $userOrderVoucherId, userDeliveryVoucherId: $userDeliveryVoucherId, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OrderPreviewRequestCopyWith<$Res> implements $OrderPreviewRequestCopyWith<$Res> {
  factory _$OrderPreviewRequestCopyWith(_OrderPreviewRequest value, $Res Function(_OrderPreviewRequest) _then) = __$OrderPreviewRequestCopyWithImpl;
@override @useResult
$Res call({
 String? branchId, String? address, String? phone, String? contactName, double? longitude, double? latitude, String? userOrderVoucherId, String? userDeliveryVoucherId, List<CartItemRequestDto> items
});




}
/// @nodoc
class __$OrderPreviewRequestCopyWithImpl<$Res>
    implements _$OrderPreviewRequestCopyWith<$Res> {
  __$OrderPreviewRequestCopyWithImpl(this._self, this._then);

  final _OrderPreviewRequest _self;
  final $Res Function(_OrderPreviewRequest) _then;

/// Create a copy of OrderPreviewRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchId = freezed,Object? address = freezed,Object? phone = freezed,Object? contactName = freezed,Object? longitude = freezed,Object? latitude = freezed,Object? userOrderVoucherId = freezed,Object? userDeliveryVoucherId = freezed,Object? items = null,}) {
  return _then(_OrderPreviewRequest(
branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,userOrderVoucherId: freezed == userOrderVoucherId ? _self.userOrderVoucherId : userOrderVoucherId // ignore: cast_nullable_to_non_nullable
as String?,userDeliveryVoucherId: freezed == userDeliveryVoucherId ? _self.userDeliveryVoucherId : userDeliveryVoucherId // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartItemRequestDto>,
  ));
}


}

// dart format on
