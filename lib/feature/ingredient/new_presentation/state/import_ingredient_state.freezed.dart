// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_ingredient_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImportIngredientState {

 ImportIngredientSubmitStatus get importStatus; String? get errorMessage; IngredientDto? get response;
/// Create a copy of ImportIngredientState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportIngredientStateCopyWith<ImportIngredientState> get copyWith => _$ImportIngredientStateCopyWithImpl<ImportIngredientState>(this as ImportIngredientState, _$identity);

  /// Serializes this ImportIngredientState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportIngredientState&&(identical(other.importStatus, importStatus) || other.importStatus == importStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,importStatus,errorMessage,response);

@override
String toString() {
  return 'ImportIngredientState(importStatus: $importStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $ImportIngredientStateCopyWith<$Res>  {
  factory $ImportIngredientStateCopyWith(ImportIngredientState value, $Res Function(ImportIngredientState) _then) = _$ImportIngredientStateCopyWithImpl;
@useResult
$Res call({
 ImportIngredientSubmitStatus importStatus, String? errorMessage, IngredientDto? response
});


$IngredientDtoCopyWith<$Res>? get response;

}
/// @nodoc
class _$ImportIngredientStateCopyWithImpl<$Res>
    implements $ImportIngredientStateCopyWith<$Res> {
  _$ImportIngredientStateCopyWithImpl(this._self, this._then);

  final ImportIngredientState _self;
  final $Res Function(ImportIngredientState) _then;

/// Create a copy of ImportIngredientState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? importStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
importStatus: null == importStatus ? _self.importStatus : importStatus // ignore: cast_nullable_to_non_nullable
as ImportIngredientSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as IngredientDto?,
  ));
}
/// Create a copy of ImportIngredientState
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


/// Adds pattern-matching-related methods to [ImportIngredientState].
extension ImportIngredientStatePatterns on ImportIngredientState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportIngredientState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportIngredientState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportIngredientState value)  $default,){
final _that = this;
switch (_that) {
case _ImportIngredientState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportIngredientState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportIngredientState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ImportIngredientSubmitStatus importStatus,  String? errorMessage,  IngredientDto? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportIngredientState() when $default != null:
return $default(_that.importStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ImportIngredientSubmitStatus importStatus,  String? errorMessage,  IngredientDto? response)  $default,) {final _that = this;
switch (_that) {
case _ImportIngredientState():
return $default(_that.importStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ImportIngredientSubmitStatus importStatus,  String? errorMessage,  IngredientDto? response)?  $default,) {final _that = this;
switch (_that) {
case _ImportIngredientState() when $default != null:
return $default(_that.importStatus,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportIngredientState implements ImportIngredientState {
  const _ImportIngredientState({this.importStatus = ImportIngredientSubmitStatus.idle, this.errorMessage, this.response});
  factory _ImportIngredientState.fromJson(Map<String, dynamic> json) => _$ImportIngredientStateFromJson(json);

@override@JsonKey() final  ImportIngredientSubmitStatus importStatus;
@override final  String? errorMessage;
@override final  IngredientDto? response;

/// Create a copy of ImportIngredientState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportIngredientStateCopyWith<_ImportIngredientState> get copyWith => __$ImportIngredientStateCopyWithImpl<_ImportIngredientState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportIngredientStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportIngredientState&&(identical(other.importStatus, importStatus) || other.importStatus == importStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,importStatus,errorMessage,response);

@override
String toString() {
  return 'ImportIngredientState(importStatus: $importStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$ImportIngredientStateCopyWith<$Res> implements $ImportIngredientStateCopyWith<$Res> {
  factory _$ImportIngredientStateCopyWith(_ImportIngredientState value, $Res Function(_ImportIngredientState) _then) = __$ImportIngredientStateCopyWithImpl;
@override @useResult
$Res call({
 ImportIngredientSubmitStatus importStatus, String? errorMessage, IngredientDto? response
});


@override $IngredientDtoCopyWith<$Res>? get response;

}
/// @nodoc
class __$ImportIngredientStateCopyWithImpl<$Res>
    implements _$ImportIngredientStateCopyWith<$Res> {
  __$ImportIngredientStateCopyWithImpl(this._self, this._then);

  final _ImportIngredientState _self;
  final $Res Function(_ImportIngredientState) _then;

/// Create a copy of ImportIngredientState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? importStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_ImportIngredientState(
importStatus: null == importStatus ? _self.importStatus : importStatus // ignore: cast_nullable_to_non_nullable
as ImportIngredientSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as IngredientDto?,
  ));
}

/// Create a copy of ImportIngredientState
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
