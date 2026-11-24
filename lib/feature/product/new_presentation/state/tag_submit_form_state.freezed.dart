// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_submit_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TagSubmitFormState {

 TagSubmitStatus get status; String? get errorMessage; TagResponse? get tagResponse;
/// Create a copy of TagSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagSubmitFormStateCopyWith<TagSubmitFormState> get copyWith => _$TagSubmitFormStateCopyWithImpl<TagSubmitFormState>(this as TagSubmitFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagSubmitFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.tagResponse, tagResponse) || other.tagResponse == tagResponse));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,tagResponse);

@override
String toString() {
  return 'TagSubmitFormState(status: $status, errorMessage: $errorMessage, tagResponse: $tagResponse)';
}


}

/// @nodoc
abstract mixin class $TagSubmitFormStateCopyWith<$Res>  {
  factory $TagSubmitFormStateCopyWith(TagSubmitFormState value, $Res Function(TagSubmitFormState) _then) = _$TagSubmitFormStateCopyWithImpl;
@useResult
$Res call({
 TagSubmitStatus status, String? errorMessage, TagResponse? tagResponse
});


$TagResponseCopyWith<$Res>? get tagResponse;

}
/// @nodoc
class _$TagSubmitFormStateCopyWithImpl<$Res>
    implements $TagSubmitFormStateCopyWith<$Res> {
  _$TagSubmitFormStateCopyWithImpl(this._self, this._then);

  final TagSubmitFormState _self;
  final $Res Function(TagSubmitFormState) _then;

/// Create a copy of TagSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? tagResponse = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,tagResponse: freezed == tagResponse ? _self.tagResponse : tagResponse // ignore: cast_nullable_to_non_nullable
as TagResponse?,
  ));
}
/// Create a copy of TagSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TagResponseCopyWith<$Res>? get tagResponse {
    if (_self.tagResponse == null) {
    return null;
  }

  return $TagResponseCopyWith<$Res>(_self.tagResponse!, (value) {
    return _then(_self.copyWith(tagResponse: value));
  });
}
}


/// Adds pattern-matching-related methods to [TagSubmitFormState].
extension TagSubmitFormStatePatterns on TagSubmitFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagSubmitFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagSubmitFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagSubmitFormState value)  $default,){
final _that = this;
switch (_that) {
case _TagSubmitFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagSubmitFormState value)?  $default,){
final _that = this;
switch (_that) {
case _TagSubmitFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TagSubmitStatus status,  String? errorMessage,  TagResponse? tagResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagSubmitFormState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.tagResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TagSubmitStatus status,  String? errorMessage,  TagResponse? tagResponse)  $default,) {final _that = this;
switch (_that) {
case _TagSubmitFormState():
return $default(_that.status,_that.errorMessage,_that.tagResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TagSubmitStatus status,  String? errorMessage,  TagResponse? tagResponse)?  $default,) {final _that = this;
switch (_that) {
case _TagSubmitFormState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.tagResponse);case _:
  return null;

}
}

}

/// @nodoc


class _TagSubmitFormState implements TagSubmitFormState {
  const _TagSubmitFormState({this.status = TagSubmitStatus.idle, this.errorMessage, this.tagResponse});
  

@override@JsonKey() final  TagSubmitStatus status;
@override final  String? errorMessage;
@override final  TagResponse? tagResponse;

/// Create a copy of TagSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagSubmitFormStateCopyWith<_TagSubmitFormState> get copyWith => __$TagSubmitFormStateCopyWithImpl<_TagSubmitFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagSubmitFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.tagResponse, tagResponse) || other.tagResponse == tagResponse));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,tagResponse);

@override
String toString() {
  return 'TagSubmitFormState(status: $status, errorMessage: $errorMessage, tagResponse: $tagResponse)';
}


}

/// @nodoc
abstract mixin class _$TagSubmitFormStateCopyWith<$Res> implements $TagSubmitFormStateCopyWith<$Res> {
  factory _$TagSubmitFormStateCopyWith(_TagSubmitFormState value, $Res Function(_TagSubmitFormState) _then) = __$TagSubmitFormStateCopyWithImpl;
@override @useResult
$Res call({
 TagSubmitStatus status, String? errorMessage, TagResponse? tagResponse
});


@override $TagResponseCopyWith<$Res>? get tagResponse;

}
/// @nodoc
class __$TagSubmitFormStateCopyWithImpl<$Res>
    implements _$TagSubmitFormStateCopyWith<$Res> {
  __$TagSubmitFormStateCopyWithImpl(this._self, this._then);

  final _TagSubmitFormState _self;
  final $Res Function(_TagSubmitFormState) _then;

/// Create a copy of TagSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? tagResponse = freezed,}) {
  return _then(_TagSubmitFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagSubmitStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,tagResponse: freezed == tagResponse ? _self.tagResponse : tagResponse // ignore: cast_nullable_to_non_nullable
as TagResponse?,
  ));
}

/// Create a copy of TagSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TagResponseCopyWith<$Res>? get tagResponse {
    if (_self.tagResponse == null) {
    return null;
  }

  return $TagResponseCopyWith<$Res>(_self.tagResponse!, (value) {
    return _then(_self.copyWith(tagResponse: value));
  });
}
}

// dart format on
