// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_staff_info_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateStaffInfoState {

 UpdateStaffInfoStatus get updateStatus; BranchListLoadStatus get branchListLoadStatus; List<BranchInfoResponse> get branches; String? get errorMessage; StaffInfo? get response;
/// Create a copy of UpdateStaffInfoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateStaffInfoStateCopyWith<UpdateStaffInfoState> get copyWith => _$UpdateStaffInfoStateCopyWithImpl<UpdateStaffInfoState>(this as UpdateStaffInfoState, _$identity);

  /// Serializes this UpdateStaffInfoState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateStaffInfoState&&(identical(other.updateStatus, updateStatus) || other.updateStatus == updateStatus)&&(identical(other.branchListLoadStatus, branchListLoadStatus) || other.branchListLoadStatus == branchListLoadStatus)&&const DeepCollectionEquality().equals(other.branches, branches)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,updateStatus,branchListLoadStatus,const DeepCollectionEquality().hash(branches),errorMessage,response);

@override
String toString() {
  return 'UpdateStaffInfoState(updateStatus: $updateStatus, branchListLoadStatus: $branchListLoadStatus, branches: $branches, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class $UpdateStaffInfoStateCopyWith<$Res>  {
  factory $UpdateStaffInfoStateCopyWith(UpdateStaffInfoState value, $Res Function(UpdateStaffInfoState) _then) = _$UpdateStaffInfoStateCopyWithImpl;
@useResult
$Res call({
 UpdateStaffInfoStatus updateStatus, BranchListLoadStatus branchListLoadStatus, List<BranchInfoResponse> branches, String? errorMessage, StaffInfo? response
});


$StaffInfoCopyWith<$Res>? get response;

}
/// @nodoc
class _$UpdateStaffInfoStateCopyWithImpl<$Res>
    implements $UpdateStaffInfoStateCopyWith<$Res> {
  _$UpdateStaffInfoStateCopyWithImpl(this._self, this._then);

  final UpdateStaffInfoState _self;
  final $Res Function(UpdateStaffInfoState) _then;

/// Create a copy of UpdateStaffInfoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updateStatus = null,Object? branchListLoadStatus = null,Object? branches = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_self.copyWith(
updateStatus: null == updateStatus ? _self.updateStatus : updateStatus // ignore: cast_nullable_to_non_nullable
as UpdateStaffInfoStatus,branchListLoadStatus: null == branchListLoadStatus ? _self.branchListLoadStatus : branchListLoadStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as StaffInfo?,
  ));
}
/// Create a copy of UpdateStaffInfoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffInfoCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $StaffInfoCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpdateStaffInfoState].
extension UpdateStaffInfoStatePatterns on UpdateStaffInfoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateStaffInfoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateStaffInfoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateStaffInfoState value)  $default,){
final _that = this;
switch (_that) {
case _UpdateStaffInfoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateStaffInfoState value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateStaffInfoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UpdateStaffInfoStatus updateStatus,  BranchListLoadStatus branchListLoadStatus,  List<BranchInfoResponse> branches,  String? errorMessage,  StaffInfo? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateStaffInfoState() when $default != null:
return $default(_that.updateStatus,_that.branchListLoadStatus,_that.branches,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UpdateStaffInfoStatus updateStatus,  BranchListLoadStatus branchListLoadStatus,  List<BranchInfoResponse> branches,  String? errorMessage,  StaffInfo? response)  $default,) {final _that = this;
switch (_that) {
case _UpdateStaffInfoState():
return $default(_that.updateStatus,_that.branchListLoadStatus,_that.branches,_that.errorMessage,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UpdateStaffInfoStatus updateStatus,  BranchListLoadStatus branchListLoadStatus,  List<BranchInfoResponse> branches,  String? errorMessage,  StaffInfo? response)?  $default,) {final _that = this;
switch (_that) {
case _UpdateStaffInfoState() when $default != null:
return $default(_that.updateStatus,_that.branchListLoadStatus,_that.branches,_that.errorMessage,_that.response);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateStaffInfoState implements UpdateStaffInfoState {
  const _UpdateStaffInfoState({this.updateStatus = UpdateStaffInfoStatus.idle, this.branchListLoadStatus = BranchListLoadStatus.initial, final  List<BranchInfoResponse> branches = const [], this.errorMessage, this.response}): _branches = branches;
  factory _UpdateStaffInfoState.fromJson(Map<String, dynamic> json) => _$UpdateStaffInfoStateFromJson(json);

@override@JsonKey() final  UpdateStaffInfoStatus updateStatus;
@override@JsonKey() final  BranchListLoadStatus branchListLoadStatus;
 final  List<BranchInfoResponse> _branches;
@override@JsonKey() List<BranchInfoResponse> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}

@override final  String? errorMessage;
@override final  StaffInfo? response;

/// Create a copy of UpdateStaffInfoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateStaffInfoStateCopyWith<_UpdateStaffInfoState> get copyWith => __$UpdateStaffInfoStateCopyWithImpl<_UpdateStaffInfoState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateStaffInfoStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateStaffInfoState&&(identical(other.updateStatus, updateStatus) || other.updateStatus == updateStatus)&&(identical(other.branchListLoadStatus, branchListLoadStatus) || other.branchListLoadStatus == branchListLoadStatus)&&const DeepCollectionEquality().equals(other._branches, _branches)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,updateStatus,branchListLoadStatus,const DeepCollectionEquality().hash(_branches),errorMessage,response);

@override
String toString() {
  return 'UpdateStaffInfoState(updateStatus: $updateStatus, branchListLoadStatus: $branchListLoadStatus, branches: $branches, errorMessage: $errorMessage, response: $response)';
}


}

/// @nodoc
abstract mixin class _$UpdateStaffInfoStateCopyWith<$Res> implements $UpdateStaffInfoStateCopyWith<$Res> {
  factory _$UpdateStaffInfoStateCopyWith(_UpdateStaffInfoState value, $Res Function(_UpdateStaffInfoState) _then) = __$UpdateStaffInfoStateCopyWithImpl;
@override @useResult
$Res call({
 UpdateStaffInfoStatus updateStatus, BranchListLoadStatus branchListLoadStatus, List<BranchInfoResponse> branches, String? errorMessage, StaffInfo? response
});


@override $StaffInfoCopyWith<$Res>? get response;

}
/// @nodoc
class __$UpdateStaffInfoStateCopyWithImpl<$Res>
    implements _$UpdateStaffInfoStateCopyWith<$Res> {
  __$UpdateStaffInfoStateCopyWithImpl(this._self, this._then);

  final _UpdateStaffInfoState _self;
  final $Res Function(_UpdateStaffInfoState) _then;

/// Create a copy of UpdateStaffInfoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updateStatus = null,Object? branchListLoadStatus = null,Object? branches = null,Object? errorMessage = freezed,Object? response = freezed,}) {
  return _then(_UpdateStaffInfoState(
updateStatus: null == updateStatus ? _self.updateStatus : updateStatus // ignore: cast_nullable_to_non_nullable
as UpdateStaffInfoStatus,branchListLoadStatus: null == branchListLoadStatus ? _self.branchListLoadStatus : branchListLoadStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as StaffInfo?,
  ));
}

/// Create a copy of UpdateStaffInfoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffInfoCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $StaffInfoCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
