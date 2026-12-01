// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CartItemResponseDto {

 String get lineId; String get productId; String? get thumbnailUrl; String get productName; String get sizeName; List<String?> get optionItemNames; int get quantity; String? get note;@DecimalConverter() Decimal get unitPrice;@DecimalConverter() Decimal get lineTotal;@DecimalConverter() Decimal get reducedPrice;@DecimalConverter() Decimal get finalPrice; bool get valid; List<PreviewErrorDto?>? get errors;
/// Create a copy of CartItemResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemResponseDtoCopyWith<CartItemResponseDto> get copyWith => _$CartItemResponseDtoCopyWithImpl<CartItemResponseDto>(this as CartItemResponseDto, _$identity);

  /// Serializes this CartItemResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItemResponseDto&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.sizeName, sizeName) || other.sizeName == sizeName)&&const DeepCollectionEquality().equals(other.optionItemNames, optionItemNames)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.note, note) || other.note == note)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.lineTotal, lineTotal) || other.lineTotal == lineTotal)&&(identical(other.reducedPrice, reducedPrice) || other.reducedPrice == reducedPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.valid, valid) || other.valid == valid)&&const DeepCollectionEquality().equals(other.errors, errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineId,productId,thumbnailUrl,productName,sizeName,const DeepCollectionEquality().hash(optionItemNames),quantity,note,unitPrice,lineTotal,reducedPrice,finalPrice,valid,const DeepCollectionEquality().hash(errors));

@override
String toString() {
  return 'CartItemResponseDto(lineId: $lineId, productId: $productId, thumbnailUrl: $thumbnailUrl, productName: $productName, sizeName: $sizeName, optionItemNames: $optionItemNames, quantity: $quantity, note: $note, unitPrice: $unitPrice, lineTotal: $lineTotal, reducedPrice: $reducedPrice, finalPrice: $finalPrice, valid: $valid, errors: $errors)';
}


}

/// @nodoc
abstract mixin class $CartItemResponseDtoCopyWith<$Res>  {
  factory $CartItemResponseDtoCopyWith(CartItemResponseDto value, $Res Function(CartItemResponseDto) _then) = _$CartItemResponseDtoCopyWithImpl;
@useResult
$Res call({
 String lineId, String productId, String? thumbnailUrl, String productName, String sizeName, List<String?> optionItemNames, int quantity, String? note,@DecimalConverter() Decimal unitPrice,@DecimalConverter() Decimal lineTotal,@DecimalConverter() Decimal reducedPrice,@DecimalConverter() Decimal finalPrice, bool valid, List<PreviewErrorDto?>? errors
});




}
/// @nodoc
class _$CartItemResponseDtoCopyWithImpl<$Res>
    implements $CartItemResponseDtoCopyWith<$Res> {
  _$CartItemResponseDtoCopyWithImpl(this._self, this._then);

  final CartItemResponseDto _self;
  final $Res Function(CartItemResponseDto) _then;

/// Create a copy of CartItemResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lineId = null,Object? productId = null,Object? thumbnailUrl = freezed,Object? productName = null,Object? sizeName = null,Object? optionItemNames = null,Object? quantity = null,Object? note = freezed,Object? unitPrice = null,Object? lineTotal = null,Object? reducedPrice = null,Object? finalPrice = null,Object? valid = null,Object? errors = freezed,}) {
  return _then(_self.copyWith(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,sizeName: null == sizeName ? _self.sizeName : sizeName // ignore: cast_nullable_to_non_nullable
as String,optionItemNames: null == optionItemNames ? _self.optionItemNames : optionItemNames // ignore: cast_nullable_to_non_nullable
as List<String?>,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,lineTotal: null == lineTotal ? _self.lineTotal : lineTotal // ignore: cast_nullable_to_non_nullable
as Decimal,reducedPrice: null == reducedPrice ? _self.reducedPrice : reducedPrice // ignore: cast_nullable_to_non_nullable
as Decimal,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,errors: freezed == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<PreviewErrorDto?>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CartItemResponseDto].
extension CartItemResponseDtoPatterns on CartItemResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartItemResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartItemResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartItemResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CartItemResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartItemResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CartItemResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lineId,  String productId,  String? thumbnailUrl,  String productName,  String sizeName,  List<String?> optionItemNames,  int quantity,  String? note, @DecimalConverter()  Decimal unitPrice, @DecimalConverter()  Decimal lineTotal, @DecimalConverter()  Decimal reducedPrice, @DecimalConverter()  Decimal finalPrice,  bool valid,  List<PreviewErrorDto?>? errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartItemResponseDto() when $default != null:
return $default(_that.lineId,_that.productId,_that.thumbnailUrl,_that.productName,_that.sizeName,_that.optionItemNames,_that.quantity,_that.note,_that.unitPrice,_that.lineTotal,_that.reducedPrice,_that.finalPrice,_that.valid,_that.errors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lineId,  String productId,  String? thumbnailUrl,  String productName,  String sizeName,  List<String?> optionItemNames,  int quantity,  String? note, @DecimalConverter()  Decimal unitPrice, @DecimalConverter()  Decimal lineTotal, @DecimalConverter()  Decimal reducedPrice, @DecimalConverter()  Decimal finalPrice,  bool valid,  List<PreviewErrorDto?>? errors)  $default,) {final _that = this;
switch (_that) {
case _CartItemResponseDto():
return $default(_that.lineId,_that.productId,_that.thumbnailUrl,_that.productName,_that.sizeName,_that.optionItemNames,_that.quantity,_that.note,_that.unitPrice,_that.lineTotal,_that.reducedPrice,_that.finalPrice,_that.valid,_that.errors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lineId,  String productId,  String? thumbnailUrl,  String productName,  String sizeName,  List<String?> optionItemNames,  int quantity,  String? note, @DecimalConverter()  Decimal unitPrice, @DecimalConverter()  Decimal lineTotal, @DecimalConverter()  Decimal reducedPrice, @DecimalConverter()  Decimal finalPrice,  bool valid,  List<PreviewErrorDto?>? errors)?  $default,) {final _that = this;
switch (_that) {
case _CartItemResponseDto() when $default != null:
return $default(_that.lineId,_that.productId,_that.thumbnailUrl,_that.productName,_that.sizeName,_that.optionItemNames,_that.quantity,_that.note,_that.unitPrice,_that.lineTotal,_that.reducedPrice,_that.finalPrice,_that.valid,_that.errors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CartItemResponseDto implements CartItemResponseDto {
  const _CartItemResponseDto({required this.lineId, required this.productId, this.thumbnailUrl, required this.productName, required this.sizeName, required final  List<String?> optionItemNames, required this.quantity, this.note, @DecimalConverter() required this.unitPrice, @DecimalConverter() required this.lineTotal, @DecimalConverter() required this.reducedPrice, @DecimalConverter() required this.finalPrice, required this.valid, final  List<PreviewErrorDto?>? errors}): _optionItemNames = optionItemNames,_errors = errors;
  factory _CartItemResponseDto.fromJson(Map<String, dynamic> json) => _$CartItemResponseDtoFromJson(json);

@override final  String lineId;
@override final  String productId;
@override final  String? thumbnailUrl;
@override final  String productName;
@override final  String sizeName;
 final  List<String?> _optionItemNames;
@override List<String?> get optionItemNames {
  if (_optionItemNames is EqualUnmodifiableListView) return _optionItemNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_optionItemNames);
}

@override final  int quantity;
@override final  String? note;
@override@DecimalConverter() final  Decimal unitPrice;
@override@DecimalConverter() final  Decimal lineTotal;
@override@DecimalConverter() final  Decimal reducedPrice;
@override@DecimalConverter() final  Decimal finalPrice;
@override final  bool valid;
 final  List<PreviewErrorDto?>? _errors;
@override List<PreviewErrorDto?>? get errors {
  final value = _errors;
  if (value == null) return null;
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CartItemResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartItemResponseDtoCopyWith<_CartItemResponseDto> get copyWith => __$CartItemResponseDtoCopyWithImpl<_CartItemResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CartItemResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartItemResponseDto&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.sizeName, sizeName) || other.sizeName == sizeName)&&const DeepCollectionEquality().equals(other._optionItemNames, _optionItemNames)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.note, note) || other.note == note)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.lineTotal, lineTotal) || other.lineTotal == lineTotal)&&(identical(other.reducedPrice, reducedPrice) || other.reducedPrice == reducedPrice)&&(identical(other.finalPrice, finalPrice) || other.finalPrice == finalPrice)&&(identical(other.valid, valid) || other.valid == valid)&&const DeepCollectionEquality().equals(other._errors, _errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineId,productId,thumbnailUrl,productName,sizeName,const DeepCollectionEquality().hash(_optionItemNames),quantity,note,unitPrice,lineTotal,reducedPrice,finalPrice,valid,const DeepCollectionEquality().hash(_errors));

@override
String toString() {
  return 'CartItemResponseDto(lineId: $lineId, productId: $productId, thumbnailUrl: $thumbnailUrl, productName: $productName, sizeName: $sizeName, optionItemNames: $optionItemNames, quantity: $quantity, note: $note, unitPrice: $unitPrice, lineTotal: $lineTotal, reducedPrice: $reducedPrice, finalPrice: $finalPrice, valid: $valid, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$CartItemResponseDtoCopyWith<$Res> implements $CartItemResponseDtoCopyWith<$Res> {
  factory _$CartItemResponseDtoCopyWith(_CartItemResponseDto value, $Res Function(_CartItemResponseDto) _then) = __$CartItemResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String lineId, String productId, String? thumbnailUrl, String productName, String sizeName, List<String?> optionItemNames, int quantity, String? note,@DecimalConverter() Decimal unitPrice,@DecimalConverter() Decimal lineTotal,@DecimalConverter() Decimal reducedPrice,@DecimalConverter() Decimal finalPrice, bool valid, List<PreviewErrorDto?>? errors
});




}
/// @nodoc
class __$CartItemResponseDtoCopyWithImpl<$Res>
    implements _$CartItemResponseDtoCopyWith<$Res> {
  __$CartItemResponseDtoCopyWithImpl(this._self, this._then);

  final _CartItemResponseDto _self;
  final $Res Function(_CartItemResponseDto) _then;

/// Create a copy of CartItemResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lineId = null,Object? productId = null,Object? thumbnailUrl = freezed,Object? productName = null,Object? sizeName = null,Object? optionItemNames = null,Object? quantity = null,Object? note = freezed,Object? unitPrice = null,Object? lineTotal = null,Object? reducedPrice = null,Object? finalPrice = null,Object? valid = null,Object? errors = freezed,}) {
  return _then(_CartItemResponseDto(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,sizeName: null == sizeName ? _self.sizeName : sizeName // ignore: cast_nullable_to_non_nullable
as String,optionItemNames: null == optionItemNames ? _self._optionItemNames : optionItemNames // ignore: cast_nullable_to_non_nullable
as List<String?>,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as Decimal,lineTotal: null == lineTotal ? _self.lineTotal : lineTotal // ignore: cast_nullable_to_non_nullable
as Decimal,reducedPrice: null == reducedPrice ? _self.reducedPrice : reducedPrice // ignore: cast_nullable_to_non_nullable
as Decimal,finalPrice: null == finalPrice ? _self.finalPrice : finalPrice // ignore: cast_nullable_to_non_nullable
as Decimal,valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,errors: freezed == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<PreviewErrorDto?>?,
  ));
}


}

// dart format on
