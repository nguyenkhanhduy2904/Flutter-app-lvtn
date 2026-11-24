// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_upload_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CompleteUploadRequest {

 List<String> get uploadIds;
/// Create a copy of CompleteUploadRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteUploadRequestCopyWith<CompleteUploadRequest> get copyWith => _$CompleteUploadRequestCopyWithImpl<CompleteUploadRequest>(this as CompleteUploadRequest, _$identity);

  /// Serializes this CompleteUploadRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteUploadRequest&&const DeepCollectionEquality().equals(other.uploadIds, uploadIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(uploadIds));

@override
String toString() {
  return 'CompleteUploadRequest(uploadIds: $uploadIds)';
}


}

/// @nodoc
abstract mixin class $CompleteUploadRequestCopyWith<$Res>  {
  factory $CompleteUploadRequestCopyWith(CompleteUploadRequest value, $Res Function(CompleteUploadRequest) _then) = _$CompleteUploadRequestCopyWithImpl;
@useResult
$Res call({
 List<String> uploadIds
});




}
/// @nodoc
class _$CompleteUploadRequestCopyWithImpl<$Res>
    implements $CompleteUploadRequestCopyWith<$Res> {
  _$CompleteUploadRequestCopyWithImpl(this._self, this._then);

  final CompleteUploadRequest _self;
  final $Res Function(CompleteUploadRequest) _then;

/// Create a copy of CompleteUploadRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadIds = null,}) {
  return _then(_self.copyWith(
uploadIds: null == uploadIds ? _self.uploadIds : uploadIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteUploadRequest].
extension CompleteUploadRequestPatterns on CompleteUploadRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteUploadRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteUploadRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteUploadRequest value)  $default,){
final _that = this;
switch (_that) {
case _CompleteUploadRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteUploadRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteUploadRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> uploadIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteUploadRequest() when $default != null:
return $default(_that.uploadIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> uploadIds)  $default,) {final _that = this;
switch (_that) {
case _CompleteUploadRequest():
return $default(_that.uploadIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> uploadIds)?  $default,) {final _that = this;
switch (_that) {
case _CompleteUploadRequest() when $default != null:
return $default(_that.uploadIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompleteUploadRequest implements CompleteUploadRequest {
  const _CompleteUploadRequest({required final  List<String> uploadIds}): _uploadIds = uploadIds;
  factory _CompleteUploadRequest.fromJson(Map<String, dynamic> json) => _$CompleteUploadRequestFromJson(json);

 final  List<String> _uploadIds;
@override List<String> get uploadIds {
  if (_uploadIds is EqualUnmodifiableListView) return _uploadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uploadIds);
}


/// Create a copy of CompleteUploadRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteUploadRequestCopyWith<_CompleteUploadRequest> get copyWith => __$CompleteUploadRequestCopyWithImpl<_CompleteUploadRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompleteUploadRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteUploadRequest&&const DeepCollectionEquality().equals(other._uploadIds, _uploadIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_uploadIds));

@override
String toString() {
  return 'CompleteUploadRequest(uploadIds: $uploadIds)';
}


}

/// @nodoc
abstract mixin class _$CompleteUploadRequestCopyWith<$Res> implements $CompleteUploadRequestCopyWith<$Res> {
  factory _$CompleteUploadRequestCopyWith(_CompleteUploadRequest value, $Res Function(_CompleteUploadRequest) _then) = __$CompleteUploadRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> uploadIds
});




}
/// @nodoc
class __$CompleteUploadRequestCopyWithImpl<$Res>
    implements _$CompleteUploadRequestCopyWith<$Res> {
  __$CompleteUploadRequestCopyWithImpl(this._self, this._then);

  final _CompleteUploadRequest _self;
  final $Res Function(_CompleteUploadRequest) _then;

/// Create a copy of CompleteUploadRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadIds = null,}) {
  return _then(_CompleteUploadRequest(
uploadIds: null == uploadIds ? _self._uploadIds : uploadIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
