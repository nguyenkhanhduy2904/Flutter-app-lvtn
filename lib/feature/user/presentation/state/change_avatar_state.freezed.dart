// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_avatar_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangeAvatarState {

 ChangeAvatarStatus get status; String? get errorStatus; String? get newUrl;
/// Create a copy of ChangeAvatarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeAvatarStateCopyWith<ChangeAvatarState> get copyWith => _$ChangeAvatarStateCopyWithImpl<ChangeAvatarState>(this as ChangeAvatarState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeAvatarState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorStatus, errorStatus) || other.errorStatus == errorStatus)&&(identical(other.newUrl, newUrl) || other.newUrl == newUrl));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorStatus,newUrl);

@override
String toString() {
  return 'ChangeAvatarState(status: $status, errorStatus: $errorStatus, newUrl: $newUrl)';
}


}

/// @nodoc
abstract mixin class $ChangeAvatarStateCopyWith<$Res>  {
  factory $ChangeAvatarStateCopyWith(ChangeAvatarState value, $Res Function(ChangeAvatarState) _then) = _$ChangeAvatarStateCopyWithImpl;
@useResult
$Res call({
 ChangeAvatarStatus status, String? errorStatus, String? newUrl
});




}
/// @nodoc
class _$ChangeAvatarStateCopyWithImpl<$Res>
    implements $ChangeAvatarStateCopyWith<$Res> {
  _$ChangeAvatarStateCopyWithImpl(this._self, this._then);

  final ChangeAvatarState _self;
  final $Res Function(ChangeAvatarState) _then;

/// Create a copy of ChangeAvatarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorStatus = freezed,Object? newUrl = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChangeAvatarStatus,errorStatus: freezed == errorStatus ? _self.errorStatus : errorStatus // ignore: cast_nullable_to_non_nullable
as String?,newUrl: freezed == newUrl ? _self.newUrl : newUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeAvatarState].
extension ChangeAvatarStatePatterns on ChangeAvatarState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeAvatarState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeAvatarState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeAvatarState value)  $default,){
final _that = this;
switch (_that) {
case _ChangeAvatarState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeAvatarState value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeAvatarState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChangeAvatarStatus status,  String? errorStatus,  String? newUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeAvatarState() when $default != null:
return $default(_that.status,_that.errorStatus,_that.newUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChangeAvatarStatus status,  String? errorStatus,  String? newUrl)  $default,) {final _that = this;
switch (_that) {
case _ChangeAvatarState():
return $default(_that.status,_that.errorStatus,_that.newUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChangeAvatarStatus status,  String? errorStatus,  String? newUrl)?  $default,) {final _that = this;
switch (_that) {
case _ChangeAvatarState() when $default != null:
return $default(_that.status,_that.errorStatus,_that.newUrl);case _:
  return null;

}
}

}

/// @nodoc


class _ChangeAvatarState implements ChangeAvatarState {
  const _ChangeAvatarState({this.status = ChangeAvatarStatus.idle, this.errorStatus, this.newUrl});
  

@override@JsonKey() final  ChangeAvatarStatus status;
@override final  String? errorStatus;
@override final  String? newUrl;

/// Create a copy of ChangeAvatarState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeAvatarStateCopyWith<_ChangeAvatarState> get copyWith => __$ChangeAvatarStateCopyWithImpl<_ChangeAvatarState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeAvatarState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorStatus, errorStatus) || other.errorStatus == errorStatus)&&(identical(other.newUrl, newUrl) || other.newUrl == newUrl));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorStatus,newUrl);

@override
String toString() {
  return 'ChangeAvatarState(status: $status, errorStatus: $errorStatus, newUrl: $newUrl)';
}


}

/// @nodoc
abstract mixin class _$ChangeAvatarStateCopyWith<$Res> implements $ChangeAvatarStateCopyWith<$Res> {
  factory _$ChangeAvatarStateCopyWith(_ChangeAvatarState value, $Res Function(_ChangeAvatarState) _then) = __$ChangeAvatarStateCopyWithImpl;
@override @useResult
$Res call({
 ChangeAvatarStatus status, String? errorStatus, String? newUrl
});




}
/// @nodoc
class __$ChangeAvatarStateCopyWithImpl<$Res>
    implements _$ChangeAvatarStateCopyWith<$Res> {
  __$ChangeAvatarStateCopyWithImpl(this._self, this._then);

  final _ChangeAvatarState _self;
  final $Res Function(_ChangeAvatarState) _then;

/// Create a copy of ChangeAvatarState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorStatus = freezed,Object? newUrl = freezed,}) {
  return _then(_ChangeAvatarState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChangeAvatarStatus,errorStatus: freezed == errorStatus ? _self.errorStatus : errorStatus // ignore: cast_nullable_to_non_nullable
as String?,newUrl: freezed == newUrl ? _self.newUrl : newUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
