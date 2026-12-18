// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_stock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemStock {

 bool get enoughIngredient; List<String?> get missingIngredients;
/// Create a copy of ItemStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemStockCopyWith<ItemStock> get copyWith => _$ItemStockCopyWithImpl<ItemStock>(this as ItemStock, _$identity);

  /// Serializes this ItemStock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemStock&&(identical(other.enoughIngredient, enoughIngredient) || other.enoughIngredient == enoughIngredient)&&const DeepCollectionEquality().equals(other.missingIngredients, missingIngredients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enoughIngredient,const DeepCollectionEquality().hash(missingIngredients));

@override
String toString() {
  return 'ItemStock(enoughIngredient: $enoughIngredient, missingIngredients: $missingIngredients)';
}


}

/// @nodoc
abstract mixin class $ItemStockCopyWith<$Res>  {
  factory $ItemStockCopyWith(ItemStock value, $Res Function(ItemStock) _then) = _$ItemStockCopyWithImpl;
@useResult
$Res call({
 bool enoughIngredient, List<String?> missingIngredients
});




}
/// @nodoc
class _$ItemStockCopyWithImpl<$Res>
    implements $ItemStockCopyWith<$Res> {
  _$ItemStockCopyWithImpl(this._self, this._then);

  final ItemStock _self;
  final $Res Function(ItemStock) _then;

/// Create a copy of ItemStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enoughIngredient = null,Object? missingIngredients = null,}) {
  return _then(_self.copyWith(
enoughIngredient: null == enoughIngredient ? _self.enoughIngredient : enoughIngredient // ignore: cast_nullable_to_non_nullable
as bool,missingIngredients: null == missingIngredients ? _self.missingIngredients : missingIngredients // ignore: cast_nullable_to_non_nullable
as List<String?>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemStock].
extension ItemStockPatterns on ItemStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemStock value)  $default,){
final _that = this;
switch (_that) {
case _ItemStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemStock value)?  $default,){
final _that = this;
switch (_that) {
case _ItemStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enoughIngredient,  List<String?> missingIngredients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemStock() when $default != null:
return $default(_that.enoughIngredient,_that.missingIngredients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enoughIngredient,  List<String?> missingIngredients)  $default,) {final _that = this;
switch (_that) {
case _ItemStock():
return $default(_that.enoughIngredient,_that.missingIngredients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enoughIngredient,  List<String?> missingIngredients)?  $default,) {final _that = this;
switch (_that) {
case _ItemStock() when $default != null:
return $default(_that.enoughIngredient,_that.missingIngredients);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemStock implements ItemStock {
  const _ItemStock({required this.enoughIngredient, required final  List<String?> missingIngredients}): _missingIngredients = missingIngredients;
  factory _ItemStock.fromJson(Map<String, dynamic> json) => _$ItemStockFromJson(json);

@override final  bool enoughIngredient;
 final  List<String?> _missingIngredients;
@override List<String?> get missingIngredients {
  if (_missingIngredients is EqualUnmodifiableListView) return _missingIngredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missingIngredients);
}


/// Create a copy of ItemStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemStockCopyWith<_ItemStock> get copyWith => __$ItemStockCopyWithImpl<_ItemStock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemStockToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemStock&&(identical(other.enoughIngredient, enoughIngredient) || other.enoughIngredient == enoughIngredient)&&const DeepCollectionEquality().equals(other._missingIngredients, _missingIngredients));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enoughIngredient,const DeepCollectionEquality().hash(_missingIngredients));

@override
String toString() {
  return 'ItemStock(enoughIngredient: $enoughIngredient, missingIngredients: $missingIngredients)';
}


}

/// @nodoc
abstract mixin class _$ItemStockCopyWith<$Res> implements $ItemStockCopyWith<$Res> {
  factory _$ItemStockCopyWith(_ItemStock value, $Res Function(_ItemStock) _then) = __$ItemStockCopyWithImpl;
@override @useResult
$Res call({
 bool enoughIngredient, List<String?> missingIngredients
});




}
/// @nodoc
class __$ItemStockCopyWithImpl<$Res>
    implements _$ItemStockCopyWith<$Res> {
  __$ItemStockCopyWithImpl(this._self, this._then);

  final _ItemStock _self;
  final $Res Function(_ItemStock) _then;

/// Create a copy of ItemStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enoughIngredient = null,Object? missingIngredients = null,}) {
  return _then(_ItemStock(
enoughIngredient: null == enoughIngredient ? _self.enoughIngredient : enoughIngredient // ignore: cast_nullable_to_non_nullable
as bool,missingIngredients: null == missingIngredients ? _self._missingIngredients : missingIngredients // ignore: cast_nullable_to_non_nullable
as List<String?>,
  ));
}


}

// dart format on
