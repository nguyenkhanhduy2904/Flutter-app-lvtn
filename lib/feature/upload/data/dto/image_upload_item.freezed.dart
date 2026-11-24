// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_upload_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageUploadItem {

 String get localId; XFile get file; ImageUploadStatus get status; String? get uploadId; double get progress; String? get errorMessage;
/// Create a copy of ImageUploadItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageUploadItemCopyWith<ImageUploadItem> get copyWith => _$ImageUploadItemCopyWithImpl<ImageUploadItem>(this as ImageUploadItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageUploadItem&&(identical(other.localId, localId) || other.localId == localId)&&(identical(other.file, file) || other.file == file)&&(identical(other.status, status) || other.status == status)&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,localId,file,status,uploadId,progress,errorMessage);

@override
String toString() {
  return 'ImageUploadItem(localId: $localId, file: $file, status: $status, uploadId: $uploadId, progress: $progress, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ImageUploadItemCopyWith<$Res>  {
  factory $ImageUploadItemCopyWith(ImageUploadItem value, $Res Function(ImageUploadItem) _then) = _$ImageUploadItemCopyWithImpl;
@useResult
$Res call({
 String localId, XFile file, ImageUploadStatus status, String? uploadId, double progress, String? errorMessage
});




}
/// @nodoc
class _$ImageUploadItemCopyWithImpl<$Res>
    implements $ImageUploadItemCopyWith<$Res> {
  _$ImageUploadItemCopyWithImpl(this._self, this._then);

  final ImageUploadItem _self;
  final $Res Function(ImageUploadItem) _then;

/// Create a copy of ImageUploadItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localId = null,Object? file = null,Object? status = null,Object? uploadId = freezed,Object? progress = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as XFile,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ImageUploadStatus,uploadId: freezed == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String?,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageUploadItem].
extension ImageUploadItemPatterns on ImageUploadItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageUploadItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageUploadItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageUploadItem value)  $default,){
final _that = this;
switch (_that) {
case _ImageUploadItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageUploadItem value)?  $default,){
final _that = this;
switch (_that) {
case _ImageUploadItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String localId,  XFile file,  ImageUploadStatus status,  String? uploadId,  double progress,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageUploadItem() when $default != null:
return $default(_that.localId,_that.file,_that.status,_that.uploadId,_that.progress,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String localId,  XFile file,  ImageUploadStatus status,  String? uploadId,  double progress,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ImageUploadItem():
return $default(_that.localId,_that.file,_that.status,_that.uploadId,_that.progress,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String localId,  XFile file,  ImageUploadStatus status,  String? uploadId,  double progress,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ImageUploadItem() when $default != null:
return $default(_that.localId,_that.file,_that.status,_that.uploadId,_that.progress,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ImageUploadItem implements ImageUploadItem {
  const _ImageUploadItem({required this.localId, required this.file, this.status = ImageUploadStatus.waiting, this.uploadId, this.progress = 0.0, this.errorMessage});
  

@override final  String localId;
@override final  XFile file;
@override@JsonKey() final  ImageUploadStatus status;
@override final  String? uploadId;
@override@JsonKey() final  double progress;
@override final  String? errorMessage;

/// Create a copy of ImageUploadItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageUploadItemCopyWith<_ImageUploadItem> get copyWith => __$ImageUploadItemCopyWithImpl<_ImageUploadItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageUploadItem&&(identical(other.localId, localId) || other.localId == localId)&&(identical(other.file, file) || other.file == file)&&(identical(other.status, status) || other.status == status)&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,localId,file,status,uploadId,progress,errorMessage);

@override
String toString() {
  return 'ImageUploadItem(localId: $localId, file: $file, status: $status, uploadId: $uploadId, progress: $progress, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ImageUploadItemCopyWith<$Res> implements $ImageUploadItemCopyWith<$Res> {
  factory _$ImageUploadItemCopyWith(_ImageUploadItem value, $Res Function(_ImageUploadItem) _then) = __$ImageUploadItemCopyWithImpl;
@override @useResult
$Res call({
 String localId, XFile file, ImageUploadStatus status, String? uploadId, double progress, String? errorMessage
});




}
/// @nodoc
class __$ImageUploadItemCopyWithImpl<$Res>
    implements _$ImageUploadItemCopyWith<$Res> {
  __$ImageUploadItemCopyWithImpl(this._self, this._then);

  final _ImageUploadItem _self;
  final $Res Function(_ImageUploadItem) _then;

/// Create a copy of ImageUploadItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localId = null,Object? file = null,Object? status = null,Object? uploadId = freezed,Object? progress = null,Object? errorMessage = freezed,}) {
  return _then(_ImageUploadItem(
localId: null == localId ? _self.localId : localId // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as XFile,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ImageUploadStatus,uploadId: freezed == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String?,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
