// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartItemRequestDto {

 String get lineId;// lineId in FE so we can point what wrong
 String get productId; int get quantity; String? get note; String get sizeId; List<String?> get optionItemIds;
/// Create a copy of CartItemRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemRequestDtoCopyWith<CartItemRequestDto> get copyWith => _$CartItemRequestDtoCopyWithImpl<CartItemRequestDto>(this as CartItemRequestDto, _$identity);

  /// Serializes this CartItemRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItemRequestDto&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.note, note) || other.note == note)&&(identical(other.sizeId, sizeId) || other.sizeId == sizeId)&&const DeepCollectionEquality().equals(other.optionItemIds, optionItemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineId,productId,quantity,note,sizeId,const DeepCollectionEquality().hash(optionItemIds));

@override
String toString() {
  return 'CartItemRequestDto(lineId: $lineId, productId: $productId, quantity: $quantity, note: $note, sizeId: $sizeId, optionItemIds: $optionItemIds)';
}


}

/// @nodoc
abstract mixin class $CartItemRequestDtoCopyWith<$Res>  {
  factory $CartItemRequestDtoCopyWith(CartItemRequestDto value, $Res Function(CartItemRequestDto) _then) = _$CartItemRequestDtoCopyWithImpl;
@useResult
$Res call({
 String lineId, String productId, int quantity, String? note, String sizeId, List<String?> optionItemIds
});




}
/// @nodoc
class _$CartItemRequestDtoCopyWithImpl<$Res>
    implements $CartItemRequestDtoCopyWith<$Res> {
  _$CartItemRequestDtoCopyWithImpl(this._self, this._then);

  final CartItemRequestDto _self;
  final $Res Function(CartItemRequestDto) _then;

/// Create a copy of CartItemRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lineId = null,Object? productId = null,Object? quantity = null,Object? note = freezed,Object? sizeId = null,Object? optionItemIds = null,}) {
  return _then(_self.copyWith(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,sizeId: null == sizeId ? _self.sizeId : sizeId // ignore: cast_nullable_to_non_nullable
as String,optionItemIds: null == optionItemIds ? _self.optionItemIds : optionItemIds // ignore: cast_nullable_to_non_nullable
as List<String?>,
  ));
}

}


/// Adds pattern-matching-related methods to [CartItemRequestDto].
extension CartItemRequestDtoPatterns on CartItemRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartItemRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartItemRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartItemRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _CartItemRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartItemRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _CartItemRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lineId,  String productId,  int quantity,  String? note,  String sizeId,  List<String?> optionItemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartItemRequestDto() when $default != null:
return $default(_that.lineId,_that.productId,_that.quantity,_that.note,_that.sizeId,_that.optionItemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lineId,  String productId,  int quantity,  String? note,  String sizeId,  List<String?> optionItemIds)  $default,) {final _that = this;
switch (_that) {
case _CartItemRequestDto():
return $default(_that.lineId,_that.productId,_that.quantity,_that.note,_that.sizeId,_that.optionItemIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lineId,  String productId,  int quantity,  String? note,  String sizeId,  List<String?> optionItemIds)?  $default,) {final _that = this;
switch (_that) {
case _CartItemRequestDto() when $default != null:
return $default(_that.lineId,_that.productId,_that.quantity,_that.note,_that.sizeId,_that.optionItemIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartItemRequestDto implements CartItemRequestDto {
  const _CartItemRequestDto({required this.lineId, required this.productId, required this.quantity, this.note, required this.sizeId, required final  List<String?> optionItemIds}): _optionItemIds = optionItemIds;
  factory _CartItemRequestDto.fromJson(Map<String, dynamic> json) => _$CartItemRequestDtoFromJson(json);

@override final  String lineId;
// lineId in FE so we can point what wrong
@override final  String productId;
@override final  int quantity;
@override final  String? note;
@override final  String sizeId;
 final  List<String?> _optionItemIds;
@override List<String?> get optionItemIds {
  if (_optionItemIds is EqualUnmodifiableListView) return _optionItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_optionItemIds);
}


/// Create a copy of CartItemRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartItemRequestDtoCopyWith<_CartItemRequestDto> get copyWith => __$CartItemRequestDtoCopyWithImpl<_CartItemRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartItemRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartItemRequestDto&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.note, note) || other.note == note)&&(identical(other.sizeId, sizeId) || other.sizeId == sizeId)&&const DeepCollectionEquality().equals(other._optionItemIds, _optionItemIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineId,productId,quantity,note,sizeId,const DeepCollectionEquality().hash(_optionItemIds));

@override
String toString() {
  return 'CartItemRequestDto(lineId: $lineId, productId: $productId, quantity: $quantity, note: $note, sizeId: $sizeId, optionItemIds: $optionItemIds)';
}


}

/// @nodoc
abstract mixin class _$CartItemRequestDtoCopyWith<$Res> implements $CartItemRequestDtoCopyWith<$Res> {
  factory _$CartItemRequestDtoCopyWith(_CartItemRequestDto value, $Res Function(_CartItemRequestDto) _then) = __$CartItemRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String lineId, String productId, int quantity, String? note, String sizeId, List<String?> optionItemIds
});




}
/// @nodoc
class __$CartItemRequestDtoCopyWithImpl<$Res>
    implements _$CartItemRequestDtoCopyWith<$Res> {
  __$CartItemRequestDtoCopyWithImpl(this._self, this._then);

  final _CartItemRequestDto _self;
  final $Res Function(_CartItemRequestDto) _then;

/// Create a copy of CartItemRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lineId = null,Object? productId = null,Object? quantity = null,Object? note = freezed,Object? sizeId = null,Object? optionItemIds = null,}) {
  return _then(_CartItemRequestDto(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,sizeId: null == sizeId ? _self.sizeId : sizeId // ignore: cast_nullable_to_non_nullable
as String,optionItemIds: null == optionItemIds ? _self._optionItemIds : optionItemIds // ignore: cast_nullable_to_non_nullable
as List<String?>,
  ));
}


}

// dart format on
