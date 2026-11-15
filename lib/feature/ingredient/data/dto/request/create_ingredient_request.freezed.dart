// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_ingredient_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateIngredientRequest {

 String get name; String? get description; String get unit;
/// Create a copy of CreateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateIngredientRequestCopyWith<CreateIngredientRequest> get copyWith => _$CreateIngredientRequestCopyWithImpl<CreateIngredientRequest>(this as CreateIngredientRequest, _$identity);

  /// Serializes this CreateIngredientRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateIngredientRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,unit);

@override
String toString() {
  return 'CreateIngredientRequest(name: $name, description: $description, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $CreateIngredientRequestCopyWith<$Res>  {
  factory $CreateIngredientRequestCopyWith(CreateIngredientRequest value, $Res Function(CreateIngredientRequest) _then) = _$CreateIngredientRequestCopyWithImpl;
@useResult
$Res call({
 String name, String? description, String unit
});




}
/// @nodoc
class _$CreateIngredientRequestCopyWithImpl<$Res>
    implements $CreateIngredientRequestCopyWith<$Res> {
  _$CreateIngredientRequestCopyWithImpl(this._self, this._then);

  final CreateIngredientRequest _self;
  final $Res Function(CreateIngredientRequest) _then;

/// Create a copy of CreateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? unit = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateIngredientRequest].
extension CreateIngredientRequestPatterns on CreateIngredientRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateIngredientRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateIngredientRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateIngredientRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateIngredientRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateIngredientRequest() when $default != null:
return $default(_that.name,_that.description,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  String unit)  $default,) {final _that = this;
switch (_that) {
case _CreateIngredientRequest():
return $default(_that.name,_that.description,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _CreateIngredientRequest() when $default != null:
return $default(_that.name,_that.description,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateIngredientRequest implements CreateIngredientRequest {
  const _CreateIngredientRequest({required this.name, this.description, required this.unit});
  factory _CreateIngredientRequest.fromJson(Map<String, dynamic> json) => _$CreateIngredientRequestFromJson(json);

@override final  String name;
@override final  String? description;
@override final  String unit;

/// Create a copy of CreateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateIngredientRequestCopyWith<_CreateIngredientRequest> get copyWith => __$CreateIngredientRequestCopyWithImpl<_CreateIngredientRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateIngredientRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateIngredientRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,unit);

@override
String toString() {
  return 'CreateIngredientRequest(name: $name, description: $description, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$CreateIngredientRequestCopyWith<$Res> implements $CreateIngredientRequestCopyWith<$Res> {
  factory _$CreateIngredientRequestCopyWith(_CreateIngredientRequest value, $Res Function(_CreateIngredientRequest) _then) = __$CreateIngredientRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, String unit
});




}
/// @nodoc
class __$CreateIngredientRequestCopyWithImpl<$Res>
    implements _$CreateIngredientRequestCopyWith<$Res> {
  __$CreateIngredientRequestCopyWithImpl(this._self, this._then);

  final _CreateIngredientRequest _self;
  final $Res Function(_CreateIngredientRequest) _then;

/// Create a copy of CreateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? unit = null,}) {
  return _then(_CreateIngredientRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
