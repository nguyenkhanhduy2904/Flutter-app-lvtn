// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_submit_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IngredientSubmitFormState {

 IngredientSubmitStatus get submitStatus; String? get errorMessage; IngredientDto? get ingredient;
/// Create a copy of IngredientSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientSubmitFormStateCopyWith<IngredientSubmitFormState> get copyWith => _$IngredientSubmitFormStateCopyWithImpl<IngredientSubmitFormState>(this as IngredientSubmitFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientSubmitFormState&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient));
}


@override
int get hashCode => Object.hash(runtimeType,submitStatus,errorMessage,ingredient);

@override
String toString() {
  return 'IngredientSubmitFormState(submitStatus: $submitStatus, errorMessage: $errorMessage, ingredient: $ingredient)';
}


}

/// @nodoc
abstract mixin class $IngredientSubmitFormStateCopyWith<$Res>  {
  factory $IngredientSubmitFormStateCopyWith(IngredientSubmitFormState value, $Res Function(IngredientSubmitFormState) _then) = _$IngredientSubmitFormStateCopyWithImpl;
@useResult
$Res call({
 IngredientSubmitStatus submitStatus, String? errorMessage, IngredientDto? ingredient
});


$IngredientDtoCopyWith<$Res>? get ingredient;

}
/// @nodoc
class _$IngredientSubmitFormStateCopyWithImpl<$Res>
    implements $IngredientSubmitFormStateCopyWith<$Res> {
  _$IngredientSubmitFormStateCopyWithImpl(this._self, this._then);

  final IngredientSubmitFormState _self;
  final $Res Function(IngredientSubmitFormState) _then;

/// Create a copy of IngredientSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? submitStatus = null,Object? errorMessage = freezed,Object? ingredient = freezed,}) {
  return _then(_self.copyWith(
submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as IngredientSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,ingredient: freezed == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as IngredientDto?,
  ));
}
/// Create a copy of IngredientSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res>? get ingredient {
    if (_self.ingredient == null) {
    return null;
  }

  return $IngredientDtoCopyWith<$Res>(_self.ingredient!, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}


/// Adds pattern-matching-related methods to [IngredientSubmitFormState].
extension IngredientSubmitFormStatePatterns on IngredientSubmitFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientSubmitFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientSubmitFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientSubmitFormState value)  $default,){
final _that = this;
switch (_that) {
case _IngredientSubmitFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientSubmitFormState value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientSubmitFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientSubmitStatus submitStatus,  String? errorMessage,  IngredientDto? ingredient)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientSubmitFormState() when $default != null:
return $default(_that.submitStatus,_that.errorMessage,_that.ingredient);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientSubmitStatus submitStatus,  String? errorMessage,  IngredientDto? ingredient)  $default,) {final _that = this;
switch (_that) {
case _IngredientSubmitFormState():
return $default(_that.submitStatus,_that.errorMessage,_that.ingredient);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientSubmitStatus submitStatus,  String? errorMessage,  IngredientDto? ingredient)?  $default,) {final _that = this;
switch (_that) {
case _IngredientSubmitFormState() when $default != null:
return $default(_that.submitStatus,_that.errorMessage,_that.ingredient);case _:
  return null;

}
}

}

/// @nodoc


class _IngredientSubmitFormState implements IngredientSubmitFormState {
  const _IngredientSubmitFormState({this.submitStatus = IngredientSubmitStatus.idle, this.errorMessage, this.ingredient});
  

@override@JsonKey() final  IngredientSubmitStatus submitStatus;
@override final  String? errorMessage;
@override final  IngredientDto? ingredient;

/// Create a copy of IngredientSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientSubmitFormStateCopyWith<_IngredientSubmitFormState> get copyWith => __$IngredientSubmitFormStateCopyWithImpl<_IngredientSubmitFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientSubmitFormState&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient));
}


@override
int get hashCode => Object.hash(runtimeType,submitStatus,errorMessage,ingredient);

@override
String toString() {
  return 'IngredientSubmitFormState(submitStatus: $submitStatus, errorMessage: $errorMessage, ingredient: $ingredient)';
}


}

/// @nodoc
abstract mixin class _$IngredientSubmitFormStateCopyWith<$Res> implements $IngredientSubmitFormStateCopyWith<$Res> {
  factory _$IngredientSubmitFormStateCopyWith(_IngredientSubmitFormState value, $Res Function(_IngredientSubmitFormState) _then) = __$IngredientSubmitFormStateCopyWithImpl;
@override @useResult
$Res call({
 IngredientSubmitStatus submitStatus, String? errorMessage, IngredientDto? ingredient
});


@override $IngredientDtoCopyWith<$Res>? get ingredient;

}
/// @nodoc
class __$IngredientSubmitFormStateCopyWithImpl<$Res>
    implements _$IngredientSubmitFormStateCopyWith<$Res> {
  __$IngredientSubmitFormStateCopyWithImpl(this._self, this._then);

  final _IngredientSubmitFormState _self;
  final $Res Function(_IngredientSubmitFormState) _then;

/// Create a copy of IngredientSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? submitStatus = null,Object? errorMessage = freezed,Object? ingredient = freezed,}) {
  return _then(_IngredientSubmitFormState(
submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as IngredientSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,ingredient: freezed == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as IngredientDto?,
  ));
}

/// Create a copy of IngredientSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res>? get ingredient {
    if (_self.ingredient == null) {
    return null;
  }

  return $IngredientDtoCopyWith<$Res>(_self.ingredient!, (value) {
    return _then(_self.copyWith(ingredient: value));
  });
}
}

// dart format on
