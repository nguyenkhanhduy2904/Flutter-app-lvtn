// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choose_voucher_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChooseVoucherListState {

 ChooseVoucherListLoadStatus get listStatus; String? get errorMessage; List<PickableVoucher> get pickableVoucher; int get pageSize; int get currentPage; int get totalPage; VoucherResponse? get orderVoucher; VoucherResponse? get deliveryVoucher;
/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChooseVoucherListStateCopyWith<ChooseVoucherListState> get copyWith => _$ChooseVoucherListStateCopyWithImpl<ChooseVoucherListState>(this as ChooseVoucherListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChooseVoucherListState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.pickableVoucher, pickableVoucher)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.orderVoucher, orderVoucher) || other.orderVoucher == orderVoucher)&&(identical(other.deliveryVoucher, deliveryVoucher) || other.deliveryVoucher == deliveryVoucher));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,errorMessage,const DeepCollectionEquality().hash(pickableVoucher),pageSize,currentPage,totalPage,orderVoucher,deliveryVoucher);

@override
String toString() {
  return 'ChooseVoucherListState(listStatus: $listStatus, errorMessage: $errorMessage, pickableVoucher: $pickableVoucher, pageSize: $pageSize, currentPage: $currentPage, totalPage: $totalPage, orderVoucher: $orderVoucher, deliveryVoucher: $deliveryVoucher)';
}


}

/// @nodoc
abstract mixin class $ChooseVoucherListStateCopyWith<$Res>  {
  factory $ChooseVoucherListStateCopyWith(ChooseVoucherListState value, $Res Function(ChooseVoucherListState) _then) = _$ChooseVoucherListStateCopyWithImpl;
@useResult
$Res call({
 ChooseVoucherListLoadStatus listStatus, String? errorMessage, List<PickableVoucher> pickableVoucher, int pageSize, int currentPage, int totalPage, VoucherResponse? orderVoucher, VoucherResponse? deliveryVoucher
});


$VoucherResponseCopyWith<$Res>? get orderVoucher;$VoucherResponseCopyWith<$Res>? get deliveryVoucher;

}
/// @nodoc
class _$ChooseVoucherListStateCopyWithImpl<$Res>
    implements $ChooseVoucherListStateCopyWith<$Res> {
  _$ChooseVoucherListStateCopyWithImpl(this._self, this._then);

  final ChooseVoucherListState _self;
  final $Res Function(ChooseVoucherListState) _then;

/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listStatus = null,Object? errorMessage = freezed,Object? pickableVoucher = null,Object? pageSize = null,Object? currentPage = null,Object? totalPage = null,Object? orderVoucher = freezed,Object? deliveryVoucher = freezed,}) {
  return _then(_self.copyWith(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as ChooseVoucherListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,pickableVoucher: null == pickableVoucher ? _self.pickableVoucher : pickableVoucher // ignore: cast_nullable_to_non_nullable
as List<PickableVoucher>,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,orderVoucher: freezed == orderVoucher ? _self.orderVoucher : orderVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,deliveryVoucher: freezed == deliveryVoucher ? _self.deliveryVoucher : deliveryVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,
  ));
}
/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get orderVoucher {
    if (_self.orderVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.orderVoucher!, (value) {
    return _then(_self.copyWith(orderVoucher: value));
  });
}/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get deliveryVoucher {
    if (_self.deliveryVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.deliveryVoucher!, (value) {
    return _then(_self.copyWith(deliveryVoucher: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChooseVoucherListState].
extension ChooseVoucherListStatePatterns on ChooseVoucherListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChooseVoucherListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChooseVoucherListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChooseVoucherListState value)  $default,){
final _that = this;
switch (_that) {
case _ChooseVoucherListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChooseVoucherListState value)?  $default,){
final _that = this;
switch (_that) {
case _ChooseVoucherListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChooseVoucherListLoadStatus listStatus,  String? errorMessage,  List<PickableVoucher> pickableVoucher,  int pageSize,  int currentPage,  int totalPage,  VoucherResponse? orderVoucher,  VoucherResponse? deliveryVoucher)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChooseVoucherListState() when $default != null:
return $default(_that.listStatus,_that.errorMessage,_that.pickableVoucher,_that.pageSize,_that.currentPage,_that.totalPage,_that.orderVoucher,_that.deliveryVoucher);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChooseVoucherListLoadStatus listStatus,  String? errorMessage,  List<PickableVoucher> pickableVoucher,  int pageSize,  int currentPage,  int totalPage,  VoucherResponse? orderVoucher,  VoucherResponse? deliveryVoucher)  $default,) {final _that = this;
switch (_that) {
case _ChooseVoucherListState():
return $default(_that.listStatus,_that.errorMessage,_that.pickableVoucher,_that.pageSize,_that.currentPage,_that.totalPage,_that.orderVoucher,_that.deliveryVoucher);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChooseVoucherListLoadStatus listStatus,  String? errorMessage,  List<PickableVoucher> pickableVoucher,  int pageSize,  int currentPage,  int totalPage,  VoucherResponse? orderVoucher,  VoucherResponse? deliveryVoucher)?  $default,) {final _that = this;
switch (_that) {
case _ChooseVoucherListState() when $default != null:
return $default(_that.listStatus,_that.errorMessage,_that.pickableVoucher,_that.pageSize,_that.currentPage,_that.totalPage,_that.orderVoucher,_that.deliveryVoucher);case _:
  return null;

}
}

}

/// @nodoc


class _ChooseVoucherListState implements ChooseVoucherListState {
  const _ChooseVoucherListState({this.listStatus = ChooseVoucherListLoadStatus.initial, this.errorMessage, final  List<PickableVoucher> pickableVoucher = const [], this.pageSize = 20, this.currentPage = 0, this.totalPage = 0, this.orderVoucher, this.deliveryVoucher}): _pickableVoucher = pickableVoucher;
  

@override@JsonKey() final  ChooseVoucherListLoadStatus listStatus;
@override final  String? errorMessage;
 final  List<PickableVoucher> _pickableVoucher;
@override@JsonKey() List<PickableVoucher> get pickableVoucher {
  if (_pickableVoucher is EqualUnmodifiableListView) return _pickableVoucher;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pickableVoucher);
}

@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPage;
@override final  VoucherResponse? orderVoucher;
@override final  VoucherResponse? deliveryVoucher;

/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChooseVoucherListStateCopyWith<_ChooseVoucherListState> get copyWith => __$ChooseVoucherListStateCopyWithImpl<_ChooseVoucherListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChooseVoucherListState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._pickableVoucher, _pickableVoucher)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.orderVoucher, orderVoucher) || other.orderVoucher == orderVoucher)&&(identical(other.deliveryVoucher, deliveryVoucher) || other.deliveryVoucher == deliveryVoucher));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,errorMessage,const DeepCollectionEquality().hash(_pickableVoucher),pageSize,currentPage,totalPage,orderVoucher,deliveryVoucher);

@override
String toString() {
  return 'ChooseVoucherListState(listStatus: $listStatus, errorMessage: $errorMessage, pickableVoucher: $pickableVoucher, pageSize: $pageSize, currentPage: $currentPage, totalPage: $totalPage, orderVoucher: $orderVoucher, deliveryVoucher: $deliveryVoucher)';
}


}

/// @nodoc
abstract mixin class _$ChooseVoucherListStateCopyWith<$Res> implements $ChooseVoucherListStateCopyWith<$Res> {
  factory _$ChooseVoucherListStateCopyWith(_ChooseVoucherListState value, $Res Function(_ChooseVoucherListState) _then) = __$ChooseVoucherListStateCopyWithImpl;
@override @useResult
$Res call({
 ChooseVoucherListLoadStatus listStatus, String? errorMessage, List<PickableVoucher> pickableVoucher, int pageSize, int currentPage, int totalPage, VoucherResponse? orderVoucher, VoucherResponse? deliveryVoucher
});


@override $VoucherResponseCopyWith<$Res>? get orderVoucher;@override $VoucherResponseCopyWith<$Res>? get deliveryVoucher;

}
/// @nodoc
class __$ChooseVoucherListStateCopyWithImpl<$Res>
    implements _$ChooseVoucherListStateCopyWith<$Res> {
  __$ChooseVoucherListStateCopyWithImpl(this._self, this._then);

  final _ChooseVoucherListState _self;
  final $Res Function(_ChooseVoucherListState) _then;

/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listStatus = null,Object? errorMessage = freezed,Object? pickableVoucher = null,Object? pageSize = null,Object? currentPage = null,Object? totalPage = null,Object? orderVoucher = freezed,Object? deliveryVoucher = freezed,}) {
  return _then(_ChooseVoucherListState(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as ChooseVoucherListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,pickableVoucher: null == pickableVoucher ? _self._pickableVoucher : pickableVoucher // ignore: cast_nullable_to_non_nullable
as List<PickableVoucher>,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,orderVoucher: freezed == orderVoucher ? _self.orderVoucher : orderVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,deliveryVoucher: freezed == deliveryVoucher ? _self.deliveryVoucher : deliveryVoucher // ignore: cast_nullable_to_non_nullable
as VoucherResponse?,
  ));
}

/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get orderVoucher {
    if (_self.orderVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.orderVoucher!, (value) {
    return _then(_self.copyWith(orderVoucher: value));
  });
}/// Create a copy of ChooseVoucherListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VoucherResponseCopyWith<$Res>? get deliveryVoucher {
    if (_self.deliveryVoucher == null) {
    return null;
  }

  return $VoucherResponseCopyWith<$Res>(_self.deliveryVoucher!, (value) {
    return _then(_self.copyWith(deliveryVoucher: value));
  });
}
}

// dart format on
