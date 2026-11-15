// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_tag_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateTagRequest {

 String? get name; TagStatus? get status;
/// Create a copy of UpdateTagRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTagRequestCopyWith<UpdateTagRequest> get copyWith => _$UpdateTagRequestCopyWithImpl<UpdateTagRequest>(this as UpdateTagRequest, _$identity);

  /// Serializes this UpdateTagRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTagRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,status);

@override
String toString() {
  return 'UpdateTagRequest(name: $name, status: $status)';
}


}

/// @nodoc
abstract mixin class $UpdateTagRequestCopyWith<$Res>  {
  factory $UpdateTagRequestCopyWith(UpdateTagRequest value, $Res Function(UpdateTagRequest) _then) = _$UpdateTagRequestCopyWithImpl;
@useResult
$Res call({
 String? name, TagStatus? status
});




}
/// @nodoc
class _$UpdateTagRequestCopyWithImpl<$Res>
    implements $UpdateTagRequestCopyWith<$Res> {
  _$UpdateTagRequestCopyWithImpl(this._self, this._then);

  final UpdateTagRequest _self;
  final $Res Function(UpdateTagRequest) _then;

/// Create a copy of UpdateTagRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateTagRequest].
extension UpdateTagRequestPatterns on UpdateTagRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateTagRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateTagRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateTagRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateTagRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateTagRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateTagRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  TagStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateTagRequest() when $default != null:
return $default(_that.name,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  TagStatus? status)  $default,) {final _that = this;
switch (_that) {
case _UpdateTagRequest():
return $default(_that.name,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  TagStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateTagRequest() when $default != null:
return $default(_that.name,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateTagRequest implements UpdateTagRequest {
  const _UpdateTagRequest({this.name, this.status});
  factory _UpdateTagRequest.fromJson(Map<String, dynamic> json) => _$UpdateTagRequestFromJson(json);

@override final  String? name;
@override final  TagStatus? status;

/// Create a copy of UpdateTagRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTagRequestCopyWith<_UpdateTagRequest> get copyWith => __$UpdateTagRequestCopyWithImpl<_UpdateTagRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateTagRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTagRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,status);

@override
String toString() {
  return 'UpdateTagRequest(name: $name, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateTagRequestCopyWith<$Res> implements $UpdateTagRequestCopyWith<$Res> {
  factory _$UpdateTagRequestCopyWith(_UpdateTagRequest value, $Res Function(_UpdateTagRequest) _then) = __$UpdateTagRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name, TagStatus? status
});




}
/// @nodoc
class __$UpdateTagRequestCopyWithImpl<$Res>
    implements _$UpdateTagRequestCopyWith<$Res> {
  __$UpdateTagRequestCopyWithImpl(this._self, this._then);

  final _UpdateTagRequest _self;
  final $Res Function(_UpdateTagRequest) _then;

/// Create a copy of UpdateTagRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? status = freezed,}) {
  return _then(_UpdateTagRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagStatus?,
  ));
}


}

// dart format on
