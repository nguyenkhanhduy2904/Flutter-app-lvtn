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

 OrderPreviewLoadStatus get loadStatus; OrderPreviewRequest? get request; OrderPreviewResponse? get response; String? get error;
/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderPreviewStateCopyWith<OrderPreviewState> get copyWith => _$OrderPreviewStateCopyWithImpl<OrderPreviewState>(this as OrderPreviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderPreviewState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.request, request) || other.request == request)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,request,response,error);

@override
String toString() {
  return 'OrderPreviewState(loadStatus: $loadStatus, request: $request, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $OrderPreviewStateCopyWith<$Res>  {
  factory $OrderPreviewStateCopyWith(OrderPreviewState value, $Res Function(OrderPreviewState) _then) = _$OrderPreviewStateCopyWithImpl;
@useResult
$Res call({
 OrderPreviewLoadStatus loadStatus, OrderPreviewRequest? request, OrderPreviewResponse? response, String? error
});


$OrderPreviewRequestCopyWith<$Res>? get request;$OrderPreviewResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$OrderPreviewStateCopyWithImpl<$Res>
    implements $OrderPreviewStateCopyWith<$Res> {
  _$OrderPreviewStateCopyWithImpl(this._self, this._then);

  final OrderPreviewState _self;
  final $Res Function(OrderPreviewState) _then;

/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? request = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderPreviewLoadStatus,request: freezed == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as OrderPreviewRequest?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as OrderPreviewResponse?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrderPreviewState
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderPreviewLoadStatus loadStatus,  OrderPreviewRequest? request,  OrderPreviewResponse? response,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderPreviewState() when $default != null:
return $default(_that.loadStatus,_that.request,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderPreviewLoadStatus loadStatus,  OrderPreviewRequest? request,  OrderPreviewResponse? response,  String? error)  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewState():
return $default(_that.loadStatus,_that.request,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderPreviewLoadStatus loadStatus,  OrderPreviewRequest? request,  OrderPreviewResponse? response,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _OrderPreviewState() when $default != null:
return $default(_that.loadStatus,_that.request,_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OrderPreviewState implements OrderPreviewState {
  const _OrderPreviewState({this.loadStatus = OrderPreviewLoadStatus.initial, this.request, this.response, this.error});
  

@override@JsonKey() final  OrderPreviewLoadStatus loadStatus;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderPreviewState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.request, request) || other.request == request)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,request,response,error);

@override
String toString() {
  return 'OrderPreviewState(loadStatus: $loadStatus, request: $request, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OrderPreviewStateCopyWith<$Res> implements $OrderPreviewStateCopyWith<$Res> {
  factory _$OrderPreviewStateCopyWith(_OrderPreviewState value, $Res Function(_OrderPreviewState) _then) = __$OrderPreviewStateCopyWithImpl;
@override @useResult
$Res call({
 OrderPreviewLoadStatus loadStatus, OrderPreviewRequest? request, OrderPreviewResponse? response, String? error
});


@override $OrderPreviewRequestCopyWith<$Res>? get request;@override $OrderPreviewResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$OrderPreviewStateCopyWithImpl<$Res>
    implements _$OrderPreviewStateCopyWith<$Res> {
  __$OrderPreviewStateCopyWithImpl(this._self, this._then);

  final _OrderPreviewState _self;
  final $Res Function(_OrderPreviewState) _then;

/// Create a copy of OrderPreviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? request = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_OrderPreviewState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderPreviewLoadStatus,request: freezed == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as OrderPreviewRequest?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as OrderPreviewResponse?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrderPreviewState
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
