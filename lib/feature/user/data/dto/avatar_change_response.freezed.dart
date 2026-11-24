// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_change_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AvatarChangeResponse {

 String get message; String get avatarUrl;
/// Create a copy of AvatarChangeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarChangeResponseCopyWith<AvatarChangeResponse> get copyWith => _$AvatarChangeResponseCopyWithImpl<AvatarChangeResponse>(this as AvatarChangeResponse, _$identity);

  /// Serializes this AvatarChangeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarChangeResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,avatarUrl);

@override
String toString() {
  return 'AvatarChangeResponse(message: $message, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $AvatarChangeResponseCopyWith<$Res>  {
  factory $AvatarChangeResponseCopyWith(AvatarChangeResponse value, $Res Function(AvatarChangeResponse) _then) = _$AvatarChangeResponseCopyWithImpl;
@useResult
$Res call({
 String message, String avatarUrl
});




}
/// @nodoc
class _$AvatarChangeResponseCopyWithImpl<$Res>
    implements $AvatarChangeResponseCopyWith<$Res> {
  _$AvatarChangeResponseCopyWithImpl(this._self, this._then);

  final AvatarChangeResponse _self;
  final $Res Function(AvatarChangeResponse) _then;

/// Create a copy of AvatarChangeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? avatarUrl = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarChangeResponse].
extension AvatarChangeResponsePatterns on AvatarChangeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarChangeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarChangeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarChangeResponse value)  $default,){
final _that = this;
switch (_that) {
case _AvatarChangeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarChangeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarChangeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  String avatarUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarChangeResponse() when $default != null:
return $default(_that.message,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  String avatarUrl)  $default,) {final _that = this;
switch (_that) {
case _AvatarChangeResponse():
return $default(_that.message,_that.avatarUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  String avatarUrl)?  $default,) {final _that = this;
switch (_that) {
case _AvatarChangeResponse() when $default != null:
return $default(_that.message,_that.avatarUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvatarChangeResponse implements AvatarChangeResponse {
  const _AvatarChangeResponse({required this.message, required this.avatarUrl});
  factory _AvatarChangeResponse.fromJson(Map<String, dynamic> json) => _$AvatarChangeResponseFromJson(json);

@override final  String message;
@override final  String avatarUrl;

/// Create a copy of AvatarChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarChangeResponseCopyWith<_AvatarChangeResponse> get copyWith => __$AvatarChangeResponseCopyWithImpl<_AvatarChangeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvatarChangeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarChangeResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,avatarUrl);

@override
String toString() {
  return 'AvatarChangeResponse(message: $message, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class _$AvatarChangeResponseCopyWith<$Res> implements $AvatarChangeResponseCopyWith<$Res> {
  factory _$AvatarChangeResponseCopyWith(_AvatarChangeResponse value, $Res Function(_AvatarChangeResponse) _then) = __$AvatarChangeResponseCopyWithImpl;
@override @useResult
$Res call({
 String message, String avatarUrl
});




}
/// @nodoc
class __$AvatarChangeResponseCopyWithImpl<$Res>
    implements _$AvatarChangeResponseCopyWith<$Res> {
  __$AvatarChangeResponseCopyWithImpl(this._self, this._then);

  final _AvatarChangeResponse _self;
  final $Res Function(_AvatarChangeResponse) _then;

/// Create a copy of AvatarChangeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? avatarUrl = null,}) {
  return _then(_AvatarChangeResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
