// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'claim_voucher_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClaimVoucherState {

 ClaimVoucherStatus get claimStatus; String? get errorMessage; ClaimVoucherResponse? get response;
/// Create a copy of ClaimVoucherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClaimVoucherStateCopyWith<ClaimVoucherState> get copyWith => _$ClaimVoucherStateCopyWithImpl<ClaimVoucherState>(this as ClaimVoucherState, _$identity);

  /// Serializes this ClaimVoucherState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimVoucherState&&(identical(other.claimStatus, claimStatus) || other.claimStatus == claimStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,claimStatus,errorMessage,response);

@override
String toString() {
  return 'ClaimVoucherState(claimStatus: $claimStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $ClaimVoucherStateCopyWith<$Res>  {
  factory $ClaimVoucherStateCopyWith(ClaimVoucherState value, $Res Function(ClaimVoucherState) _then) = _$ClaimVoucherStateCopyWithImpl;
@useResult
$Res call({
 ClaimVoucherStatus claimStatus, String? errorMessage, ClaimVoucherResponse? response
});


$ClaimVoucherResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$ClaimVoucherStateCopyWithImpl<$Res>
    implements $ClaimVoucherStateCopyWith<$Res> {
  _$ClaimVoucherStateCopyWithImpl(this._self, this._then);

  final ClaimVoucherState _self;
  final $Res Function(ClaimVoucherState) _then;

/// Create a copy of ClaimVoucherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? claimStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
claimStatus: null == claimStatus ? _self.claimStatus : claimStatus // ignore: cast_nullable_to_non_nullable
as ClaimVoucherStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as ClaimVoucherResponse?,
  ));
}
/// Create a copy of ClaimVoucherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClaimVoucherResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $ClaimVoucherResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClaimVoucherState].
extension ClaimVoucherStatePatterns on ClaimVoucherState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClaimVoucherState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClaimVoucherState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClaimVoucherState value)  $default,){
final _that = this;
switch (_that) {
case _ClaimVoucherState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClaimVoucherState value)?  $default,){
final _that = this;
switch (_that) {
case _ClaimVoucherState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ClaimVoucherStatus claimStatus,  String? errorMessage,  ClaimVoucherResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClaimVoucherState() when $default != null:
return $default(_that.claimStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ClaimVoucherStatus claimStatus,  String? errorMessage,  ClaimVoucherResponse? response)  $default,) {final _that = this;
switch (_that) {
case _ClaimVoucherState():
return $default(_that.claimStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ClaimVoucherStatus claimStatus,  String? errorMessage,  ClaimVoucherResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _ClaimVoucherState() when $default != null:
return $default(_that.claimStatus,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClaimVoucherState implements ClaimVoucherState {
  const _ClaimVoucherState({this.claimStatus = ClaimVoucherStatus.idle, this.errorMessage, this.response});
  factory _ClaimVoucherState.fromJson(Map<String, dynamic> json) => _$ClaimVoucherStateFromJson(json);

@override@JsonKey() final  ClaimVoucherStatus claimStatus;
@override final  String? errorMessage;
@override final  ClaimVoucherResponse? response;

/// Create a copy of ClaimVoucherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClaimVoucherStateCopyWith<_ClaimVoucherState> get copyWith => __$ClaimVoucherStateCopyWithImpl<_ClaimVoucherState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClaimVoucherStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClaimVoucherState&&(identical(other.claimStatus, claimStatus) || other.claimStatus == claimStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,claimStatus,errorMessage,response);

@override
String toString() {
  return 'ClaimVoucherState(claimStatus: $claimStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$ClaimVoucherStateCopyWith<$Res> implements $ClaimVoucherStateCopyWith<$Res> {
  factory _$ClaimVoucherStateCopyWith(_ClaimVoucherState value, $Res Function(_ClaimVoucherState) _then) = __$ClaimVoucherStateCopyWithImpl;
@override @useResult
$Res call({
 ClaimVoucherStatus claimStatus, String? errorMessage, ClaimVoucherResponse? response
});


@override $ClaimVoucherResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$ClaimVoucherStateCopyWithImpl<$Res>
    implements _$ClaimVoucherStateCopyWith<$Res> {
  __$ClaimVoucherStateCopyWithImpl(this._self, this._then);

  final _ClaimVoucherState _self;
  final $Res Function(_ClaimVoucherState) _then;

/// Create a copy of ClaimVoucherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? claimStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_ClaimVoucherState(
claimStatus: null == claimStatus ? _self.claimStatus : claimStatus // ignore: cast_nullable_to_non_nullable
as ClaimVoucherStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as ClaimVoucherResponse?,
  ));
}

/// Create a copy of ClaimVoucherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClaimVoucherResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $ClaimVoucherResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
