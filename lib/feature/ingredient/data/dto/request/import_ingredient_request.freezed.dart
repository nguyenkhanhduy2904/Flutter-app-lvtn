// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_ingredient_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImportIngredientRequest {

 String get ingredientId; String get branchId;@DecimalConverter() Decimal get quantity;
/// Create a copy of ImportIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportIngredientRequestCopyWith<ImportIngredientRequest> get copyWith => _$ImportIngredientRequestCopyWithImpl<ImportIngredientRequest>(this as ImportIngredientRequest, _$identity);

  /// Serializes this ImportIngredientRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportIngredientRequest&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ingredientId,branchId,quantity);

@override
String toString() {
  return 'ImportIngredientRequest(ingredientId: $ingredientId, branchId: $branchId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $ImportIngredientRequestCopyWith<$Res>  {
  factory $ImportIngredientRequestCopyWith(ImportIngredientRequest value, $Res Function(ImportIngredientRequest) _then) = _$ImportIngredientRequestCopyWithImpl;
@useResult
$Res call({
 String ingredientId, String branchId,@DecimalConverter() Decimal quantity
});




}
/// @nodoc
class _$ImportIngredientRequestCopyWithImpl<$Res>
    implements $ImportIngredientRequestCopyWith<$Res> {
  _$ImportIngredientRequestCopyWithImpl(this._self, this._then);

  final ImportIngredientRequest _self;
  final $Res Function(ImportIngredientRequest) _then;

/// Create a copy of ImportIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredientId = null,Object? branchId = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportIngredientRequest].
extension ImportIngredientRequestPatterns on ImportIngredientRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportIngredientRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportIngredientRequest value)  $default,){
final _that = this;
switch (_that) {
case _ImportIngredientRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportIngredientRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ImportIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ingredientId,  String branchId, @DecimalConverter()  Decimal quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportIngredientRequest() when $default != null:
return $default(_that.ingredientId,_that.branchId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ingredientId,  String branchId, @DecimalConverter()  Decimal quantity)  $default,) {final _that = this;
switch (_that) {
case _ImportIngredientRequest():
return $default(_that.ingredientId,_that.branchId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ingredientId,  String branchId, @DecimalConverter()  Decimal quantity)?  $default,) {final _that = this;
switch (_that) {
case _ImportIngredientRequest() when $default != null:
return $default(_that.ingredientId,_that.branchId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportIngredientRequest implements ImportIngredientRequest {
  const _ImportIngredientRequest({required this.ingredientId, required this.branchId, @DecimalConverter() required this.quantity});
  factory _ImportIngredientRequest.fromJson(Map<String, dynamic> json) => _$ImportIngredientRequestFromJson(json);

@override final  String ingredientId;
@override final  String branchId;
@override@DecimalConverter() final  Decimal quantity;

/// Create a copy of ImportIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportIngredientRequestCopyWith<_ImportIngredientRequest> get copyWith => __$ImportIngredientRequestCopyWithImpl<_ImportIngredientRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportIngredientRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportIngredientRequest&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ingredientId,branchId,quantity);

@override
String toString() {
  return 'ImportIngredientRequest(ingredientId: $ingredientId, branchId: $branchId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ImportIngredientRequestCopyWith<$Res> implements $ImportIngredientRequestCopyWith<$Res> {
  factory _$ImportIngredientRequestCopyWith(_ImportIngredientRequest value, $Res Function(_ImportIngredientRequest) _then) = __$ImportIngredientRequestCopyWithImpl;
@override @useResult
$Res call({
 String ingredientId, String branchId,@DecimalConverter() Decimal quantity
});




}
/// @nodoc
class __$ImportIngredientRequestCopyWithImpl<$Res>
    implements _$ImportIngredientRequestCopyWith<$Res> {
  __$ImportIngredientRequestCopyWithImpl(this._self, this._then);

  final _ImportIngredientRequest _self;
  final $Res Function(_ImportIngredientRequest) _then;

/// Create a copy of ImportIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredientId = null,Object? branchId = null,Object? quantity = null,}) {
  return _then(_ImportIngredientRequest(
ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}

// dart format on
