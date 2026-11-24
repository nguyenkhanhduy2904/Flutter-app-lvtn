// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_upload_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CompleteUploadItem {

 String get uploadId; UploadStatus get status; String get message;
/// Create a copy of CompleteUploadItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteUploadItemCopyWith<CompleteUploadItem> get copyWith => _$CompleteUploadItemCopyWithImpl<CompleteUploadItem>(this as CompleteUploadItem, _$identity);

  /// Serializes this CompleteUploadItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteUploadItem&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uploadId,status,message);

@override
String toString() {
  return 'CompleteUploadItem(uploadId: $uploadId, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class $CompleteUploadItemCopyWith<$Res>  {
  factory $CompleteUploadItemCopyWith(CompleteUploadItem value, $Res Function(CompleteUploadItem) _then) = _$CompleteUploadItemCopyWithImpl;
@useResult
$Res call({
 String uploadId, UploadStatus status, String message
});




}
/// @nodoc
class _$CompleteUploadItemCopyWithImpl<$Res>
    implements $CompleteUploadItemCopyWith<$Res> {
  _$CompleteUploadItemCopyWithImpl(this._self, this._then);

  final CompleteUploadItem _self;
  final $Res Function(CompleteUploadItem) _then;

/// Create a copy of CompleteUploadItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadId = null,Object? status = null,Object? message = null,}) {
  return _then(_self.copyWith(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UploadStatus,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CompleteUploadItem].
extension CompleteUploadItemPatterns on CompleteUploadItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteUploadItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteUploadItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteUploadItem value)  $default,){
final _that = this;
switch (_that) {
case _CompleteUploadItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteUploadItem value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteUploadItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uploadId,  UploadStatus status,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteUploadItem() when $default != null:
return $default(_that.uploadId,_that.status,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uploadId,  UploadStatus status,  String message)  $default,) {final _that = this;
switch (_that) {
case _CompleteUploadItem():
return $default(_that.uploadId,_that.status,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uploadId,  UploadStatus status,  String message)?  $default,) {final _that = this;
switch (_that) {
case _CompleteUploadItem() when $default != null:
return $default(_that.uploadId,_that.status,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompleteUploadItem implements CompleteUploadItem {
  const _CompleteUploadItem({required this.uploadId, required this.status, required this.message});
  factory _CompleteUploadItem.fromJson(Map<String, dynamic> json) => _$CompleteUploadItemFromJson(json);

@override final  String uploadId;
@override final  UploadStatus status;
@override final  String message;

/// Create a copy of CompleteUploadItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteUploadItemCopyWith<_CompleteUploadItem> get copyWith => __$CompleteUploadItemCopyWithImpl<_CompleteUploadItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompleteUploadItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteUploadItem&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,uploadId,status,message);

@override
String toString() {
  return 'CompleteUploadItem(uploadId: $uploadId, status: $status, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CompleteUploadItemCopyWith<$Res> implements $CompleteUploadItemCopyWith<$Res> {
  factory _$CompleteUploadItemCopyWith(_CompleteUploadItem value, $Res Function(_CompleteUploadItem) _then) = __$CompleteUploadItemCopyWithImpl;
@override @useResult
$Res call({
 String uploadId, UploadStatus status, String message
});




}
/// @nodoc
class __$CompleteUploadItemCopyWithImpl<$Res>
    implements _$CompleteUploadItemCopyWith<$Res> {
  __$CompleteUploadItemCopyWithImpl(this._self, this._then);

  final _CompleteUploadItem _self;
  final $Res Function(_CompleteUploadItem) _then;

/// Create a copy of CompleteUploadItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadId = null,Object? status = null,Object? message = null,}) {
  return _then(_CompleteUploadItem(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UploadStatus,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
