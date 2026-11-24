// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presigned_upload_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PresignedUploadItem {

 String get clientId; String get uploadId; String get uploadUrl; String get objectKey; String get method;@UtcDateTimeConverter() DateTime get expiresAt;
/// Create a copy of PresignedUploadItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresignedUploadItemCopyWith<PresignedUploadItem> get copyWith => _$PresignedUploadItemCopyWithImpl<PresignedUploadItem>(this as PresignedUploadItem, _$identity);

  /// Serializes this PresignedUploadItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresignedUploadItem&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.uploadUrl, uploadUrl) || other.uploadUrl == uploadUrl)&&(identical(other.objectKey, objectKey) || other.objectKey == objectKey)&&(identical(other.method, method) || other.method == method)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientId,uploadId,uploadUrl,objectKey,method,expiresAt);

@override
String toString() {
  return 'PresignedUploadItem(clientId: $clientId, uploadId: $uploadId, uploadUrl: $uploadUrl, objectKey: $objectKey, method: $method, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $PresignedUploadItemCopyWith<$Res>  {
  factory $PresignedUploadItemCopyWith(PresignedUploadItem value, $Res Function(PresignedUploadItem) _then) = _$PresignedUploadItemCopyWithImpl;
@useResult
$Res call({
 String clientId, String uploadId, String uploadUrl, String objectKey, String method,@UtcDateTimeConverter() DateTime expiresAt
});




}
/// @nodoc
class _$PresignedUploadItemCopyWithImpl<$Res>
    implements $PresignedUploadItemCopyWith<$Res> {
  _$PresignedUploadItemCopyWithImpl(this._self, this._then);

  final PresignedUploadItem _self;
  final $Res Function(PresignedUploadItem) _then;

/// Create a copy of PresignedUploadItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientId = null,Object? uploadId = null,Object? uploadUrl = null,Object? objectKey = null,Object? method = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,uploadUrl: null == uploadUrl ? _self.uploadUrl : uploadUrl // ignore: cast_nullable_to_non_nullable
as String,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PresignedUploadItem].
extension PresignedUploadItemPatterns on PresignedUploadItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PresignedUploadItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PresignedUploadItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PresignedUploadItem value)  $default,){
final _that = this;
switch (_that) {
case _PresignedUploadItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PresignedUploadItem value)?  $default,){
final _that = this;
switch (_that) {
case _PresignedUploadItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientId,  String uploadId,  String uploadUrl,  String objectKey,  String method, @UtcDateTimeConverter()  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PresignedUploadItem() when $default != null:
return $default(_that.clientId,_that.uploadId,_that.uploadUrl,_that.objectKey,_that.method,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientId,  String uploadId,  String uploadUrl,  String objectKey,  String method, @UtcDateTimeConverter()  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _PresignedUploadItem():
return $default(_that.clientId,_that.uploadId,_that.uploadUrl,_that.objectKey,_that.method,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientId,  String uploadId,  String uploadUrl,  String objectKey,  String method, @UtcDateTimeConverter()  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _PresignedUploadItem() when $default != null:
return $default(_that.clientId,_that.uploadId,_that.uploadUrl,_that.objectKey,_that.method,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PresignedUploadItem implements PresignedUploadItem {
  const _PresignedUploadItem({required this.clientId, required this.uploadId, required this.uploadUrl, required this.objectKey, required this.method, @UtcDateTimeConverter() required this.expiresAt});
  factory _PresignedUploadItem.fromJson(Map<String, dynamic> json) => _$PresignedUploadItemFromJson(json);

@override final  String clientId;
@override final  String uploadId;
@override final  String uploadUrl;
@override final  String objectKey;
@override final  String method;
@override@UtcDateTimeConverter() final  DateTime expiresAt;

/// Create a copy of PresignedUploadItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PresignedUploadItemCopyWith<_PresignedUploadItem> get copyWith => __$PresignedUploadItemCopyWithImpl<_PresignedUploadItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PresignedUploadItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PresignedUploadItem&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.uploadUrl, uploadUrl) || other.uploadUrl == uploadUrl)&&(identical(other.objectKey, objectKey) || other.objectKey == objectKey)&&(identical(other.method, method) || other.method == method)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,clientId,uploadId,uploadUrl,objectKey,method,expiresAt);

@override
String toString() {
  return 'PresignedUploadItem(clientId: $clientId, uploadId: $uploadId, uploadUrl: $uploadUrl, objectKey: $objectKey, method: $method, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$PresignedUploadItemCopyWith<$Res> implements $PresignedUploadItemCopyWith<$Res> {
  factory _$PresignedUploadItemCopyWith(_PresignedUploadItem value, $Res Function(_PresignedUploadItem) _then) = __$PresignedUploadItemCopyWithImpl;
@override @useResult
$Res call({
 String clientId, String uploadId, String uploadUrl, String objectKey, String method,@UtcDateTimeConverter() DateTime expiresAt
});




}
/// @nodoc
class __$PresignedUploadItemCopyWithImpl<$Res>
    implements _$PresignedUploadItemCopyWith<$Res> {
  __$PresignedUploadItemCopyWithImpl(this._self, this._then);

  final _PresignedUploadItem _self;
  final $Res Function(_PresignedUploadItem) _then;

/// Create a copy of PresignedUploadItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientId = null,Object? uploadId = null,Object? uploadUrl = null,Object? objectKey = null,Object? method = null,Object? expiresAt = null,}) {
  return _then(_PresignedUploadItem(
clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,uploadUrl: null == uploadUrl ? _self.uploadUrl : uploadUrl // ignore: cast_nullable_to_non_nullable
as String,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
