// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preview_error_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PreviewErrorDto {

 String? get lineId; String? get message; PreviewErrorCode? get code;
/// Create a copy of PreviewErrorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreviewErrorDtoCopyWith<PreviewErrorDto> get copyWith => _$PreviewErrorDtoCopyWithImpl<PreviewErrorDto>(this as PreviewErrorDto, _$identity);

  /// Serializes this PreviewErrorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreviewErrorDto&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineId,message,code);

@override
String toString() {
  return 'PreviewErrorDto(lineId: $lineId, message: $message, code: $code)';
}


}

/// @nodoc
abstract mixin class $PreviewErrorDtoCopyWith<$Res>  {
  factory $PreviewErrorDtoCopyWith(PreviewErrorDto value, $Res Function(PreviewErrorDto) _then) = _$PreviewErrorDtoCopyWithImpl;
@useResult
$Res call({
 String? lineId, String? message, PreviewErrorCode? code
});




}
/// @nodoc
class _$PreviewErrorDtoCopyWithImpl<$Res>
    implements $PreviewErrorDtoCopyWith<$Res> {
  _$PreviewErrorDtoCopyWithImpl(this._self, this._then);

  final PreviewErrorDto _self;
  final $Res Function(PreviewErrorDto) _then;

/// Create a copy of PreviewErrorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lineId = freezed,Object? message = freezed,Object? code = freezed,}) {
  return _then(_self.copyWith(
lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PreviewErrorCode?,
  ));
}

}


/// Adds pattern-matching-related methods to [PreviewErrorDto].
extension PreviewErrorDtoPatterns on PreviewErrorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreviewErrorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreviewErrorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreviewErrorDto value)  $default,){
final _that = this;
switch (_that) {
case _PreviewErrorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreviewErrorDto value)?  $default,){
final _that = this;
switch (_that) {
case _PreviewErrorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? lineId,  String? message,  PreviewErrorCode? code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreviewErrorDto() when $default != null:
return $default(_that.lineId,_that.message,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? lineId,  String? message,  PreviewErrorCode? code)  $default,) {final _that = this;
switch (_that) {
case _PreviewErrorDto():
return $default(_that.lineId,_that.message,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? lineId,  String? message,  PreviewErrorCode? code)?  $default,) {final _that = this;
switch (_that) {
case _PreviewErrorDto() when $default != null:
return $default(_that.lineId,_that.message,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreviewErrorDto implements PreviewErrorDto {
  const _PreviewErrorDto({this.lineId, this.message, this.code});
  factory _PreviewErrorDto.fromJson(Map<String, dynamic> json) => _$PreviewErrorDtoFromJson(json);

@override final  String? lineId;
@override final  String? message;
@override final  PreviewErrorCode? code;

/// Create a copy of PreviewErrorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreviewErrorDtoCopyWith<_PreviewErrorDto> get copyWith => __$PreviewErrorDtoCopyWithImpl<_PreviewErrorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreviewErrorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviewErrorDto&&(identical(other.lineId, lineId) || other.lineId == lineId)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineId,message,code);

@override
String toString() {
  return 'PreviewErrorDto(lineId: $lineId, message: $message, code: $code)';
}


}

/// @nodoc
abstract mixin class _$PreviewErrorDtoCopyWith<$Res> implements $PreviewErrorDtoCopyWith<$Res> {
  factory _$PreviewErrorDtoCopyWith(_PreviewErrorDto value, $Res Function(_PreviewErrorDto) _then) = __$PreviewErrorDtoCopyWithImpl;
@override @useResult
$Res call({
 String? lineId, String? message, PreviewErrorCode? code
});




}
/// @nodoc
class __$PreviewErrorDtoCopyWithImpl<$Res>
    implements _$PreviewErrorDtoCopyWith<$Res> {
  __$PreviewErrorDtoCopyWithImpl(this._self, this._then);

  final _PreviewErrorDto _self;
  final $Res Function(_PreviewErrorDto) _then;

/// Create a copy of PreviewErrorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lineId = freezed,Object? message = freezed,Object? code = freezed,}) {
  return _then(_PreviewErrorDto(
lineId: freezed == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as PreviewErrorCode?,
  ));
}


}

// dart format on
