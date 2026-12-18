// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_new_staff_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateNewStaffState {

 CreateNewStaffStatus get createStatus; BranchListLoadStatus get branchListLoadStatus; List<BranchInfoResponse> get branches; String? get errorMessage; UserInfoResponse? get response;
/// Create a copy of CreateNewStaffState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNewStaffStateCopyWith<CreateNewStaffState> get copyWith => _$CreateNewStaffStateCopyWithImpl<CreateNewStaffState>(this as CreateNewStaffState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewStaffState&&(identical(other.createStatus, createStatus) || other.createStatus == createStatus)&&(identical(other.branchListLoadStatus, branchListLoadStatus) || other.branchListLoadStatus == branchListLoadStatus)&&const DeepCollectionEquality().equals(other.branches, branches)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,createStatus,branchListLoadStatus,const DeepCollectionEquality().hash(branches),errorMessage,response);

@override
String toString() {
  return 'CreateNewStaffState(createStatus: $createStatus, branchListLoadStatus: $branchListLoadStatus, branches: $branches, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $CreateNewStaffStateCopyWith<$Res>  {
  factory $CreateNewStaffStateCopyWith(CreateNewStaffState value, $Res Function(CreateNewStaffState) _then) = _$CreateNewStaffStateCopyWithImpl;
@useResult
$Res call({
 CreateNewStaffStatus createStatus, BranchListLoadStatus branchListLoadStatus, List<BranchInfoResponse> branches, String? errorMessage, UserInfoResponse? response
});


$UserInfoResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$CreateNewStaffStateCopyWithImpl<$Res>
    implements $CreateNewStaffStateCopyWith<$Res> {
  _$CreateNewStaffStateCopyWithImpl(this._self, this._then);

  final CreateNewStaffState _self;
  final $Res Function(CreateNewStaffState) _then;

/// Create a copy of CreateNewStaffState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createStatus = null,Object? branchListLoadStatus = null,Object? branches = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
createStatus: null == createStatus ? _self.createStatus : createStatus // ignore: cast_nullable_to_non_nullable
as CreateNewStaffStatus,branchListLoadStatus: null == branchListLoadStatus ? _self.branchListLoadStatus : branchListLoadStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as UserInfoResponse?,
  ));
}
/// Create a copy of CreateNewStaffState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $UserInfoResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateNewStaffState].
extension CreateNewStaffStatePatterns on CreateNewStaffState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateNewStaffState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateNewStaffState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateNewStaffState value)  $default,){
final _that = this;
switch (_that) {
case _CreateNewStaffState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateNewStaffState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateNewStaffState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CreateNewStaffStatus createStatus,  BranchListLoadStatus branchListLoadStatus,  List<BranchInfoResponse> branches,  String? errorMessage,  UserInfoResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateNewStaffState() when $default != null:
return $default(_that.createStatus,_that.branchListLoadStatus,_that.branches,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CreateNewStaffStatus createStatus,  BranchListLoadStatus branchListLoadStatus,  List<BranchInfoResponse> branches,  String? errorMessage,  UserInfoResponse? response)  $default,) {final _that = this;
switch (_that) {
case _CreateNewStaffState():
return $default(_that.createStatus,_that.branchListLoadStatus,_that.branches,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CreateNewStaffStatus createStatus,  BranchListLoadStatus branchListLoadStatus,  List<BranchInfoResponse> branches,  String? errorMessage,  UserInfoResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _CreateNewStaffState() when $default != null:
return $default(_that.createStatus,_that.branchListLoadStatus,_that.branches,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _CreateNewStaffState implements CreateNewStaffState {
  const _CreateNewStaffState({this.createStatus = CreateNewStaffStatus.idle, this.branchListLoadStatus = BranchListLoadStatus.initial, final  List<BranchInfoResponse> branches = const [], this.errorMessage, this.response}): _branches = branches;
  

@override@JsonKey() final  CreateNewStaffStatus createStatus;
@override@JsonKey() final  BranchListLoadStatus branchListLoadStatus;
 final  List<BranchInfoResponse> _branches;
@override@JsonKey() List<BranchInfoResponse> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}

@override final  String? errorMessage;
@override final  UserInfoResponse? response;

/// Create a copy of CreateNewStaffState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateNewStaffStateCopyWith<_CreateNewStaffState> get copyWith => __$CreateNewStaffStateCopyWithImpl<_CreateNewStaffState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateNewStaffState&&(identical(other.createStatus, createStatus) || other.createStatus == createStatus)&&(identical(other.branchListLoadStatus, branchListLoadStatus) || other.branchListLoadStatus == branchListLoadStatus)&&const DeepCollectionEquality().equals(other._branches, _branches)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,createStatus,branchListLoadStatus,const DeepCollectionEquality().hash(_branches),errorMessage,response);

@override
String toString() {
  return 'CreateNewStaffState(createStatus: $createStatus, branchListLoadStatus: $branchListLoadStatus, branches: $branches, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$CreateNewStaffStateCopyWith<$Res> implements $CreateNewStaffStateCopyWith<$Res> {
  factory _$CreateNewStaffStateCopyWith(_CreateNewStaffState value, $Res Function(_CreateNewStaffState) _then) = __$CreateNewStaffStateCopyWithImpl;
@override @useResult
$Res call({
 CreateNewStaffStatus createStatus, BranchListLoadStatus branchListLoadStatus, List<BranchInfoResponse> branches, String? errorMessage, UserInfoResponse? response
});


@override $UserInfoResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$CreateNewStaffStateCopyWithImpl<$Res>
    implements _$CreateNewStaffStateCopyWith<$Res> {
  __$CreateNewStaffStateCopyWithImpl(this._self, this._then);

  final _CreateNewStaffState _self;
  final $Res Function(_CreateNewStaffState) _then;

/// Create a copy of CreateNewStaffState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createStatus = null,Object? branchListLoadStatus = null,Object? branches = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_CreateNewStaffState(
createStatus: null == createStatus ? _self.createStatus : createStatus // ignore: cast_nullable_to_non_nullable
as CreateNewStaffStatus,branchListLoadStatus: null == branchListLoadStatus ? _self.branchListLoadStatus : branchListLoadStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as UserInfoResponse?,
  ));
}

/// Create a copy of CreateNewStaffState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserInfoResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $UserInfoResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
