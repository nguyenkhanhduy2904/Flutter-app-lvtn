// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_upload_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CompleteUploadResponse {

 List<CompleteUploadItem> get uploads;
/// Create a copy of CompleteUploadResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteUploadResponseCopyWith<CompleteUploadResponse> get copyWith => _$CompleteUploadResponseCopyWithImpl<CompleteUploadResponse>(this as CompleteUploadResponse, _$identity);

  /// Serializes this CompleteUploadResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteUploadResponse&&const DeepCollectionEquality().equals(other.uploads, uploads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(uploads));

@override
String toString() {
  return 'CompleteUploadResponse(uploads: $uploads)';
}


}

/// @nodoc
abstract mixin class $CompleteUploadResponseCopyWith<$Res>  {
  factory $CompleteUploadResponseCopyWith(CompleteUploadResponse value, $Res Function(CompleteUploadResponse) _then) = _$CompleteUploadResponseCopyWithImpl;
@useResult
$Res call({
 List<CompleteUploadItem> uploads
});




}
/// @nodoc
class _$CompleteUploadResponseCopyWithImpl<$Res>
    implements $CompleteUploadResponseCopyWith<$Res> {
  _$CompleteUploadResponseCopyWithImpl(this._self, this._then);

  final CompleteUploadResponse _self;
  final $Res Function(CompleteUploadResponse) _then;

/// Create a copy of CompleteUploadResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploads = null,}) {
  return _then(_self.copyWith(
uploads: null == uploads ? _self.uploads : uploads // ignore: cast_nullable_to_non_nullable
as List<CompleteUploadItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteUploadResponse].
extension CompleteUploadResponsePatterns on CompleteUploadResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteUploadResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteUploadResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteUploadResponse value)  $default,){
final _that = this;
switch (_that) {
case _CompleteUploadResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteUploadResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteUploadResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CompleteUploadItem> uploads)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteUploadResponse() when $default != null:
return $default(_that.uploads);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CompleteUploadItem> uploads)  $default,) {final _that = this;
switch (_that) {
case _CompleteUploadResponse():
return $default(_that.uploads);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CompleteUploadItem> uploads)?  $default,) {final _that = this;
switch (_that) {
case _CompleteUploadResponse() when $default != null:
return $default(_that.uploads);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompleteUploadResponse implements CompleteUploadResponse {
  const _CompleteUploadResponse({required final  List<CompleteUploadItem> uploads}): _uploads = uploads;
  factory _CompleteUploadResponse.fromJson(Map<String, dynamic> json) => _$CompleteUploadResponseFromJson(json);

 final  List<CompleteUploadItem> _uploads;
@override List<CompleteUploadItem> get uploads {
  if (_uploads is EqualUnmodifiableListView) return _uploads;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uploads);
}


/// Create a copy of CompleteUploadResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteUploadResponseCopyWith<_CompleteUploadResponse> get copyWith => __$CompleteUploadResponseCopyWithImpl<_CompleteUploadResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompleteUploadResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteUploadResponse&&const DeepCollectionEquality().equals(other._uploads, _uploads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_uploads));

@override
String toString() {
  return 'CompleteUploadResponse(uploads: $uploads)';
}


}

/// @nodoc
abstract mixin class _$CompleteUploadResponseCopyWith<$Res> implements $CompleteUploadResponseCopyWith<$Res> {
  factory _$CompleteUploadResponseCopyWith(_CompleteUploadResponse value, $Res Function(_CompleteUploadResponse) _then) = __$CompleteUploadResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CompleteUploadItem> uploads
});




}
/// @nodoc
class __$CompleteUploadResponseCopyWithImpl<$Res>
    implements _$CompleteUploadResponseCopyWith<$Res> {
  __$CompleteUploadResponseCopyWithImpl(this._self, this._then);

  final _CompleteUploadResponse _self;
  final $Res Function(_CompleteUploadResponse) _then;

/// Create a copy of CompleteUploadResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploads = null,}) {
  return _then(_CompleteUploadResponse(
uploads: null == uploads ? _self._uploads : uploads // ignore: cast_nullable_to_non_nullable
as List<CompleteUploadItem>,
  ));
}


}

// dart format on
