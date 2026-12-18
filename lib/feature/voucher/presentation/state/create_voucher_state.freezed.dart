// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_voucher_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateVoucherState {

 CreateVoucherStatus get createStatus; String? get errorMessage; CreateVoucherResponse? get response; List<BranchInfoResponse> get branches; BranchListLoadStatus get branchesStatus;
/// Create a copy of CreateVoucherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateVoucherStateCopyWith<CreateVoucherState> get copyWith => _$CreateVoucherStateCopyWithImpl<CreateVoucherState>(this as CreateVoucherState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateVoucherState&&(identical(other.createStatus, createStatus) || other.createStatus == createStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other.branches, branches)&&(identical(other.branchesStatus, branchesStatus) || other.branchesStatus == branchesStatus));
}


@override
int get hashCode => Object.hash(runtimeType,createStatus,errorMessage,response,const DeepCollectionEquality().hash(branches),branchesStatus);

@override
String toString() {
  return 'CreateVoucherState(createStatus: $createStatus, errorMessage: $errorMessage, response: $response, branches: $branches, branchesStatus: $branchesStatus)';
}


}

/// @nodoc
abstract mixin class $CreateVoucherStateCopyWith<$Res>  {
  factory $CreateVoucherStateCopyWith(CreateVoucherState value, $Res Function(CreateVoucherState) _then) = _$CreateVoucherStateCopyWithImpl;
@useResult
$Res call({
 CreateVoucherStatus createStatus, String? errorMessage, CreateVoucherResponse? response, List<BranchInfoResponse> branches, BranchListLoadStatus branchesStatus
});


$CreateVoucherResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$CreateVoucherStateCopyWithImpl<$Res>
    implements $CreateVoucherStateCopyWith<$Res> {
  _$CreateVoucherStateCopyWithImpl(this._self, this._then);

  final CreateVoucherState _self;
  final $Res Function(CreateVoucherState) _then;

/// Create a copy of CreateVoucherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createStatus = null,Object? errorMessage = freezed,Object? response = freezed,Object? branches = null,Object? branchesStatus = null,}) {
  return _then(_self.copyWith(
createStatus: null == createStatus ? _self.createStatus : createStatus // ignore: cast_nullable_to_non_nullable
as CreateVoucherStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateVoucherResponse?,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,branchesStatus: null == branchesStatus ? _self.branchesStatus : branchesStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,
  ));
}
/// Create a copy of CreateVoucherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateVoucherResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $CreateVoucherResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateVoucherState].
extension CreateVoucherStatePatterns on CreateVoucherState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateVoucherState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateVoucherState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateVoucherState value)  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateVoucherState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CreateVoucherStatus createStatus,  String? errorMessage,  CreateVoucherResponse? response,  List<BranchInfoResponse> branches,  BranchListLoadStatus branchesStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateVoucherState() when $default != null:
return $default(_that.createStatus,_that.errorMessage,_that.response,_that.branches,_that.branchesStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CreateVoucherStatus createStatus,  String? errorMessage,  CreateVoucherResponse? response,  List<BranchInfoResponse> branches,  BranchListLoadStatus branchesStatus)  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherState():
return $default(_that.createStatus,_that.errorMessage,_that.response,_that.branches,_that.branchesStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CreateVoucherStatus createStatus,  String? errorMessage,  CreateVoucherResponse? response,  List<BranchInfoResponse> branches,  BranchListLoadStatus branchesStatus)?  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherState() when $default != null:
return $default(_that.createStatus,_that.errorMessage,_that.response,_that.branches,_that.branchesStatus);case _:
  return null;

}
}

}

/// @nodoc


class _CreateVoucherState implements CreateVoucherState {
  const _CreateVoucherState({this.createStatus = CreateVoucherStatus.idle, this.errorMessage, this.response, final  List<BranchInfoResponse> branches = const [], this.branchesStatus = BranchListLoadStatus.initial}): _branches = branches;
  

@override@JsonKey() final  CreateVoucherStatus createStatus;
@override final  String? errorMessage;
@override final  CreateVoucherResponse? response;
 final  List<BranchInfoResponse> _branches;
@override@JsonKey() List<BranchInfoResponse> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}

@override@JsonKey() final  BranchListLoadStatus branchesStatus;

/// Create a copy of CreateVoucherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateVoucherStateCopyWith<_CreateVoucherState> get copyWith => __$CreateVoucherStateCopyWithImpl<_CreateVoucherState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateVoucherState&&(identical(other.createStatus, createStatus) || other.createStatus == createStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other._branches, _branches)&&(identical(other.branchesStatus, branchesStatus) || other.branchesStatus == branchesStatus));
}


@override
int get hashCode => Object.hash(runtimeType,createStatus,errorMessage,response,const DeepCollectionEquality().hash(_branches),branchesStatus);

@override
String toString() {
  return 'CreateVoucherState(createStatus: $createStatus, errorMessage: $errorMessage, response: $response, branches: $branches, branchesStatus: $branchesStatus)';
}


}

/// @nodoc
abstract mixin class _$CreateVoucherStateCopyWith<$Res> implements $CreateVoucherStateCopyWith<$Res> {
  factory _$CreateVoucherStateCopyWith(_CreateVoucherState value, $Res Function(_CreateVoucherState) _then) = __$CreateVoucherStateCopyWithImpl;
@override @useResult
$Res call({
 CreateVoucherStatus createStatus, String? errorMessage, CreateVoucherResponse? response, List<BranchInfoResponse> branches, BranchListLoadStatus branchesStatus
});


@override $CreateVoucherResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$CreateVoucherStateCopyWithImpl<$Res>
    implements _$CreateVoucherStateCopyWith<$Res> {
  __$CreateVoucherStateCopyWithImpl(this._self, this._then);

  final _CreateVoucherState _self;
  final $Res Function(_CreateVoucherState) _then;

/// Create a copy of CreateVoucherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createStatus = null,Object? errorMessage = freezed,Object? response = freezed,Object? branches = null,Object? branchesStatus = null,}) {
  return _then(_CreateVoucherState(
createStatus: null == createStatus ? _self.createStatus : createStatus // ignore: cast_nullable_to_non_nullable
as CreateVoucherStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateVoucherResponse?,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,branchesStatus: null == branchesStatus ? _self.branchesStatus : branchesStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,
  ));
}

/// Create a copy of CreateVoucherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateVoucherResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $CreateVoucherResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
