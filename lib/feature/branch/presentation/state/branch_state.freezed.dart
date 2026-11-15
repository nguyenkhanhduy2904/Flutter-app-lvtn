// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BranchState {

 BranchSubmitStatus get status; BranchLoadDataStatus get loadStatus; String? get errorMessage; BranchInfoResponse? get response; List<ProductSummaryResponse> get products;
/// Create a copy of BranchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchStateCopyWith<BranchState> get copyWith => _$BranchStateCopyWithImpl<BranchState>(this as BranchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchState&&(identical(other.status, status) || other.status == status)&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other.products, products));
}


@override
int get hashCode => Object.hash(runtimeType,status,loadStatus,errorMessage,response,const DeepCollectionEquality().hash(products));

@override
String toString() {
  return 'BranchState(status: $status, loadStatus: $loadStatus, errorMessage: $errorMessage, response: $response, products: $products)';
}


}

/// @nodoc
abstract mixin class $BranchStateCopyWith<$Res>  {
  factory $BranchStateCopyWith(BranchState value, $Res Function(BranchState) _then) = _$BranchStateCopyWithImpl;
@useResult
$Res call({
 BranchSubmitStatus status, BranchLoadDataStatus loadStatus, String? errorMessage, BranchInfoResponse? response, List<ProductSummaryResponse> products
});


$BranchInfoResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$BranchStateCopyWithImpl<$Res>
    implements $BranchStateCopyWith<$Res> {
  _$BranchStateCopyWithImpl(this._self, this._then);

  final BranchState _self;
  final $Res Function(BranchState) _then;

/// Create a copy of BranchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? loadStatus = null,Object? errorMessage = freezed,Object? response = freezed,Object? products = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchSubmitStatus,loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as BranchLoadDataStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse?,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,
  ));
}
/// Create a copy of BranchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $BranchInfoResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [BranchState].
extension BranchStatePatterns on BranchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchState value)  $default,){
final _that = this;
switch (_that) {
case _BranchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchState value)?  $default,){
final _that = this;
switch (_that) {
case _BranchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchSubmitStatus status,  BranchLoadDataStatus loadStatus,  String? errorMessage,  BranchInfoResponse? response,  List<ProductSummaryResponse> products)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchState() when $default != null:
return $default(_that.status,_that.loadStatus,_that.errorMessage,_that.response,_that.products);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchSubmitStatus status,  BranchLoadDataStatus loadStatus,  String? errorMessage,  BranchInfoResponse? response,  List<ProductSummaryResponse> products)  $default,) {final _that = this;
switch (_that) {
case _BranchState():
return $default(_that.status,_that.loadStatus,_that.errorMessage,_that.response,_that.products);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchSubmitStatus status,  BranchLoadDataStatus loadStatus,  String? errorMessage,  BranchInfoResponse? response,  List<ProductSummaryResponse> products)?  $default,) {final _that = this;
switch (_that) {
case _BranchState() when $default != null:
return $default(_that.status,_that.loadStatus,_that.errorMessage,_that.response,_that.products);case _:
  return null;

}
}

}

/// @nodoc


class _BranchState implements BranchState {
  const _BranchState({this.status = BranchSubmitStatus.idle, this.loadStatus = BranchLoadDataStatus.initial, this.errorMessage, this.response, final  List<ProductSummaryResponse> products = const []}): _products = products;
  

@override@JsonKey() final  BranchSubmitStatus status;
@override@JsonKey() final  BranchLoadDataStatus loadStatus;
@override final  String? errorMessage;
@override final  BranchInfoResponse? response;
 final  List<ProductSummaryResponse> _products;
@override@JsonKey() List<ProductSummaryResponse> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of BranchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchStateCopyWith<_BranchState> get copyWith => __$BranchStateCopyWithImpl<_BranchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchState&&(identical(other.status, status) || other.status == status)&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other._products, _products));
}


@override
int get hashCode => Object.hash(runtimeType,status,loadStatus,errorMessage,response,const DeepCollectionEquality().hash(_products));

@override
String toString() {
  return 'BranchState(status: $status, loadStatus: $loadStatus, errorMessage: $errorMessage, response: $response, products: $products)';
}


}

/// @nodoc
abstract mixin class _$BranchStateCopyWith<$Res> implements $BranchStateCopyWith<$Res> {
  factory _$BranchStateCopyWith(_BranchState value, $Res Function(_BranchState) _then) = __$BranchStateCopyWithImpl;
@override @useResult
$Res call({
 BranchSubmitStatus status, BranchLoadDataStatus loadStatus, String? errorMessage, BranchInfoResponse? response, List<ProductSummaryResponse> products
});


@override $BranchInfoResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$BranchStateCopyWithImpl<$Res>
    implements _$BranchStateCopyWith<$Res> {
  __$BranchStateCopyWithImpl(this._self, this._then);

  final _BranchState _self;
  final $Res Function(_BranchState) _then;

/// Create a copy of BranchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? loadStatus = null,Object? errorMessage = freezed,Object? response = freezed,Object? products = null,}) {
  return _then(_BranchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchSubmitStatus,loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as BranchLoadDataStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse?,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,
  ));
}

/// Create a copy of BranchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $BranchInfoResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
