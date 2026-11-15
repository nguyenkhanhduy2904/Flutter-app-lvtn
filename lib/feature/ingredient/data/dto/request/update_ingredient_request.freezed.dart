// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_ingredient_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateIngredientRequest {

 String? get name; String? get description; String? get unit; IngredientStatus? get status;
/// Create a copy of UpdateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateIngredientRequestCopyWith<UpdateIngredientRequest> get copyWith => _$UpdateIngredientRequestCopyWithImpl<UpdateIngredientRequest>(this as UpdateIngredientRequest, _$identity);

  /// Serializes this UpdateIngredientRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateIngredientRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,unit,status);

@override
String toString() {
  return 'UpdateIngredientRequest(name: $name, description: $description, unit: $unit, status: $status)';
}


}

/// @nodoc
abstract mixin class $UpdateIngredientRequestCopyWith<$Res>  {
  factory $UpdateIngredientRequestCopyWith(UpdateIngredientRequest value, $Res Function(UpdateIngredientRequest) _then) = _$UpdateIngredientRequestCopyWithImpl;
@useResult
$Res call({
 String? name, String? description, String? unit, IngredientStatus? status
});




}
/// @nodoc
class _$UpdateIngredientRequestCopyWithImpl<$Res>
    implements $UpdateIngredientRequestCopyWith<$Res> {
  _$UpdateIngredientRequestCopyWithImpl(this._self, this._then);

  final UpdateIngredientRequest _self;
  final $Res Function(UpdateIngredientRequest) _then;

/// Create a copy of UpdateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? description = freezed,Object? unit = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateIngredientRequest].
extension UpdateIngredientRequestPatterns on UpdateIngredientRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateIngredientRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateIngredientRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateIngredientRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateIngredientRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateIngredientRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? description,  String? unit,  IngredientStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateIngredientRequest() when $default != null:
return $default(_that.name,_that.description,_that.unit,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? description,  String? unit,  IngredientStatus? status)  $default,) {final _that = this;
switch (_that) {
case _UpdateIngredientRequest():
return $default(_that.name,_that.description,_that.unit,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? description,  String? unit,  IngredientStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateIngredientRequest() when $default != null:
return $default(_that.name,_that.description,_that.unit,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateIngredientRequest implements UpdateIngredientRequest {
  const _UpdateIngredientRequest({this.name, this.description, this.unit, this.status});
  factory _UpdateIngredientRequest.fromJson(Map<String, dynamic> json) => _$UpdateIngredientRequestFromJson(json);

@override final  String? name;
@override final  String? description;
@override final  String? unit;
@override final  IngredientStatus? status;

/// Create a copy of UpdateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateIngredientRequestCopyWith<_UpdateIngredientRequest> get copyWith => __$UpdateIngredientRequestCopyWithImpl<_UpdateIngredientRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateIngredientRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateIngredientRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,unit,status);

@override
String toString() {
  return 'UpdateIngredientRequest(name: $name, description: $description, unit: $unit, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateIngredientRequestCopyWith<$Res> implements $UpdateIngredientRequestCopyWith<$Res> {
  factory _$UpdateIngredientRequestCopyWith(_UpdateIngredientRequest value, $Res Function(_UpdateIngredientRequest) _then) = __$UpdateIngredientRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? description, String? unit, IngredientStatus? status
});




}
/// @nodoc
class __$UpdateIngredientRequestCopyWithImpl<$Res>
    implements _$UpdateIngredientRequestCopyWith<$Res> {
  __$UpdateIngredientRequestCopyWithImpl(this._self, this._then);

  final _UpdateIngredientRequest _self;
  final $Res Function(_UpdateIngredientRequest) _then;

/// Create a copy of UpdateIngredientRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? description = freezed,Object? unit = freezed,Object? status = freezed,}) {
  return _then(_UpdateIngredientRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientStatus?,
  ));
}


}

// dart format on
