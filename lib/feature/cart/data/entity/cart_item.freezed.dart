// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartItem {

 String get productId; String get name;// snapshot for display
 String get unitPrice;// store Decimal as String to avoid float errors
 String? get imageUrl; int get quantity; String? get note; String? get sizeId; String? get sizeName;@DecimalConverter() Decimal get additionPrice; List<OptionChoices> get ls;
/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemCopyWith<CartItem> get copyWith => _$CartItemCopyWithImpl<CartItem>(this as CartItem, _$identity);

  /// Serializes this CartItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.note, note) || other.note == note)&&(identical(other.sizeId, sizeId) || other.sizeId == sizeId)&&(identical(other.sizeName, sizeName) || other.sizeName == sizeName)&&(identical(other.additionPrice, additionPrice) || other.additionPrice == additionPrice)&&const DeepCollectionEquality().equals(other.ls, ls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,name,unitPrice,imageUrl,quantity,note,sizeId,sizeName,additionPrice,const DeepCollectionEquality().hash(ls));

@override
String toString() {
  return 'CartItem(productId: $productId, name: $name, unitPrice: $unitPrice, imageUrl: $imageUrl, quantity: $quantity, note: $note, sizeId: $sizeId, sizeName: $sizeName, additionPrice: $additionPrice, ls: $ls)';
}


}

/// @nodoc
abstract mixin class $CartItemCopyWith<$Res>  {
  factory $CartItemCopyWith(CartItem value, $Res Function(CartItem) _then) = _$CartItemCopyWithImpl;
@useResult
$Res call({
 String productId, String name, String unitPrice, String? imageUrl, int quantity, String? note, String? sizeId, String? sizeName,@DecimalConverter() Decimal additionPrice, List<OptionChoices> ls
});




}
/// @nodoc
class _$CartItemCopyWithImpl<$Res>
    implements $CartItemCopyWith<$Res> {
  _$CartItemCopyWithImpl(this._self, this._then);

  final CartItem _self;
  final $Res Function(CartItem) _then;

/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? name = null,Object? unitPrice = null,Object? imageUrl = freezed,Object? quantity = null,Object? note = freezed,Object? sizeId = freezed,Object? sizeName = freezed,Object? additionPrice = null,Object? ls = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,sizeId: freezed == sizeId ? _self.sizeId : sizeId // ignore: cast_nullable_to_non_nullable
as String?,sizeName: freezed == sizeName ? _self.sizeName : sizeName // ignore: cast_nullable_to_non_nullable
as String?,additionPrice: null == additionPrice ? _self.additionPrice : additionPrice // ignore: cast_nullable_to_non_nullable
as Decimal,ls: null == ls ? _self.ls : ls // ignore: cast_nullable_to_non_nullable
as List<OptionChoices>,
  ));
}

}


/// Adds pattern-matching-related methods to [CartItem].
extension CartItemPatterns on CartItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartItem value)  $default,){
final _that = this;
switch (_that) {
case _CartItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartItem value)?  $default,){
final _that = this;
switch (_that) {
case _CartItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String name,  String unitPrice,  String? imageUrl,  int quantity,  String? note,  String? sizeId,  String? sizeName, @DecimalConverter()  Decimal additionPrice,  List<OptionChoices> ls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartItem() when $default != null:
return $default(_that.productId,_that.name,_that.unitPrice,_that.imageUrl,_that.quantity,_that.note,_that.sizeId,_that.sizeName,_that.additionPrice,_that.ls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String name,  String unitPrice,  String? imageUrl,  int quantity,  String? note,  String? sizeId,  String? sizeName, @DecimalConverter()  Decimal additionPrice,  List<OptionChoices> ls)  $default,) {final _that = this;
switch (_that) {
case _CartItem():
return $default(_that.productId,_that.name,_that.unitPrice,_that.imageUrl,_that.quantity,_that.note,_that.sizeId,_that.sizeName,_that.additionPrice,_that.ls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String name,  String unitPrice,  String? imageUrl,  int quantity,  String? note,  String? sizeId,  String? sizeName, @DecimalConverter()  Decimal additionPrice,  List<OptionChoices> ls)?  $default,) {final _that = this;
switch (_that) {
case _CartItem() when $default != null:
return $default(_that.productId,_that.name,_that.unitPrice,_that.imageUrl,_that.quantity,_that.note,_that.sizeId,_that.sizeName,_that.additionPrice,_that.ls);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CartItem extends CartItem {
  const _CartItem({required this.productId, required this.name, required this.unitPrice, this.imageUrl, required this.quantity, this.note, this.sizeId, this.sizeName, @DecimalConverter() required this.additionPrice, final  List<OptionChoices> ls = const []}): _ls = ls,super._();
  factory _CartItem.fromJson(Map<String, dynamic> json) => _$CartItemFromJson(json);

@override final  String productId;
@override final  String name;
// snapshot for display
@override final  String unitPrice;
// store Decimal as String to avoid float errors
@override final  String? imageUrl;
@override final  int quantity;
@override final  String? note;
@override final  String? sizeId;
@override final  String? sizeName;
@override@DecimalConverter() final  Decimal additionPrice;
 final  List<OptionChoices> _ls;
@override@JsonKey() List<OptionChoices> get ls {
  if (_ls is EqualUnmodifiableListView) return _ls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ls);
}


/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartItemCopyWith<_CartItem> get copyWith => __$CartItemCopyWithImpl<_CartItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.note, note) || other.note == note)&&(identical(other.sizeId, sizeId) || other.sizeId == sizeId)&&(identical(other.sizeName, sizeName) || other.sizeName == sizeName)&&(identical(other.additionPrice, additionPrice) || other.additionPrice == additionPrice)&&const DeepCollectionEquality().equals(other._ls, _ls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,name,unitPrice,imageUrl,quantity,note,sizeId,sizeName,additionPrice,const DeepCollectionEquality().hash(_ls));

@override
String toString() {
  return 'CartItem(productId: $productId, name: $name, unitPrice: $unitPrice, imageUrl: $imageUrl, quantity: $quantity, note: $note, sizeId: $sizeId, sizeName: $sizeName, additionPrice: $additionPrice, ls: $ls)';
}


}

/// @nodoc
abstract mixin class _$CartItemCopyWith<$Res> implements $CartItemCopyWith<$Res> {
  factory _$CartItemCopyWith(_CartItem value, $Res Function(_CartItem) _then) = __$CartItemCopyWithImpl;
@override @useResult
$Res call({
 String productId, String name, String unitPrice, String? imageUrl, int quantity, String? note, String? sizeId, String? sizeName,@DecimalConverter() Decimal additionPrice, List<OptionChoices> ls
});




}
/// @nodoc
class __$CartItemCopyWithImpl<$Res>
    implements _$CartItemCopyWith<$Res> {
  __$CartItemCopyWithImpl(this._self, this._then);

  final _CartItem _self;
  final $Res Function(_CartItem) _then;

/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? name = null,Object? unitPrice = null,Object? imageUrl = freezed,Object? quantity = null,Object? note = freezed,Object? sizeId = freezed,Object? sizeName = freezed,Object? additionPrice = null,Object? ls = null,}) {
  return _then(_CartItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,sizeId: freezed == sizeId ? _self.sizeId : sizeId // ignore: cast_nullable_to_non_nullable
as String?,sizeName: freezed == sizeName ? _self.sizeName : sizeName // ignore: cast_nullable_to_non_nullable
as String?,additionPrice: null == additionPrice ? _self.additionPrice : additionPrice // ignore: cast_nullable_to_non_nullable
as Decimal,ls: null == ls ? _self._ls : ls // ignore: cast_nullable_to_non_nullable
as List<OptionChoices>,
  ));
}


}


/// @nodoc
mixin _$OptionChoices {

 String get optionId; String get optionName; String get itemId; String get itemName;
/// Create a copy of OptionChoices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionChoicesCopyWith<OptionChoices> get copyWith => _$OptionChoicesCopyWithImpl<OptionChoices>(this as OptionChoices, _$identity);

  /// Serializes this OptionChoices to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OptionChoices&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.optionName, optionName) || other.optionName == optionName)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,optionId,optionName,itemId,itemName);

@override
String toString() {
  return 'OptionChoices(optionId: $optionId, optionName: $optionName, itemId: $itemId, itemName: $itemName)';
}


}

/// @nodoc
abstract mixin class $OptionChoicesCopyWith<$Res>  {
  factory $OptionChoicesCopyWith(OptionChoices value, $Res Function(OptionChoices) _then) = _$OptionChoicesCopyWithImpl;
@useResult
$Res call({
 String optionId, String optionName, String itemId, String itemName
});




}
/// @nodoc
class _$OptionChoicesCopyWithImpl<$Res>
    implements $OptionChoicesCopyWith<$Res> {
  _$OptionChoicesCopyWithImpl(this._self, this._then);

  final OptionChoices _self;
  final $Res Function(OptionChoices) _then;

/// Create a copy of OptionChoices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? optionId = null,Object? optionName = null,Object? itemId = null,Object? itemName = null,}) {
  return _then(_self.copyWith(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as String,optionName: null == optionName ? _self.optionName : optionName // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OptionChoices].
extension OptionChoicesPatterns on OptionChoices {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OptionChoices value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OptionChoices() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OptionChoices value)  $default,){
final _that = this;
switch (_that) {
case _OptionChoices():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OptionChoices value)?  $default,){
final _that = this;
switch (_that) {
case _OptionChoices() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String optionId,  String optionName,  String itemId,  String itemName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OptionChoices() when $default != null:
return $default(_that.optionId,_that.optionName,_that.itemId,_that.itemName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String optionId,  String optionName,  String itemId,  String itemName)  $default,) {final _that = this;
switch (_that) {
case _OptionChoices():
return $default(_that.optionId,_that.optionName,_that.itemId,_that.itemName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String optionId,  String optionName,  String itemId,  String itemName)?  $default,) {final _that = this;
switch (_that) {
case _OptionChoices() when $default != null:
return $default(_that.optionId,_that.optionName,_that.itemId,_that.itemName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OptionChoices implements OptionChoices {
  const _OptionChoices({required this.optionId, required this.optionName, required this.itemId, required this.itemName});
  factory _OptionChoices.fromJson(Map<String, dynamic> json) => _$OptionChoicesFromJson(json);

@override final  String optionId;
@override final  String optionName;
@override final  String itemId;
@override final  String itemName;

/// Create a copy of OptionChoices
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionChoicesCopyWith<_OptionChoices> get copyWith => __$OptionChoicesCopyWithImpl<_OptionChoices>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OptionChoicesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OptionChoices&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.optionName, optionName) || other.optionName == optionName)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.itemName, itemName) || other.itemName == itemName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,optionId,optionName,itemId,itemName);

@override
String toString() {
  return 'OptionChoices(optionId: $optionId, optionName: $optionName, itemId: $itemId, itemName: $itemName)';
}


}

/// @nodoc
abstract mixin class _$OptionChoicesCopyWith<$Res> implements $OptionChoicesCopyWith<$Res> {
  factory _$OptionChoicesCopyWith(_OptionChoices value, $Res Function(_OptionChoices) _then) = __$OptionChoicesCopyWithImpl;
@override @useResult
$Res call({
 String optionId, String optionName, String itemId, String itemName
});




}
/// @nodoc
class __$OptionChoicesCopyWithImpl<$Res>
    implements _$OptionChoicesCopyWith<$Res> {
  __$OptionChoicesCopyWithImpl(this._self, this._then);

  final _OptionChoices _self;
  final $Res Function(_OptionChoices) _then;

/// Create a copy of OptionChoices
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? optionId = null,Object? optionName = null,Object? itemId = null,Object? itemName = null,}) {
  return _then(_OptionChoices(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as String,optionName: null == optionName ? _self.optionName : optionName // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
