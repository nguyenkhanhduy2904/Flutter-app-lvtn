// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderHistoryState {

 OrderHistoryInitialLoadStatus get loadStatus; OrderStatus? get orderStatus; String? get error; List<OrderSummaryResponse> get orderResponses; int get currentPage; int get totalPage; OrderHistoryInfLoadStatus get infLoadStatus; String? get infError;
/// Create a copy of OrderHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderHistoryStateCopyWith<OrderHistoryState> get copyWith => _$OrderHistoryStateCopyWithImpl<OrderHistoryState>(this as OrderHistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderHistoryState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.orderResponses, orderResponses)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.infLoadStatus, infLoadStatus) || other.infLoadStatus == infLoadStatus)&&(identical(other.infError, infError) || other.infError == infError));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,orderStatus,error,const DeepCollectionEquality().hash(orderResponses),currentPage,totalPage,infLoadStatus,infError);

@override
String toString() {
  return 'OrderHistoryState(loadStatus: $loadStatus, orderStatus: $orderStatus, error: $error, orderResponses: $orderResponses, currentPage: $currentPage, totalPage: $totalPage, infLoadStatus: $infLoadStatus, infError: $infError)';
}


}

/// @nodoc
abstract mixin class $OrderHistoryStateCopyWith<$Res>  {
  factory $OrderHistoryStateCopyWith(OrderHistoryState value, $Res Function(OrderHistoryState) _then) = _$OrderHistoryStateCopyWithImpl;
@useResult
$Res call({
 OrderHistoryInitialLoadStatus loadStatus, OrderStatus? orderStatus, String? error, List<OrderSummaryResponse> orderResponses, int currentPage, int totalPage, OrderHistoryInfLoadStatus infLoadStatus, String? infError
});




}
/// @nodoc
class _$OrderHistoryStateCopyWithImpl<$Res>
    implements $OrderHistoryStateCopyWith<$Res> {
  _$OrderHistoryStateCopyWithImpl(this._self, this._then);

  final OrderHistoryState _self;
  final $Res Function(OrderHistoryState) _then;

/// Create a copy of OrderHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loadStatus = null,Object? orderStatus = freezed,Object? error = freezed,Object? orderResponses = null,Object? currentPage = null,Object? totalPage = null,Object? infLoadStatus = null,Object? infError = freezed,}) {
  return _then(_self.copyWith(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderHistoryInitialLoadStatus,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,orderResponses: null == orderResponses ? _self.orderResponses : orderResponses // ignore: cast_nullable_to_non_nullable
as List<OrderSummaryResponse>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,infLoadStatus: null == infLoadStatus ? _self.infLoadStatus : infLoadStatus // ignore: cast_nullable_to_non_nullable
as OrderHistoryInfLoadStatus,infError: freezed == infError ? _self.infError : infError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderHistoryState].
extension OrderHistoryStatePatterns on OrderHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderHistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderHistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderHistoryState value)  $default,){
final _that = this;
switch (_that) {
case _OrderHistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderHistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderHistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderHistoryInitialLoadStatus loadStatus,  OrderStatus? orderStatus,  String? error,  List<OrderSummaryResponse> orderResponses,  int currentPage,  int totalPage,  OrderHistoryInfLoadStatus infLoadStatus,  String? infError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderHistoryState() when $default != null:
return $default(_that.loadStatus,_that.orderStatus,_that.error,_that.orderResponses,_that.currentPage,_that.totalPage,_that.infLoadStatus,_that.infError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderHistoryInitialLoadStatus loadStatus,  OrderStatus? orderStatus,  String? error,  List<OrderSummaryResponse> orderResponses,  int currentPage,  int totalPage,  OrderHistoryInfLoadStatus infLoadStatus,  String? infError)  $default,) {final _that = this;
switch (_that) {
case _OrderHistoryState():
return $default(_that.loadStatus,_that.orderStatus,_that.error,_that.orderResponses,_that.currentPage,_that.totalPage,_that.infLoadStatus,_that.infError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderHistoryInitialLoadStatus loadStatus,  OrderStatus? orderStatus,  String? error,  List<OrderSummaryResponse> orderResponses,  int currentPage,  int totalPage,  OrderHistoryInfLoadStatus infLoadStatus,  String? infError)?  $default,) {final _that = this;
switch (_that) {
case _OrderHistoryState() when $default != null:
return $default(_that.loadStatus,_that.orderStatus,_that.error,_that.orderResponses,_that.currentPage,_that.totalPage,_that.infLoadStatus,_that.infError);case _:
  return null;

}
}

}

/// @nodoc


class _OrderHistoryState implements OrderHistoryState {
  const _OrderHistoryState({this.loadStatus = OrderHistoryInitialLoadStatus.initial, this.orderStatus, this.error, final  List<OrderSummaryResponse> orderResponses = const [], this.currentPage = 0, this.totalPage = 1, this.infLoadStatus = OrderHistoryInfLoadStatus.initial, this.infError}): _orderResponses = orderResponses;
  

@override@JsonKey() final  OrderHistoryInitialLoadStatus loadStatus;
@override final  OrderStatus? orderStatus;
@override final  String? error;
 final  List<OrderSummaryResponse> _orderResponses;
@override@JsonKey() List<OrderSummaryResponse> get orderResponses {
  if (_orderResponses is EqualUnmodifiableListView) return _orderResponses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderResponses);
}

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPage;
@override@JsonKey() final  OrderHistoryInfLoadStatus infLoadStatus;
@override final  String? infError;

/// Create a copy of OrderHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderHistoryStateCopyWith<_OrderHistoryState> get copyWith => __$OrderHistoryStateCopyWithImpl<_OrderHistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderHistoryState&&(identical(other.loadStatus, loadStatus) || other.loadStatus == loadStatus)&&(identical(other.orderStatus, orderStatus) || other.orderStatus == orderStatus)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._orderResponses, _orderResponses)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.infLoadStatus, infLoadStatus) || other.infLoadStatus == infLoadStatus)&&(identical(other.infError, infError) || other.infError == infError));
}


@override
int get hashCode => Object.hash(runtimeType,loadStatus,orderStatus,error,const DeepCollectionEquality().hash(_orderResponses),currentPage,totalPage,infLoadStatus,infError);

@override
String toString() {
  return 'OrderHistoryState(loadStatus: $loadStatus, orderStatus: $orderStatus, error: $error, orderResponses: $orderResponses, currentPage: $currentPage, totalPage: $totalPage, infLoadStatus: $infLoadStatus, infError: $infError)';
}


}

/// @nodoc
abstract mixin class _$OrderHistoryStateCopyWith<$Res> implements $OrderHistoryStateCopyWith<$Res> {
  factory _$OrderHistoryStateCopyWith(_OrderHistoryState value, $Res Function(_OrderHistoryState) _then) = __$OrderHistoryStateCopyWithImpl;
@override @useResult
$Res call({
 OrderHistoryInitialLoadStatus loadStatus, OrderStatus? orderStatus, String? error, List<OrderSummaryResponse> orderResponses, int currentPage, int totalPage, OrderHistoryInfLoadStatus infLoadStatus, String? infError
});




}
/// @nodoc
class __$OrderHistoryStateCopyWithImpl<$Res>
    implements _$OrderHistoryStateCopyWith<$Res> {
  __$OrderHistoryStateCopyWithImpl(this._self, this._then);

  final _OrderHistoryState _self;
  final $Res Function(_OrderHistoryState) _then;

/// Create a copy of OrderHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loadStatus = null,Object? orderStatus = freezed,Object? error = freezed,Object? orderResponses = null,Object? currentPage = null,Object? totalPage = null,Object? infLoadStatus = null,Object? infError = freezed,}) {
  return _then(_OrderHistoryState(
loadStatus: null == loadStatus ? _self.loadStatus : loadStatus // ignore: cast_nullable_to_non_nullable
as OrderHistoryInitialLoadStatus,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as OrderStatus?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,orderResponses: null == orderResponses ? _self._orderResponses : orderResponses // ignore: cast_nullable_to_non_nullable
as List<OrderSummaryResponse>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,infLoadStatus: null == infLoadStatus ? _self.infLoadStatus : infLoadStatus // ignore: cast_nullable_to_non_nullable
as OrderHistoryInfLoadStatus,infError: freezed == infError ? _self.infError : infError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
