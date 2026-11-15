// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_ingredient_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateIngredientResponse {

 IngredientDto get ingredientDto;
/// Create a copy of CreateIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateIngredientResponseCopyWith<CreateIngredientResponse> get copyWith => _$CreateIngredientResponseCopyWithImpl<CreateIngredientResponse>(this as CreateIngredientResponse, _$identity);

  /// Serializes this CreateIngredientResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateIngredientResponse&&(identical(other.ingredientDto, ingredientDto) || other.ingredientDto == ingredientDto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ingredientDto);

@override
String toString() {
  return 'CreateIngredientResponse(ingredientDto: $ingredientDto)';
}


}

/// @nodoc
abstract mixin class $CreateIngredientResponseCopyWith<$Res>  {
  factory $CreateIngredientResponseCopyWith(CreateIngredientResponse value, $Res Function(CreateIngredientResponse) _then) = _$CreateIngredientResponseCopyWithImpl;
@useResult
$Res call({
 IngredientDto ingredientDto
});


$IngredientDtoCopyWith<$Res> get ingredientDto;

}
/// @nodoc
class _$CreateIngredientResponseCopyWithImpl<$Res>
    implements $CreateIngredientResponseCopyWith<$Res> {
  _$CreateIngredientResponseCopyWithImpl(this._self, this._then);

  final CreateIngredientResponse _self;
  final $Res Function(CreateIngredientResponse) _then;

/// Create a copy of CreateIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingredientDto = null,}) {
  return _then(_self.copyWith(
ingredientDto: null == ingredientDto ? _self.ingredientDto : ingredientDto // ignore: cast_nullable_to_non_nullable
as IngredientDto,
  ));
}
/// Create a copy of CreateIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res> get ingredientDto {
  
  return $IngredientDtoCopyWith<$Res>(_self.ingredientDto, (value) {
    return _then(_self.copyWith(ingredientDto: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateIngredientResponse].
extension CreateIngredientResponsePatterns on CreateIngredientResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateIngredientResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateIngredientResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateIngredientResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreateIngredientResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateIngredientResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreateIngredientResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientDto ingredientDto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateIngredientResponse() when $default != null:
return $default(_that.ingredientDto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientDto ingredientDto)  $default,) {final _that = this;
switch (_that) {
case _CreateIngredientResponse():
return $default(_that.ingredientDto);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientDto ingredientDto)?  $default,) {final _that = this;
switch (_that) {
case _CreateIngredientResponse() when $default != null:
return $default(_that.ingredientDto);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateIngredientResponse implements CreateIngredientResponse {
  const _CreateIngredientResponse({required this.ingredientDto});
  factory _CreateIngredientResponse.fromJson(Map<String, dynamic> json) => _$CreateIngredientResponseFromJson(json);

@override final  IngredientDto ingredientDto;

/// Create a copy of CreateIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateIngredientResponseCopyWith<_CreateIngredientResponse> get copyWith => __$CreateIngredientResponseCopyWithImpl<_CreateIngredientResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateIngredientResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateIngredientResponse&&(identical(other.ingredientDto, ingredientDto) || other.ingredientDto == ingredientDto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ingredientDto);

@override
String toString() {
  return 'CreateIngredientResponse(ingredientDto: $ingredientDto)';
}


}

/// @nodoc
abstract mixin class _$CreateIngredientResponseCopyWith<$Res> implements $CreateIngredientResponseCopyWith<$Res> {
  factory _$CreateIngredientResponseCopyWith(_CreateIngredientResponse value, $Res Function(_CreateIngredientResponse) _then) = __$CreateIngredientResponseCopyWithImpl;
@override @useResult
$Res call({
 IngredientDto ingredientDto
});


@override $IngredientDtoCopyWith<$Res> get ingredientDto;

}
/// @nodoc
class __$CreateIngredientResponseCopyWithImpl<$Res>
    implements _$CreateIngredientResponseCopyWith<$Res> {
  __$CreateIngredientResponseCopyWithImpl(this._self, this._then);

  final _CreateIngredientResponse _self;
  final $Res Function(_CreateIngredientResponse) _then;

/// Create a copy of CreateIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingredientDto = null,}) {
  return _then(_CreateIngredientResponse(
ingredientDto: null == ingredientDto ? _self.ingredientDto : ingredientDto // ignore: cast_nullable_to_non_nullable
as IngredientDto,
  ));
}

/// Create a copy of CreateIngredientResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res> get ingredientDto {
  
  return $IngredientDtoCopyWith<$Res>(_self.ingredientDto, (value) {
    return _then(_self.copyWith(ingredientDto: value));
  });
}
}

// dart format on
