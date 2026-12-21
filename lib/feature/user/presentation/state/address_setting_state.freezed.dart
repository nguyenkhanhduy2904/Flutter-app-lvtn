// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_setting_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddressSettingState {

 AddressSettingStatus get status; String? get errorMessage; UserInfoResponse? get response;
/// Create a copy of AddressSettingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressSettingStateCopyWith<AddressSettingState> get copyWith => _$AddressSettingStateCopyWithImpl<AddressSettingState>(this as AddressSettingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressSettingState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,response);

@override
String toString() {
  return 'AddressSettingState(status: $status, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $AddressSettingStateCopyWith<$Res>  {
  factory $AddressSettingStateCopyWith(AddressSettingState value, $Res Function(AddressSettingState) _then) = _$AddressSettingStateCopyWithImpl;
@useResult
$Res call({
 AddressSettingStatus status, String? errorMessage, UserInfoResponse? response
});


$UserInfoResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$AddressSettingStateCopyWithImpl<$Res>
    implements $AddressSettingStateCopyWith<$Res> {
  _$AddressSettingStateCopyWithImpl(this._self, this._then);

  final AddressSettingState _self;
  final $Res Function(AddressSettingState) _then;

/// Create a copy of AddressSettingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddressSettingStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as UserInfoResponse?,
  ));
}
/// Create a copy of AddressSettingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $UserInfoResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddressSettingState].
extension AddressSettingStatePatterns on AddressSettingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressSettingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressSettingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressSettingState value)  $default,){
final _that = this;
switch (_that) {
case _AddressSettingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressSettingState value)?  $default,){
final _that = this;
switch (_that) {
case _AddressSettingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AddressSettingStatus status,  String? errorMessage,  UserInfoResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressSettingState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AddressSettingStatus status,  String? errorMessage,  UserInfoResponse? response)  $default,) {final _that = this;
switch (_that) {
case _AddressSettingState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AddressSettingStatus status,  String? errorMessage,  UserInfoResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _AddressSettingState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _AddressSettingState implements AddressSettingState {
  const _AddressSettingState({this.status = AddressSettingStatus.initial, this.errorMessage, this.response});
  

@override@JsonKey() final  AddressSettingStatus status;
@override final  String? errorMessage;
@override final  UserInfoResponse? response;

/// Create a copy of AddressSettingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressSettingStateCopyWith<_AddressSettingState> get copyWith => __$AddressSettingStateCopyWithImpl<_AddressSettingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressSettingState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,response);

@override
String toString() {
  return 'AddressSettingState(status: $status, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$AddressSettingStateCopyWith<$Res> implements $AddressSettingStateCopyWith<$Res> {
  factory _$AddressSettingStateCopyWith(_AddressSettingState value, $Res Function(_AddressSettingState) _then) = __$AddressSettingStateCopyWithImpl;
@override @useResult
$Res call({
 AddressSettingStatus status, String? errorMessage, UserInfoResponse? response
});


@override $UserInfoResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$AddressSettingStateCopyWithImpl<$Res>
    implements _$AddressSettingStateCopyWith<$Res> {
  __$AddressSettingStateCopyWithImpl(this._self, this._then);

  final _AddressSettingState _self;
  final $Res Function(_AddressSettingState) _then;

/// Create a copy of AddressSettingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_AddressSettingState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddressSettingStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as UserInfoResponse?,
  ));
}

/// Create a copy of AddressSettingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $UserInfoResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
