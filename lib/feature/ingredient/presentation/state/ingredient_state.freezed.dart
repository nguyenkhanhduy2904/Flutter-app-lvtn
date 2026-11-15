// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IngredientState {

 IngredientSubmitStatus get status; String? get errorMessage; IngredientDto? get response;
/// Create a copy of IngredientState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientStateCopyWith<IngredientState> get copyWith => _$IngredientStateCopyWithImpl<IngredientState>(this as IngredientState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,response);

@override
String toString() {
  return 'IngredientState(status: $status, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $IngredientStateCopyWith<$Res>  {
  factory $IngredientStateCopyWith(IngredientState value, $Res Function(IngredientState) _then) = _$IngredientStateCopyWithImpl;
@useResult
$Res call({
 IngredientSubmitStatus status, String? errorMessage, IngredientDto? response
});


$IngredientDtoCopyWith<$Res>? get response;

}
/// @nodoc
class _$IngredientStateCopyWithImpl<$Res>
    implements $IngredientStateCopyWith<$Res> {
  _$IngredientStateCopyWithImpl(this._self, this._then);

  final IngredientState _self;
  final $Res Function(IngredientState) _then;

/// Create a copy of IngredientState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as IngredientDto?,
  ));
}
/// Create a copy of IngredientState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $IngredientDtoCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [IngredientState].
extension IngredientStatePatterns on IngredientState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientState value)  $default,){
final _that = this;
switch (_that) {
case _IngredientState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientState value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientSubmitStatus status,  String? errorMessage,  IngredientDto? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientSubmitStatus status,  String? errorMessage,  IngredientDto? response)  $default,) {final _that = this;
switch (_that) {
case _IngredientState():
return $default(_that.status,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientSubmitStatus status,  String? errorMessage,  IngredientDto? response)?  $default,) {final _that = this;
switch (_that) {
case _IngredientState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _IngredientState implements IngredientState {
  const _IngredientState({this.status = IngredientSubmitStatus.idle, this.errorMessage, this.response});
  

@override@JsonKey() final  IngredientSubmitStatus status;
@override final  String? errorMessage;
@override final  IngredientDto? response;

/// Create a copy of IngredientState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientStateCopyWith<_IngredientState> get copyWith => __$IngredientStateCopyWithImpl<_IngredientState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,response);

@override
String toString() {
  return 'IngredientState(status: $status, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$IngredientStateCopyWith<$Res> implements $IngredientStateCopyWith<$Res> {
  factory _$IngredientStateCopyWith(_IngredientState value, $Res Function(_IngredientState) _then) = __$IngredientStateCopyWithImpl;
@override @useResult
$Res call({
 IngredientSubmitStatus status, String? errorMessage, IngredientDto? response
});


@override $IngredientDtoCopyWith<$Res>? get response;

}
/// @nodoc
class __$IngredientStateCopyWithImpl<$Res>
    implements _$IngredientStateCopyWith<$Res> {
  __$IngredientStateCopyWithImpl(this._self, this._then);

  final _IngredientState _self;
  final $Res Function(_IngredientState) _then;

/// Create a copy of IngredientState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_IngredientState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as IngredientDto?,
  ));
}

/// Create a copy of IngredientState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IngredientDtoCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $IngredientDtoCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
