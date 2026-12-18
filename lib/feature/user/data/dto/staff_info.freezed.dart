// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffInfo {

 UserInfoResponse get info; BranchInfoResponse get branch;
/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffInfoCopyWith<StaffInfo> get copyWith => _$StaffInfoCopyWithImpl<StaffInfo>(this as StaffInfo, _$identity);

  /// Serializes this StaffInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffInfo&&(identical(other.info, info) || other.info == info)&&(identical(other.branch, branch) || other.branch == branch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,info,branch);

@override
String toString() {
  return 'StaffInfo(info: $info, branch: $branch)';
}


}

/// @nodoc
abstract mixin class $StaffInfoCopyWith<$Res>  {
  factory $StaffInfoCopyWith(StaffInfo value, $Res Function(StaffInfo) _then) = _$StaffInfoCopyWithImpl;
@useResult
$Res call({
 UserInfoResponse info, BranchInfoResponse branch
});


$UserInfoResponseCopyWith<$Res> get info;$BranchInfoResponseCopyWith<$Res> get branch;

}
/// @nodoc
class _$StaffInfoCopyWithImpl<$Res>
    implements $StaffInfoCopyWith<$Res> {
  _$StaffInfoCopyWithImpl(this._self, this._then);

  final StaffInfo _self;
  final $Res Function(StaffInfo) _then;

/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? info = null,Object? branch = null,}) {
  return _then(_self.copyWith(
info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as UserInfoResponse,branch: null == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse,
  ));
}
/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<$Res> get info {
  
  return $UserInfoResponseCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res> get branch {
  
  return $BranchInfoResponseCopyWith<$Res>(_self.branch, (value) {
    return _then(_self.copyWith(branch: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffInfo].
extension StaffInfoPatterns on StaffInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffInfo value)  $default,){
final _that = this;
switch (_that) {
case _StaffInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffInfo value)?  $default,){
final _that = this;
switch (_that) {
case _StaffInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserInfoResponse info,  BranchInfoResponse branch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffInfo() when $default != null:
return $default(_that.info,_that.branch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserInfoResponse info,  BranchInfoResponse branch)  $default,) {final _that = this;
switch (_that) {
case _StaffInfo():
return $default(_that.info,_that.branch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserInfoResponse info,  BranchInfoResponse branch)?  $default,) {final _that = this;
switch (_that) {
case _StaffInfo() when $default != null:
return $default(_that.info,_that.branch);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffInfo implements StaffInfo {
  const _StaffInfo({required this.info, required this.branch});
  factory _StaffInfo.fromJson(Map<String, dynamic> json) => _$StaffInfoFromJson(json);

@override final  UserInfoResponse info;
@override final  BranchInfoResponse branch;

/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffInfoCopyWith<_StaffInfo> get copyWith => __$StaffInfoCopyWithImpl<_StaffInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffInfo&&(identical(other.info, info) || other.info == info)&&(identical(other.branch, branch) || other.branch == branch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,info,branch);

@override
String toString() {
  return 'StaffInfo(info: $info, branch: $branch)';
}


}

/// @nodoc
abstract mixin class _$StaffInfoCopyWith<$Res> implements $StaffInfoCopyWith<$Res> {
  factory _$StaffInfoCopyWith(_StaffInfo value, $Res Function(_StaffInfo) _then) = __$StaffInfoCopyWithImpl;
@override @useResult
$Res call({
 UserInfoResponse info, BranchInfoResponse branch
});


@override $UserInfoResponseCopyWith<$Res> get info;@override $BranchInfoResponseCopyWith<$Res> get branch;

}
/// @nodoc
class __$StaffInfoCopyWithImpl<$Res>
    implements _$StaffInfoCopyWith<$Res> {
  __$StaffInfoCopyWithImpl(this._self, this._then);

  final _StaffInfo _self;
  final $Res Function(_StaffInfo) _then;

/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? info = null,Object? branch = null,}) {
  return _then(_StaffInfo(
info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as UserInfoResponse,branch: null == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse,
  ));
}

/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<$Res> get info {
  
  return $UserInfoResponseCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of StaffInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res> get branch {
  
  return $BranchInfoResponseCopyWith<$Res>(_self.branch, (value) {
    return _then(_self.copyWith(branch: value));
  });
}
}

// dart format on
