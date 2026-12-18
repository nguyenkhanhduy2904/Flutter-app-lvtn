// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BranchOrderState {

 BranchOrderListStatus get listStatus; List<OrderStatus>? get orderStatus; String? get error; List<OrderSummaryResponse> get orderResponses; int get currentPage; int get totalPage;
/// Create a copy of BranchOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchOrderStateCopyWith<BranchOrderState> get copyWith => _$BranchOrderStateCopyWithImpl<BranchOrderState>(this as BranchOrderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchOrderState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&const DeepCollectionEquality().equals(other.orderStatus, orderStatus)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.orderResponses, orderResponses)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,const DeepCollectionEquality().hash(orderStatus),error,const DeepCollectionEquality().hash(orderResponses),currentPage,totalPage);

@override
String toString() {
  return 'BranchOrderState(listStatus: $listStatus, orderStatus: $orderStatus, error: $error, orderResponses: $orderResponses, currentPage: $currentPage, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class $BranchOrderStateCopyWith<$Res>  {
  factory $BranchOrderStateCopyWith(BranchOrderState value, $Res Function(BranchOrderState) _then) = _$BranchOrderStateCopyWithImpl;
@useResult
$Res call({
 BranchOrderListStatus listStatus, List<OrderStatus>? orderStatus, String? error, List<OrderSummaryResponse> orderResponses, int currentPage, int totalPage
});




}
/// @nodoc
class _$BranchOrderStateCopyWithImpl<$Res>
    implements $BranchOrderStateCopyWith<$Res> {
  _$BranchOrderStateCopyWithImpl(this._self, this._then);

  final BranchOrderState _self;
  final $Res Function(BranchOrderState) _then;

/// Create a copy of BranchOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listStatus = null,Object? orderStatus = freezed,Object? error = freezed,Object? orderResponses = null,Object? currentPage = null,Object? totalPage = null,}) {
  return _then(_self.copyWith(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as BranchOrderListStatus,orderStatus: freezed == orderStatus ? _self.orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,orderResponses: null == orderResponses ? _self.orderResponses : orderResponses // ignore: cast_nullable_to_non_nullable
as List<OrderSummaryResponse>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BranchOrderState].
extension BranchOrderStatePatterns on BranchOrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchOrderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchOrderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchOrderState value)  $default,){
final _that = this;
switch (_that) {
case _BranchOrderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchOrderState value)?  $default,){
final _that = this;
switch (_that) {
case _BranchOrderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchOrderListStatus listStatus,  List<OrderStatus>? orderStatus,  String? error,  List<OrderSummaryResponse> orderResponses,  int currentPage,  int totalPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchOrderState() when $default != null:
return $default(_that.listStatus,_that.orderStatus,_that.error,_that.orderResponses,_that.currentPage,_that.totalPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchOrderListStatus listStatus,  List<OrderStatus>? orderStatus,  String? error,  List<OrderSummaryResponse> orderResponses,  int currentPage,  int totalPage)  $default,) {final _that = this;
switch (_that) {
case _BranchOrderState():
return $default(_that.listStatus,_that.orderStatus,_that.error,_that.orderResponses,_that.currentPage,_that.totalPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchOrderListStatus listStatus,  List<OrderStatus>? orderStatus,  String? error,  List<OrderSummaryResponse> orderResponses,  int currentPage,  int totalPage)?  $default,) {final _that = this;
switch (_that) {
case _BranchOrderState() when $default != null:
return $default(_that.listStatus,_that.orderStatus,_that.error,_that.orderResponses,_that.currentPage,_that.totalPage);case _:
  return null;

}
}

}

/// @nodoc


class _BranchOrderState implements BranchOrderState {
  const _BranchOrderState({this.listStatus = BranchOrderListStatus.initial, final  List<OrderStatus>? orderStatus, this.error, final  List<OrderSummaryResponse> orderResponses = const [], this.currentPage = 0, this.totalPage = 1}): _orderStatus = orderStatus,_orderResponses = orderResponses;
  

@override@JsonKey() final  BranchOrderListStatus listStatus;
 final  List<OrderStatus>? _orderStatus;
@override List<OrderStatus>? get orderStatus {
  final value = _orderStatus;
  if (value == null) return null;
  if (_orderStatus is EqualUnmodifiableListView) return _orderStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? error;
 final  List<OrderSummaryResponse> _orderResponses;
@override@JsonKey() List<OrderSummaryResponse> get orderResponses {
  if (_orderResponses is EqualUnmodifiableListView) return _orderResponses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderResponses);
}

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPage;

/// Create a copy of BranchOrderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchOrderStateCopyWith<_BranchOrderState> get copyWith => __$BranchOrderStateCopyWithImpl<_BranchOrderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchOrderState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&const DeepCollectionEquality().equals(other._orderStatus, _orderStatus)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._orderResponses, _orderResponses)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,const DeepCollectionEquality().hash(_orderStatus),error,const DeepCollectionEquality().hash(_orderResponses),currentPage,totalPage);

@override
String toString() {
  return 'BranchOrderState(listStatus: $listStatus, orderStatus: $orderStatus, error: $error, orderResponses: $orderResponses, currentPage: $currentPage, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class _$BranchOrderStateCopyWith<$Res> implements $BranchOrderStateCopyWith<$Res> {
  factory _$BranchOrderStateCopyWith(_BranchOrderState value, $Res Function(_BranchOrderState) _then) = __$BranchOrderStateCopyWithImpl;
@override @useResult
$Res call({
 BranchOrderListStatus listStatus, List<OrderStatus>? orderStatus, String? error, List<OrderSummaryResponse> orderResponses, int currentPage, int totalPage
});




}
/// @nodoc
class __$BranchOrderStateCopyWithImpl<$Res>
    implements _$BranchOrderStateCopyWith<$Res> {
  __$BranchOrderStateCopyWithImpl(this._self, this._then);

  final _BranchOrderState _self;
  final $Res Function(_BranchOrderState) _then;

/// Create a copy of BranchOrderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listStatus = null,Object? orderStatus = freezed,Object? error = freezed,Object? orderResponses = null,Object? currentPage = null,Object? totalPage = null,}) {
  return _then(_BranchOrderState(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as BranchOrderListStatus,orderStatus: freezed == orderStatus ? _self._orderStatus : orderStatus // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,orderResponses: null == orderResponses ? _self._orderResponses : orderResponses // ignore: cast_nullable_to_non_nullable
as List<OrderSummaryResponse>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
