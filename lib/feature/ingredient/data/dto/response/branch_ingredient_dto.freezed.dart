// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_ingredient_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BranchIngredientDto {

 IngredientDto get ingredient;@DecimalConverter() Decimal get quantity; String get status;
/// Create a copy of BranchIngredientDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchIngredientDtoCopyWith<BranchIngredientDto> get copyWith => _$BranchIngredientDtoCopyWithImpl<BranchIngredientDto>(this as BranchIngredientDto, _$identity);

  /// Serializes this BranchIngredientDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchIngredientDto&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ingredient,quantity,status);

@override
String toString() {
  return 'BranchIngredientDto(ingredient: $ingredient, quantity: $quantity, status: $status)';
}


}

/// @nodoc
abstract mixin class $BranchIngredientDtoCopyWith<$Res>  {
  factory $BranchIngredientDtoCopyWith(BranchIngredientDto value, $Res Function(BranchIngredientDto) _then) = _$BranchIngredientDtoCopyWithImpl;
@useResult
$Res call({
 IngredientDto ingredient,@DecimalConverter() Decimal quantity, String status
});


$IngredientDtoCopyWith<$Res> get ingredient;

}
/// @nodoc
class _$BranchIngredientDtoCopyWithImpl<$Res>
    implements $BranchIngredientDtoCopyWith<$Res> {
  _$BranchIngredientDtoCopyWithImpl(this._self, this._then);

  final BranchIngredientDto _self;
  final $Res Function(BranchIngredientDto) _then;

/// Create a copy of BranchIngredientDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredient = null,Object? quantity = null,Object? status = null,}) {
  return _then(_self.copyWith(
ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as IngredientDto,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of BranchIngredientDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res> get ingredient {
  
  return $IngredientDtoCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}


/// Adds pattern-matching-related methods to [BranchIngredientDto].
extension BranchIngredientDtoPatterns on BranchIngredientDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchIngredientDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchIngredientDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchIngredientDto value)  $default,){
final _that = this;
switch (_that) {
case _BranchIngredientDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchIngredientDto value)?  $default,){
final _that = this;
switch (_that) {
case _BranchIngredientDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientDto ingredient, @DecimalConverter()  Decimal quantity,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchIngredientDto() when $default != null:
return $default(_that.ingredient,_that.quantity,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientDto ingredient, @DecimalConverter()  Decimal quantity,  String status)  $default,) {final _that = this;
switch (_that) {
case _BranchIngredientDto():
return $default(_that.ingredient,_that.quantity,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientDto ingredient, @DecimalConverter()  Decimal quantity,  String status)?  $default,) {final _that = this;
switch (_that) {
case _BranchIngredientDto() when $default != null:
return $default(_that.ingredient,_that.quantity,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BranchIngredientDto implements BranchIngredientDto {
  const _BranchIngredientDto({required this.ingredient, @DecimalConverter() required this.quantity, required this.status});
  factory _BranchIngredientDto.fromJson(Map<String, dynamic> json) => _$BranchIngredientDtoFromJson(json);

@override final  IngredientDto ingredient;
@override@DecimalConverter() final  Decimal quantity;
@override final  String status;

/// Create a copy of BranchIngredientDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchIngredientDtoCopyWith<_BranchIngredientDto> get copyWith => __$BranchIngredientDtoCopyWithImpl<_BranchIngredientDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BranchIngredientDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchIngredientDto&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ingredient,quantity,status);

@override
String toString() {
  return 'BranchIngredientDto(ingredient: $ingredient, quantity: $quantity, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BranchIngredientDtoCopyWith<$Res> implements $BranchIngredientDtoCopyWith<$Res> {
  factory _$BranchIngredientDtoCopyWith(_BranchIngredientDto value, $Res Function(_BranchIngredientDto) _then) = __$BranchIngredientDtoCopyWithImpl;
@override @useResult
$Res call({
 IngredientDto ingredient,@DecimalConverter() Decimal quantity, String status
});


@override $IngredientDtoCopyWith<$Res> get ingredient;

}
/// @nodoc
class __$BranchIngredientDtoCopyWithImpl<$Res>
    implements _$BranchIngredientDtoCopyWith<$Res> {
  __$BranchIngredientDtoCopyWithImpl(this._self, this._then);

  final _BranchIngredientDto _self;
  final $Res Function(_BranchIngredientDto) _then;

/// Create a copy of BranchIngredientDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredient = null,Object? quantity = null,Object? status = null,}) {
  return _then(_BranchIngredientDto(
ingredient: null == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as IngredientDto,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of BranchIngredientDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res> get ingredient {
  
  return $IngredientDtoCopyWith<$Res>(_self.ingredient, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}

// dart format on
