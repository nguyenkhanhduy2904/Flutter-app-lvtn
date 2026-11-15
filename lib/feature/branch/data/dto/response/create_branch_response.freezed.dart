// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_branch_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateBranchResponse {

 BranchInfoResponse get branchInfoResponse;
/// Create a copy of CreateBranchResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateBranchResponseCopyWith<CreateBranchResponse> get copyWith => _$CreateBranchResponseCopyWithImpl<CreateBranchResponse>(this as CreateBranchResponse, _$identity);

  /// Serializes this CreateBranchResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateBranchResponse&&(identical(other.branchInfoResponse, branchInfoResponse) || other.branchInfoResponse == branchInfoResponse));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchInfoResponse);

@override
String toString() {
  return 'CreateBranchResponse(branchInfoResponse: $branchInfoResponse)';
}


}

/// @nodoc
abstract mixin class $CreateBranchResponseCopyWith<$Res>  {
  factory $CreateBranchResponseCopyWith(CreateBranchResponse value, $Res Function(CreateBranchResponse) _then) = _$CreateBranchResponseCopyWithImpl;
@useResult
$Res call({
 BranchInfoResponse branchInfoResponse
});


$BranchInfoResponseCopyWith<$Res> get branchInfoResponse;

}
/// @nodoc
class _$CreateBranchResponseCopyWithImpl<$Res>
    implements $CreateBranchResponseCopyWith<$Res> {
  _$CreateBranchResponseCopyWithImpl(this._self, this._then);

  final CreateBranchResponse _self;
  final $Res Function(CreateBranchResponse) _then;

/// Create a copy of CreateBranchResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchInfoResponse = null,}) {
  return _then(_self.copyWith(
branchInfoResponse: null == branchInfoResponse ? _self.branchInfoResponse : branchInfoResponse // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse,
  ));
}
/// Create a copy of CreateBranchResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res> get branchInfoResponse {
  
  return $BranchInfoResponseCopyWith<$Res>(_self.branchInfoResponse, (value) {
    return _then(_self.copyWith(branchInfoResponse: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateBranchResponse].
extension CreateBranchResponsePatterns on CreateBranchResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateBranchResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateBranchResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateBranchResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreateBranchResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateBranchResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreateBranchResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchInfoResponse branchInfoResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateBranchResponse() when $default != null:
return $default(_that.branchInfoResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchInfoResponse branchInfoResponse)  $default,) {final _that = this;
switch (_that) {
case _CreateBranchResponse():
return $default(_that.branchInfoResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchInfoResponse branchInfoResponse)?  $default,) {final _that = this;
switch (_that) {
case _CreateBranchResponse() when $default != null:
return $default(_that.branchInfoResponse);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateBranchResponse implements CreateBranchResponse {
  const _CreateBranchResponse({required this.branchInfoResponse});
  factory _CreateBranchResponse.fromJson(Map<String, dynamic> json) => _$CreateBranchResponseFromJson(json);

@override final  BranchInfoResponse branchInfoResponse;

/// Create a copy of CreateBranchResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateBranchResponseCopyWith<_CreateBranchResponse> get copyWith => __$CreateBranchResponseCopyWithImpl<_CreateBranchResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateBranchResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateBranchResponse&&(identical(other.branchInfoResponse, branchInfoResponse) || other.branchInfoResponse == branchInfoResponse));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchInfoResponse);

@override
String toString() {
  return 'CreateBranchResponse(branchInfoResponse: $branchInfoResponse)';
}


}

/// @nodoc
abstract mixin class _$CreateBranchResponseCopyWith<$Res> implements $CreateBranchResponseCopyWith<$Res> {
  factory _$CreateBranchResponseCopyWith(_CreateBranchResponse value, $Res Function(_CreateBranchResponse) _then) = __$CreateBranchResponseCopyWithImpl;
@override @useResult
$Res call({
 BranchInfoResponse branchInfoResponse
});


@override $BranchInfoResponseCopyWith<$Res> get branchInfoResponse;

}
/// @nodoc
class __$CreateBranchResponseCopyWithImpl<$Res>
    implements _$CreateBranchResponseCopyWith<$Res> {
  __$CreateBranchResponseCopyWithImpl(this._self, this._then);

  final _CreateBranchResponse _self;
  final $Res Function(_CreateBranchResponse) _then;

/// Create a copy of CreateBranchResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchInfoResponse = null,}) {
  return _then(_CreateBranchResponse(
branchInfoResponse: null == branchInfoResponse ? _self.branchInfoResponse : branchInfoResponse // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse,
  ));
}

/// Create a copy of CreateBranchResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res> get branchInfoResponse {
  
  return $BranchInfoResponseCopyWith<$Res>(_self.branchInfoResponse, (value) {
    return _then(_self.copyWith(branchInfoResponse: value));
  });
}
}

// dart format on
