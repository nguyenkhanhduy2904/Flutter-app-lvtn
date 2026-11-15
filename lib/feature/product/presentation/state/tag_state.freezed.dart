// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TagState {

 TagSubmitStatus get status; String? get errorMessage; TagResponse? get response;
/// Create a copy of TagState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagStateCopyWith<TagState> get copyWith => _$TagStateCopyWithImpl<TagState>(this as TagState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,response);

@override
String toString() {
  return 'TagState(status: $status, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $TagStateCopyWith<$Res>  {
  factory $TagStateCopyWith(TagState value, $Res Function(TagState) _then) = _$TagStateCopyWithImpl;
@useResult
$Res call({
 TagSubmitStatus status, String? errorMessage, TagResponse? response
});


$TagResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$TagStateCopyWithImpl<$Res>
    implements $TagStateCopyWith<$Res> {
  _$TagStateCopyWithImpl(this._self, this._then);

  final TagState _self;
  final $Res Function(TagState) _then;

/// Create a copy of TagState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as TagResponse?,
  ));
}
/// Create a copy of TagState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TagResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $TagResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [TagState].
extension TagStatePatterns on TagState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagState value)  $default,){
final _that = this;
switch (_that) {
case _TagState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagState value)?  $default,){
final _that = this;
switch (_that) {
case _TagState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TagSubmitStatus status,  String? errorMessage,  TagResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TagSubmitStatus status,  String? errorMessage,  TagResponse? response)  $default,) {final _that = this;
switch (_that) {
case _TagState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TagSubmitStatus status,  String? errorMessage,  TagResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _TagState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _TagState implements TagState {
  const _TagState({this.status = TagSubmitStatus.idle, this.errorMessage, this.response});
  

@override@JsonKey() final  TagSubmitStatus status;
@override final  String? errorMessage;
@override final  TagResponse? response;

/// Create a copy of TagState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagStateCopyWith<_TagState> get copyWith => __$TagStateCopyWithImpl<_TagState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,response);

@override
String toString() {
  return 'TagState(status: $status, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$TagStateCopyWith<$Res> implements $TagStateCopyWith<$Res> {
  factory _$TagStateCopyWith(_TagState value, $Res Function(_TagState) _then) = __$TagStateCopyWithImpl;
@override @useResult
$Res call({
 TagSubmitStatus status, String? errorMessage, TagResponse? response
});


@override $TagResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$TagStateCopyWithImpl<$Res>
    implements _$TagStateCopyWith<$Res> {
  __$TagStateCopyWithImpl(this._self, this._then);

  final _TagState _self;
  final $Res Function(_TagState) _then;

/// Create a copy of TagState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_TagState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as TagResponse?,
  ));
}

/// Create a copy of TagState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TagResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $TagResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
