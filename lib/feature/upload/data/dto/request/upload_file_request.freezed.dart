// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_file_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadFileRequest {

 String get clientId; String get fileName; String get contentType; int get fileSize;
/// Create a copy of UploadFileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadFileRequestCopyWith<UploadFileRequest> get copyWith => _$UploadFileRequestCopyWithImpl<UploadFileRequest>(this as UploadFileRequest, _$identity);

  /// Serializes this UploadFileRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadFileRequest&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientId,fileName,contentType,fileSize);

@override
String toString() {
  return 'UploadFileRequest(clientId: $clientId, fileName: $fileName, contentType: $contentType, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class $UploadFileRequestCopyWith<$Res>  {
  factory $UploadFileRequestCopyWith(UploadFileRequest value, $Res Function(UploadFileRequest) _then) = _$UploadFileRequestCopyWithImpl;
@useResult
$Res call({
 String clientId, String fileName, String contentType, int fileSize
});




}
/// @nodoc
class _$UploadFileRequestCopyWithImpl<$Res>
    implements $UploadFileRequestCopyWith<$Res> {
  _$UploadFileRequestCopyWithImpl(this._self, this._then);

  final UploadFileRequest _self;
  final $Res Function(UploadFileRequest) _then;

/// Create a copy of UploadFileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientId = null,Object? fileName = null,Object? contentType = null,Object? fileSize = null,}) {
  return _then(_self.copyWith(
clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadFileRequest].
extension UploadFileRequestPatterns on UploadFileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadFileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadFileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadFileRequest value)  $default,){
final _that = this;
switch (_that) {
case _UploadFileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadFileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UploadFileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientId,  String fileName,  String contentType,  int fileSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadFileRequest() when $default != null:
return $default(_that.clientId,_that.fileName,_that.contentType,_that.fileSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientId,  String fileName,  String contentType,  int fileSize)  $default,) {final _that = this;
switch (_that) {
case _UploadFileRequest():
return $default(_that.clientId,_that.fileName,_that.contentType,_that.fileSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientId,  String fileName,  String contentType,  int fileSize)?  $default,) {final _that = this;
switch (_that) {
case _UploadFileRequest() when $default != null:
return $default(_that.clientId,_that.fileName,_that.contentType,_that.fileSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadFileRequest implements UploadFileRequest {
  const _UploadFileRequest({required this.clientId, required this.fileName, required this.contentType, required this.fileSize});
  factory _UploadFileRequest.fromJson(Map<String, dynamic> json) => _$UploadFileRequestFromJson(json);

@override final  String clientId;
@override final  String fileName;
@override final  String contentType;
@override final  int fileSize;

/// Create a copy of UploadFileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadFileRequestCopyWith<_UploadFileRequest> get copyWith => __$UploadFileRequestCopyWithImpl<_UploadFileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadFileRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadFileRequest&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientId,fileName,contentType,fileSize);

@override
String toString() {
  return 'UploadFileRequest(clientId: $clientId, fileName: $fileName, contentType: $contentType, fileSize: $fileSize)';
}


}

/// @nodoc
abstract mixin class _$UploadFileRequestCopyWith<$Res> implements $UploadFileRequestCopyWith<$Res> {
  factory _$UploadFileRequestCopyWith(_UploadFileRequest value, $Res Function(_UploadFileRequest) _then) = __$UploadFileRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientId, String fileName, String contentType, int fileSize
});




}
/// @nodoc
class __$UploadFileRequestCopyWithImpl<$Res>
    implements _$UploadFileRequestCopyWith<$Res> {
  __$UploadFileRequestCopyWithImpl(this._self, this._then);

  final _UploadFileRequest _self;
  final $Res Function(_UploadFileRequest) _then;

/// Create a copy of UploadFileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientId = null,Object? fileName = null,Object? contentType = null,Object? fileSize = null,}) {
  return _then(_UploadFileRequest(
clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
