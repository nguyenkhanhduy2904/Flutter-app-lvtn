// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VoucherListState {

 VoucherListLoadStatus get listStatus; String? get errorMessage; List<VoucherResponse> get vouchers; int get pageSize; int get currentPage; int get totalPage; String? get status;
/// Create a copy of VoucherListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoucherListStateCopyWith<VoucherListState> get copyWith => _$VoucherListStateCopyWithImpl<VoucherListState>(this as VoucherListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoucherListState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.vouchers, vouchers)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,errorMessage,const DeepCollectionEquality().hash(vouchers),pageSize,currentPage,totalPage,status);

@override
String toString() {
  return 'VoucherListState(listStatus: $listStatus, errorMessage: $errorMessage, vouchers: $vouchers, pageSize: $pageSize, currentPage: $currentPage, totalPage: $totalPage, status: $status)';
}


}

/// @nodoc
abstract mixin class $VoucherListStateCopyWith<$Res>  {
  factory $VoucherListStateCopyWith(VoucherListState value, $Res Function(VoucherListState) _then) = _$VoucherListStateCopyWithImpl;
@useResult
$Res call({
 VoucherListLoadStatus listStatus, String? errorMessage, List<VoucherResponse> vouchers, int pageSize, int currentPage, int totalPage, String? status
});




}
/// @nodoc
class _$VoucherListStateCopyWithImpl<$Res>
    implements $VoucherListStateCopyWith<$Res> {
  _$VoucherListStateCopyWithImpl(this._self, this._then);

  final VoucherListState _self;
  final $Res Function(VoucherListState) _then;

/// Create a copy of VoucherListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listStatus = null,Object? errorMessage = freezed,Object? vouchers = null,Object? pageSize = null,Object? currentPage = null,Object? totalPage = null,Object? status = freezed,}) {
  return _then(_self.copyWith(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as VoucherListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,vouchers: null == vouchers ? _self.vouchers : vouchers // ignore: cast_nullable_to_non_nullable
as List<VoucherResponse>,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VoucherListState].
extension VoucherListStatePatterns on VoucherListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoucherListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoucherListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoucherListState value)  $default,){
final _that = this;
switch (_that) {
case _VoucherListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoucherListState value)?  $default,){
final _that = this;
switch (_that) {
case _VoucherListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VoucherListLoadStatus listStatus,  String? errorMessage,  List<VoucherResponse> vouchers,  int pageSize,  int currentPage,  int totalPage,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoucherListState() when $default != null:
return $default(_that.listStatus,_that.errorMessage,_that.vouchers,_that.pageSize,_that.currentPage,_that.totalPage,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VoucherListLoadStatus listStatus,  String? errorMessage,  List<VoucherResponse> vouchers,  int pageSize,  int currentPage,  int totalPage,  String? status)  $default,) {final _that = this;
switch (_that) {
case _VoucherListState():
return $default(_that.listStatus,_that.errorMessage,_that.vouchers,_that.pageSize,_that.currentPage,_that.totalPage,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VoucherListLoadStatus listStatus,  String? errorMessage,  List<VoucherResponse> vouchers,  int pageSize,  int currentPage,  int totalPage,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _VoucherListState() when $default != null:
return $default(_that.listStatus,_that.errorMessage,_that.vouchers,_that.pageSize,_that.currentPage,_that.totalPage,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _VoucherListState implements VoucherListState {
  const _VoucherListState({this.listStatus = VoucherListLoadStatus.initial, this.errorMessage, final  List<VoucherResponse> vouchers = const [], this.pageSize = 20, this.currentPage = 0, this.totalPage = 0, this.status}): _vouchers = vouchers;
  

@override@JsonKey() final  VoucherListLoadStatus listStatus;
@override final  String? errorMessage;
 final  List<VoucherResponse> _vouchers;
@override@JsonKey() List<VoucherResponse> get vouchers {
  if (_vouchers is EqualUnmodifiableListView) return _vouchers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vouchers);
}

@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPage;
@override final  String? status;

/// Create a copy of VoucherListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoucherListStateCopyWith<_VoucherListState> get copyWith => __$VoucherListStateCopyWithImpl<_VoucherListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoucherListState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._vouchers, _vouchers)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,errorMessage,const DeepCollectionEquality().hash(_vouchers),pageSize,currentPage,totalPage,status);

@override
String toString() {
  return 'VoucherListState(listStatus: $listStatus, errorMessage: $errorMessage, vouchers: $vouchers, pageSize: $pageSize, currentPage: $currentPage, totalPage: $totalPage, status: $status)';
}


}

/// @nodoc
abstract mixin class _$VoucherListStateCopyWith<$Res> implements $VoucherListStateCopyWith<$Res> {
  factory _$VoucherListStateCopyWith(_VoucherListState value, $Res Function(_VoucherListState) _then) = __$VoucherListStateCopyWithImpl;
@override @useResult
$Res call({
 VoucherListLoadStatus listStatus, String? errorMessage, List<VoucherResponse> vouchers, int pageSize, int currentPage, int totalPage, String? status
});




}
/// @nodoc
class __$VoucherListStateCopyWithImpl<$Res>
    implements _$VoucherListStateCopyWith<$Res> {
  __$VoucherListStateCopyWithImpl(this._self, this._then);

  final _VoucherListState _self;
  final $Res Function(_VoucherListState) _then;

/// Create a copy of VoucherListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listStatus = null,Object? errorMessage = freezed,Object? vouchers = null,Object? pageSize = null,Object? currentPage = null,Object? totalPage = null,Object? status = freezed,}) {
  return _then(_VoucherListState(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as VoucherListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,vouchers: null == vouchers ? _self._vouchers : vouchers // ignore: cast_nullable_to_non_nullable
as List<VoucherResponse>,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
