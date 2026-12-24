// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order2_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Order2ItemDto {

 String get id; String get name; int get quantity;@DecimalConverter() Decimal get subTotal;@DecimalConverter() Decimal get discounted;@DecimalConverter() Decimal get unitPrice; String get productId; String? get note; String get size;@DecimalConverter() Decimal get additionPrice; List<String> get optionItemNames; String? get thumbnailUrl; ItemStock? get itemStock;// True once this order line has a review; it can't be reviewed again.
 bool get reviewed;
/// Create a copy of Order2ItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Order2ItemDtoCopyWith<Order2ItemDto> get copyWith => _$Order2ItemDtoCopyWithImpl<Order2ItemDto>(this as Order2ItemDto, _$identity);

  /// Serializes this Order2ItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order2ItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.discounted, discounted) || other.discounted == discounted)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.note, note) || other.note == note)&&(identical(other.size, size) || other.size == size)&&(identical(other.additionPrice, additionPrice) || other.additionPrice == additionPrice)&&const DeepCollectionEquality().equals(other.optionItemNames, optionItemNames)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.itemStock, itemStock) || other.itemStock == itemStock)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,quantity,subTotal,discounted,unitPrice,productId,note,size,additionPrice,const DeepCollectionEquality().hash(optionItemNames),thumbnailUrl,itemStock,reviewed);

@override
String toString() {
  return 'Order2ItemDto(id: $id, name: $name, quantity: $quantity, subTotal: $subTotal, discounted: $discounted, unitPrice: $unitPrice, productId: $productId, note: $note, size: $size, additionPrice: $additionPrice, optionItemNames: $optionItemNames, thumbnailUrl: $thumbnailUrl, itemStock: $itemStock, reviewed: $reviewed)';
}


}

/// @nodoc
abstract mixin class $Order2ItemDtoCopyWith<$Res>  {
  factory $Order2ItemDtoCopyWith(Order2ItemDto value, $Res Function(Order2ItemDto) _then) = _$Order2ItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int quantity,@DecimalConverter() Decimal subTotal,@DecimalConverter() Decimal discounted,@DecimalConverter() Decimal unitPrice, String productId, String? note, String size,@DecimalConverter() Decimal additionPrice, List<String> optionItemNames, String? thumbnailUrl, ItemStock? itemStock, bool reviewed
});


$ItemStockCopyWith<$Res>? get itemStock;

}
/// @nodoc
class _$Order2ItemDtoCopyWithImpl<$Res>
    implements $Order2ItemDtoCopyWith<$Res> {
  _$Order2ItemDtoCopyWithImpl(this._self, this._then);

  final Order2ItemDto _self;
  final $Res Function(Order2ItemDto) _then;

/// Create a copy of Order2ItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? subTotal = null,Object? discounted = null,Object? unitPrice = null,Object? productId = null,Object? note = freezed,Object? size = null,Object? additionPrice = null,Object? optionItemNames = null,Object? thumbnailUrl = freezed,Object? itemStock = freezed,Object? reviewed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as Decimal,discounted: null == discounted ? _self.discounted : discounted // ignore: cast_nullable_to_non_nullable
as Decimal,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,additionPrice: null == additionPrice ? _self.additionPrice : additionPrice // ignore: cast_nullable_to_non_nullable
as Decimal,optionItemNames: null == optionItemNames ? _self.optionItemNames : optionItemNames // ignore: cast_nullable_to_non_nullable
as List<String>,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,itemStock: freezed == itemStock ? _self.itemStock : itemStock // ignore: cast_nullable_to_non_nullable
as ItemStock?,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Order2ItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemStockCopyWith<$Res>? get itemStock {
    if (_self.itemStock == null) {
    return null;
  }

  return $ItemStockCopyWith<$Res>(_self.itemStock!, (value) {
    return _then(_self.copyWith(itemStock: value));
  });
}
}


/// Adds pattern-matching-related methods to [Order2ItemDto].
extension Order2ItemDtoPatterns on Order2ItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order2ItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order2ItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order2ItemDto value)  $default,){
final _that = this;
switch (_that) {
case _Order2ItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order2ItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _Order2ItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int quantity, @DecimalConverter()  Decimal subTotal, @DecimalConverter()  Decimal discounted, @DecimalConverter()  Decimal unitPrice,  String productId,  String? note,  String size, @DecimalConverter()  Decimal additionPrice,  List<String> optionItemNames,  String? thumbnailUrl,  ItemStock? itemStock,  bool reviewed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order2ItemDto() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.subTotal,_that.discounted,_that.unitPrice,_that.productId,_that.note,_that.size,_that.additionPrice,_that.optionItemNames,_that.thumbnailUrl,_that.itemStock,_that.reviewed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int quantity, @DecimalConverter()  Decimal subTotal, @DecimalConverter()  Decimal discounted, @DecimalConverter()  Decimal unitPrice,  String productId,  String? note,  String size, @DecimalConverter()  Decimal additionPrice,  List<String> optionItemNames,  String? thumbnailUrl,  ItemStock? itemStock,  bool reviewed)  $default,) {final _that = this;
switch (_that) {
case _Order2ItemDto():
return $default(_that.id,_that.name,_that.quantity,_that.subTotal,_that.discounted,_that.unitPrice,_that.productId,_that.note,_that.size,_that.additionPrice,_that.optionItemNames,_that.thumbnailUrl,_that.itemStock,_that.reviewed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int quantity, @DecimalConverter()  Decimal subTotal, @DecimalConverter()  Decimal discounted, @DecimalConverter()  Decimal unitPrice,  String productId,  String? note,  String size, @DecimalConverter()  Decimal additionPrice,  List<String> optionItemNames,  String? thumbnailUrl,  ItemStock? itemStock,  bool reviewed)?  $default,) {final _that = this;
switch (_that) {
case _Order2ItemDto() when $default != null:
return $default(_that.id,_that.name,_that.quantity,_that.subTotal,_that.discounted,_that.unitPrice,_that.productId,_that.note,_that.size,_that.additionPrice,_that.optionItemNames,_that.thumbnailUrl,_that.itemStock,_that.reviewed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order2ItemDto implements Order2ItemDto {
  const _Order2ItemDto({required this.id, required this.name, required this.quantity, @DecimalConverter() required this.subTotal, @DecimalConverter() required this.discounted, @DecimalConverter() required this.unitPrice, required this.productId, this.note, required this.size, @DecimalConverter() required this.additionPrice, final  List<String> optionItemNames = const [], this.thumbnailUrl, this.itemStock, this.reviewed = false}): _optionItemNames = optionItemNames;
  factory _Order2ItemDto.fromJson(Map<String, dynamic> json) => _$Order2ItemDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int quantity;
@override@DecimalConverter() final  Decimal subTotal;
@override@DecimalConverter() final  Decimal discounted;
@override@DecimalConverter() final  Decimal unitPrice;
@override final  String productId;
@override final  String? note;
@override final  String size;
@override@DecimalConverter() final  Decimal additionPrice;
 final  List<String> _optionItemNames;
@override@JsonKey() List<String> get optionItemNames {
  if (_optionItemNames is EqualUnmodifiableListView) return _optionItemNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_optionItemNames);
}

@override final  String? thumbnailUrl;
@override final  ItemStock? itemStock;
// True once this order line has a review; it can't be reviewed again.
@override@JsonKey() final  bool reviewed;

/// Create a copy of Order2ItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Order2ItemDtoCopyWith<_Order2ItemDto> get copyWith => __$Order2ItemDtoCopyWithImpl<_Order2ItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$Order2ItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order2ItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.discounted, discounted) || other.discounted == discounted)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.note, note) || other.note == note)&&(identical(other.size, size) || other.size == size)&&(identical(other.additionPrice, additionPrice) || other.additionPrice == additionPrice)&&const DeepCollectionEquality().equals(other._optionItemNames, _optionItemNames)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.itemStock, itemStock) || other.itemStock == itemStock)&&(identical(other.reviewed, reviewed) || other.reviewed == reviewed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,quantity,subTotal,discounted,unitPrice,productId,note,size,additionPrice,const DeepCollectionEquality().hash(_optionItemNames),thumbnailUrl,itemStock,reviewed);

@override
String toString() {
  return 'Order2ItemDto(id: $id, name: $name, quantity: $quantity, subTotal: $subTotal, discounted: $discounted, unitPrice: $unitPrice, productId: $productId, note: $note, size: $size, additionPrice: $additionPrice, optionItemNames: $optionItemNames, thumbnailUrl: $thumbnailUrl, itemStock: $itemStock, reviewed: $reviewed)';
}


}

/// @nodoc
abstract mixin class _$Order2ItemDtoCopyWith<$Res> implements $Order2ItemDtoCopyWith<$Res> {
  factory _$Order2ItemDtoCopyWith(_Order2ItemDto value, $Res Function(_Order2ItemDto) _then) = __$Order2ItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int quantity,@DecimalConverter() Decimal subTotal,@DecimalConverter() Decimal discounted,@DecimalConverter() Decimal unitPrice, String productId, String? note, String size,@DecimalConverter() Decimal additionPrice, List<String> optionItemNames, String? thumbnailUrl, ItemStock? itemStock, bool reviewed
});


@override $ItemStockCopyWith<$Res>? get itemStock;

}
/// @nodoc
class __$Order2ItemDtoCopyWithImpl<$Res>
    implements _$Order2ItemDtoCopyWith<$Res> {
  __$Order2ItemDtoCopyWithImpl(this._self, this._then);

  final _Order2ItemDto _self;
  final $Res Function(_Order2ItemDto) _then;

/// Create a copy of Order2ItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? quantity = null,Object? subTotal = null,Object? discounted = null,Object? unitPrice = null,Object? productId = null,Object? note = freezed,Object? size = null,Object? additionPrice = null,Object? optionItemNames = null,Object? thumbnailUrl = freezed,Object? itemStock = freezed,Object? reviewed = null,}) {
  return _then(_Order2ItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as Decimal,discounted: null == discounted ? _self.discounted : discounted // ignore: cast_nullable_to_non_nullable
as Decimal,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,additionPrice: null == additionPrice ? _self.additionPrice : additionPrice // ignore: cast_nullable_to_non_nullable
as Decimal,optionItemNames: null == optionItemNames ? _self._optionItemNames : optionItemNames // ignore: cast_nullable_to_non_nullable
as List<String>,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,itemStock: freezed == itemStock ? _self.itemStock : itemStock // ignore: cast_nullable_to_non_nullable
as ItemStock?,reviewed: null == reviewed ? _self.reviewed : reviewed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Order2ItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemStockCopyWith<$Res>? get itemStock {
    if (_self.itemStock == null) {
    return null;
  }

  return $ItemStockCopyWith<$Res>(_self.itemStock!, (value) {
    return _then(_self.copyWith(itemStock: value));
  });
}
}

// dart format on
