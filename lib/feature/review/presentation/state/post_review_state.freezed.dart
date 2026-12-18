// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_review_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostReviewState {

 PostReviewStatus get postStatus; String? get errorMessage; CreateReviewResponse? get response;
/// Create a copy of PostReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostReviewStateCopyWith<PostReviewState> get copyWith => _$PostReviewStateCopyWithImpl<PostReviewState>(this as PostReviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostReviewState&&(identical(other.postStatus, postStatus) || other.postStatus == postStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,postStatus,errorMessage,response);

@override
String toString() {
  return 'PostReviewState(postStatus: $postStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $PostReviewStateCopyWith<$Res>  {
  factory $PostReviewStateCopyWith(PostReviewState value, $Res Function(PostReviewState) _then) = _$PostReviewStateCopyWithImpl;
@useResult
$Res call({
 PostReviewStatus postStatus, String? errorMessage, CreateReviewResponse? response
});


$CreateReviewResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$PostReviewStateCopyWithImpl<$Res>
    implements $PostReviewStateCopyWith<$Res> {
  _$PostReviewStateCopyWithImpl(this._self, this._then);

  final PostReviewState _self;
  final $Res Function(PostReviewState) _then;

/// Create a copy of PostReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
postStatus: null == postStatus ? _self.postStatus : postStatus // ignore: cast_nullable_to_non_nullable
as PostReviewStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateReviewResponse?,
  ));
}
/// Create a copy of PostReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateReviewResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $CreateReviewResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostReviewState].
extension PostReviewStatePatterns on PostReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostReviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostReviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostReviewState value)  $default,){
final _that = this;
switch (_that) {
case _PostReviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostReviewState value)?  $default,){
final _that = this;
switch (_that) {
case _PostReviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PostReviewStatus postStatus,  String? errorMessage,  CreateReviewResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostReviewState() when $default != null:
return $default(_that.postStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PostReviewStatus postStatus,  String? errorMessage,  CreateReviewResponse? response)  $default,) {final _that = this;
switch (_that) {
case _PostReviewState():
return $default(_that.postStatus,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PostReviewStatus postStatus,  String? errorMessage,  CreateReviewResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _PostReviewState() when $default != null:
return $default(_that.postStatus,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _PostReviewState implements PostReviewState {
  const _PostReviewState({this.postStatus = PostReviewStatus.idle, this.errorMessage, this.response});
  

@override@JsonKey() final  PostReviewStatus postStatus;
@override final  String? errorMessage;
@override final  CreateReviewResponse? response;

/// Create a copy of PostReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostReviewStateCopyWith<_PostReviewState> get copyWith => __$PostReviewStateCopyWithImpl<_PostReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostReviewState&&(identical(other.postStatus, postStatus) || other.postStatus == postStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,postStatus,errorMessage,response);

@override
String toString() {
  return 'PostReviewState(postStatus: $postStatus, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$PostReviewStateCopyWith<$Res> implements $PostReviewStateCopyWith<$Res> {
  factory _$PostReviewStateCopyWith(_PostReviewState value, $Res Function(_PostReviewState) _then) = __$PostReviewStateCopyWithImpl;
@override @useResult
$Res call({
 PostReviewStatus postStatus, String? errorMessage, CreateReviewResponse? response
});


@override $CreateReviewResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$PostReviewStateCopyWithImpl<$Res>
    implements _$PostReviewStateCopyWith<$Res> {
  __$PostReviewStateCopyWithImpl(this._self, this._then);

  final _PostReviewState _self;
  final $Res Function(_PostReviewState) _then;

/// Create a copy of PostReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postStatus = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_PostReviewState(
postStatus: null == postStatus ? _self.postStatus : postStatus // ignore: cast_nullable_to_non_nullable
as PostReviewStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateReviewResponse?,
  ));
}

/// Create a copy of PostReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateReviewResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $CreateReviewResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
