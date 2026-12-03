// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_preview_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderPreviewState {

 OrderPreviewLoadStatus get loadStatus; OrderSubmitStatus get submitStatus; String? get submitError; OrderCreateResponse? get submitResponse; List<BranchInfoResponse> get branchInfos; dynamic get branchListStatus; OrderPreviewRequest? get request; OrderPreviewResponse? get response; String? get error;
/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderPreviewStateCopyWith<OrderPreviewState> get copyWith => _$OrderPreviewStateCopyWithImpl<OrderPreviewState>(this as OrderPreviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderPreviewState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.submitError, submitError) || other.submitError == submitError)&&(identical(other.submitResponse, submitResponse) || other.submitResponse == submitResponse)&&const DeepCollectionEquality().equals(other.branchInfos, branchInfos)&&const DeepCollectionEquality().equals(other.branchListStatus, branchListStatus)&&(identical(other.request, request) || other.request == request)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,submitStatus,submitError,submitResponse,const DeepCollectionEquality().hash(branchInfos),const DeepCollectionEquality().hash(branchListStatus),request,response,error);

@override
String toString() {
  return 'OrderPreviewState(loadStatus: $loadStatus, submitStatus: $submitStatus, submitError: $submitError, submitResponse: $submitResponse, branchInfos: $branchInfos, branchListStatus: $branchListStatus, request: $request, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $OrderPreviewStateCopyWith<$Res>  {
  factory $OrderPreviewStateCopyWith(OrderPreviewState value, $Res Function(OrderPreviewState) _then) = _$OrderPreviewStateCopyWithImpl;
@useResult
$Res call({
 OrderPreviewLoadStatus loadStatus, OrderSubmitStatus submitStatus, String? submitError, OrderCreateResponse? submitResponse, List<BranchInfoResponse> branchInfos, dynamic branchListStatus, OrderPreviewRequest? request, OrderPreviewResponse? response, String? error
});


$OrderCreateResponseCopyWith<$Res>? get submitResponse;$OrderPreviewRequestCopyWith<$Res>? get request;$OrderPreviewResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$OrderPreviewStateCopyWithImpl<$Res>
    implements $OrderPreviewStateCopyWith<$Res> {
  _$OrderPreviewStateCopyWithImpl(this._self, this._then);

  final OrderPreviewState _self;
  final $Res Function(OrderPreviewState) _then;

/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? submitStatus = null,Object? submitError = freezed,Object? submitResponse = freezed,Object? branchInfos = null,Object? branchListStatus = freezed,Object? request = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderPreviewLoadStatus,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as OrderSubmitStatus,submitError: freezed == submitError ? _self.submitError : submitError // ignore: cast_nullable_to_non_nullable
as String?,submitResponse: freezed == submitResponse ? _self.submitResponse : submitResponse // ignore: cast_nullable_to_non_nullable
as OrderCreateResponse?,branchInfos: null == branchInfos ? _self.branchInfos : branchInfos // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,branchListStatus: freezed == branchListStatus ? _self.branchListStatus : branchListStatus // ignore: cast_nullable_to_non_nullable
as dynamic,request: freezed == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as OrderPreviewRequest?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as OrderPreviewResponse?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCreateResponseCopyWith<$Res>? get submitResponse {
    if (_self.submitResponse == null) {
    return null;
  }

  return $OrderCreateResponseCopyWith<$Res>(_self.submitResponse!, (value) {
    return _then(_self.copyWith(submitResponse: value));
  });
}/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderPreviewRequestCopyWith<$Res>? get request {
    if (_self.request == null) {
    return null;
  }

  return $OrderPreviewRequestCopyWith<$Res>(_self.request!, (value) {
    return _then(_self.copyWith(request: value));
  });
}/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderPreviewResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $OrderPreviewResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderPreviewState].
extension OrderPreviewStatePatterns on OrderPreviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderPreviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderPreviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderPreviewState value)  $default,){
final _that = this;
switch (_that) {
case _OrderPreviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderPreviewState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderPreviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderPreviewLoadStatus loadStatus,  OrderSubmitStatus submitStatus,  String? submitError,  OrderCreateResponse? submitResponse,  List<BranchInfoResponse> branchInfos,  dynamic branchListStatus,  OrderPreviewRequest? request,  OrderPreviewResponse? response,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderPreviewState() when $default != null:
return $default(_that.loadStatus,_that.submitStatus,_that.submitError,_that.submitResponse,_that.branchInfos,_that.branchListStatus,_that.request,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderPreviewLoadStatus loadStatus,  OrderSubmitStatus submitStatus,  String? submitError,  OrderCreateResponse? submitResponse,  List<BranchInfoResponse> branchInfos,  dynamic branchListStatus,  OrderPreviewRequest? request,  OrderPreviewResponse? response,  String? error)  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewState():
return $default(_that.loadStatus,_that.submitStatus,_that.submitError,_that.submitResponse,_that.branchInfos,_that.branchListStatus,_that.request,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderPreviewLoadStatus loadStatus,  OrderSubmitStatus submitStatus,  String? submitError,  OrderCreateResponse? submitResponse,  List<BranchInfoResponse> branchInfos,  dynamic branchListStatus,  OrderPreviewRequest? request,  OrderPreviewResponse? response,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewState() when $default != null:
return $default(_that.loadStatus,_that.submitStatus,_that.submitError,_that.submitResponse,_that.branchInfos,_that.branchListStatus,_that.request,_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OrderPreviewState implements OrderPreviewState {
  const _OrderPreviewState({this.loadStatus = OrderPreviewLoadStatus.initial, this.submitStatus = OrderSubmitStatus.idle, this.submitError, this.submitResponse, final  List<BranchInfoResponse> branchInfos = const [], this.branchListStatus = BranchListLoadStatus.initial, this.request, this.response, this.error}): _branchInfos = branchInfos;
  

@override@JsonKey() final  OrderPreviewLoadStatus loadStatus;
@override@JsonKey() final  OrderSubmitStatus submitStatus;
@override final  String? submitError;
@override final  OrderCreateResponse? submitResponse;
 final  List<BranchInfoResponse> _branchInfos;
@override@JsonKey() List<BranchInfoResponse> get branchInfos {
  if (_branchInfos is EqualUnmodifiableListView) return _branchInfos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branchInfos);
}

@override@JsonKey() final  dynamic branchListStatus;
@override final  OrderPreviewRequest? request;
@override final  OrderPreviewResponse? response;
@override final  String? error;

/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderPreviewStateCopyWith<_OrderPreviewState> get copyWith => __$OrderPreviewStateCopyWithImpl<_OrderPreviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderPreviewState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.submitError, submitError) || other.submitError == submitError)&&(identical(other.submitResponse, submitResponse) || other.submitResponse == submitResponse)&&const DeepCollectionEquality().equals(other._branchInfos, _branchInfos)&&const DeepCollectionEquality().equals(other.branchListStatus, branchListStatus)&&(identical(other.request, request) || other.request == request)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,submitStatus,submitError,submitResponse,const DeepCollectionEquality().hash(_branchInfos),const DeepCollectionEquality().hash(branchListStatus),request,response,error);

@override
String toString() {
  return 'OrderPreviewState(loadStatus: $loadStatus, submitStatus: $submitStatus, submitError: $submitError, submitResponse: $submitResponse, branchInfos: $branchInfos, branchListStatus: $branchListStatus, request: $request, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OrderPreviewStateCopyWith<$Res> implements $OrderPreviewStateCopyWith<$Res> {
  factory _$OrderPreviewStateCopyWith(_OrderPreviewState value, $Res Function(_OrderPreviewState) _then) = __$OrderPreviewStateCopyWithImpl;
@override @useResult
$Res call({
 OrderPreviewLoadStatus loadStatus, OrderSubmitStatus submitStatus, String? submitError, OrderCreateResponse? submitResponse, List<BranchInfoResponse> branchInfos, dynamic branchListStatus, OrderPreviewRequest? request, OrderPreviewResponse? response, String? error
});


@override $OrderCreateResponseCopyWith<$Res>? get submitResponse;@override $OrderPreviewRequestCopyWith<$Res>? get request;@override $OrderPreviewResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$OrderPreviewStateCopyWithImpl<$Res>
    implements _$OrderPreviewStateCopyWith<$Res> {
  __$OrderPreviewStateCopyWithImpl(this._self, this._then);

  final _OrderPreviewState _self;
  final $Res Function(_OrderPreviewState) _then;

/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? submitStatus = null,Object? submitError = freezed,Object? submitResponse = freezed,Object? branchInfos = null,Object? branchListStatus = freezed,Object? request = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_OrderPreviewState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderPreviewLoadStatus,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as OrderSubmitStatus,submitError: freezed == submitError ? _self.submitError : submitError // ignore: cast_nullable_to_non_nullable
as String?,submitResponse: freezed == submitResponse ? _self.submitResponse : submitResponse // ignore: cast_nullable_to_non_nullable
as OrderCreateResponse?,branchInfos: null == branchInfos ? _self._branchInfos : branchInfos // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,branchListStatus: freezed == branchListStatus ? _self.branchListStatus : branchListStatus // ignore: cast_nullable_to_non_nullable
as dynamic,request: freezed == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as OrderPreviewRequest?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as OrderPreviewResponse?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCreateResponseCopyWith<$Res>? get submitResponse {
    if (_self.submitResponse == null) {
    return null;
  }

  return $OrderCreateResponseCopyWith<$Res>(_self.submitResponse!, (value) {
    return _then(_self.copyWith(submitResponse: value));
  });
}/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderPreviewRequestCopyWith<$Res>? get request {
    if (_self.request == null) {
    return null;
  }

  return $OrderPreviewRequestCopyWith<$Res>(_self.request!, (value) {
    return _then(_self.copyWith(request: value));
  });
}/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderPreviewResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $OrderPreviewResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
