// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_change_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AvatarChangeRequest {

 String get uploadId;
/// Create a copy of AvatarChangeRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarChangeRequestCopyWith<AvatarChangeRequest> get copyWith => _$AvatarChangeRequestCopyWithImpl<AvatarChangeRequest>(this as AvatarChangeRequest, _$identity);

  /// Serializes this AvatarChangeRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarChangeRequest&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uploadId);

@override
String toString() {
  return 'AvatarChangeRequest(uploadId: $uploadId)';
}


}

/// @nodoc
abstract mixin class $AvatarChangeRequestCopyWith<$Res>  {
  factory $AvatarChangeRequestCopyWith(AvatarChangeRequest value, $Res Function(AvatarChangeRequest) _then) = _$AvatarChangeRequestCopyWithImpl;
@useResult
$Res call({
 String uploadId
});




}
/// @nodoc
class _$AvatarChangeRequestCopyWithImpl<$Res>
    implements $AvatarChangeRequestCopyWith<$Res> {
  _$AvatarChangeRequestCopyWithImpl(this._self, this._then);

  final AvatarChangeRequest _self;
  final $Res Function(AvatarChangeRequest) _then;

/// Create a copy of AvatarChangeRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadId = null,}) {
  return _then(_self.copyWith(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarChangeRequest].
extension AvatarChangeRequestPatterns on AvatarChangeRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarChangeRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarChangeRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarChangeRequest value)  $default,){
final _that = this;
switch (_that) {
case _AvatarChangeRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarChangeRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarChangeRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uploadId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarChangeRequest() when $default != null:
return $default(_that.uploadId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uploadId)  $default,) {final _that = this;
switch (_that) {
case _AvatarChangeRequest():
return $default(_that.uploadId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uploadId)?  $default,) {final _that = this;
switch (_that) {
case _AvatarChangeRequest() when $default != null:
return $default(_that.uploadId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AvatarChangeRequest implements AvatarChangeRequest {
  const _AvatarChangeRequest({required this.uploadId});
  factory _AvatarChangeRequest.fromJson(Map<String, dynamic> json) => _$AvatarChangeRequestFromJson(json);

@override final  String uploadId;

/// Create a copy of AvatarChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarChangeRequestCopyWith<_AvatarChangeRequest> get copyWith => __$AvatarChangeRequestCopyWithImpl<_AvatarChangeRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvatarChangeRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarChangeRequest&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uploadId);

@override
String toString() {
  return 'AvatarChangeRequest(uploadId: $uploadId)';
}


}

/// @nodoc
abstract mixin class _$AvatarChangeRequestCopyWith<$Res> implements $AvatarChangeRequestCopyWith<$Res> {
  factory _$AvatarChangeRequestCopyWith(_AvatarChangeRequest value, $Res Function(_AvatarChangeRequest) _then) = __$AvatarChangeRequestCopyWithImpl;
@override @useResult
$Res call({
 String uploadId
});




}
/// @nodoc
class __$AvatarChangeRequestCopyWithImpl<$Res>
    implements _$AvatarChangeRequestCopyWith<$Res> {
  __$AvatarChangeRequestCopyWithImpl(this._self, this._then);

  final _AvatarChangeRequest _self;
  final $Res Function(_AvatarChangeRequest) _then;

/// Create a copy of AvatarChangeRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadId = null,}) {
  return _then(_AvatarChangeRequest(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
