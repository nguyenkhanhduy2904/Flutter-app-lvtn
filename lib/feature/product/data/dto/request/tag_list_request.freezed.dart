// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_list_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TagListRequest {

 List<String> get tagIds;
/// Create a copy of TagListRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagListRequestCopyWith<TagListRequest> get copyWith => _$TagListRequestCopyWithImpl<TagListRequest>(this as TagListRequest, _$identity);

  /// Serializes this TagListRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagListRequest&&const DeepCollectionEquality().equals(other.tagIds, tagIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tagIds));

@override
String toString() {
  return 'TagListRequest(tagIds: $tagIds)';
}


}

/// @nodoc
abstract mixin class $TagListRequestCopyWith<$Res>  {
  factory $TagListRequestCopyWith(TagListRequest value, $Res Function(TagListRequest) _then) = _$TagListRequestCopyWithImpl;
@useResult
$Res call({
 List<String> tagIds
});




}
/// @nodoc
class _$TagListRequestCopyWithImpl<$Res>
    implements $TagListRequestCopyWith<$Res> {
  _$TagListRequestCopyWithImpl(this._self, this._then);

  final TagListRequest _self;
  final $Res Function(TagListRequest) _then;

/// Create a copy of TagListRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tagIds = null,}) {
  return _then(_self.copyWith(
tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [TagListRequest].
extension TagListRequestPatterns on TagListRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagListRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagListRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagListRequest value)  $default,){
final _that = this;
switch (_that) {
case _TagListRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagListRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TagListRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> tagIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagListRequest() when $default != null:
return $default(_that.tagIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> tagIds)  $default,) {final _that = this;
switch (_that) {
case _TagListRequest():
return $default(_that.tagIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> tagIds)?  $default,) {final _that = this;
switch (_that) {
case _TagListRequest() when $default != null:
return $default(_that.tagIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagListRequest implements TagListRequest {
  const _TagListRequest({final  List<String> tagIds = const []}): _tagIds = tagIds;
  factory _TagListRequest.fromJson(Map<String, dynamic> json) => _$TagListRequestFromJson(json);

 final  List<String> _tagIds;
@override@JsonKey() List<String> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}


/// Create a copy of TagListRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagListRequestCopyWith<_TagListRequest> get copyWith => __$TagListRequestCopyWithImpl<_TagListRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagListRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagListRequest&&const DeepCollectionEquality().equals(other._tagIds, _tagIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tagIds));

@override
String toString() {
  return 'TagListRequest(tagIds: $tagIds)';
}


}

/// @nodoc
abstract mixin class _$TagListRequestCopyWith<$Res> implements $TagListRequestCopyWith<$Res> {
  factory _$TagListRequestCopyWith(_TagListRequest value, $Res Function(_TagListRequest) _then) = __$TagListRequestCopyWithImpl;
@override @useResult
$Res call({
 List<String> tagIds
});




}
/// @nodoc
class __$TagListRequestCopyWithImpl<$Res>
    implements _$TagListRequestCopyWith<$Res> {
  __$TagListRequestCopyWithImpl(this._self, this._then);

  final _TagListRequest _self;
  final $Res Function(_TagListRequest) _then;

/// Create a copy of TagListRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tagIds = null,}) {
  return _then(_TagListRequest(
tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
