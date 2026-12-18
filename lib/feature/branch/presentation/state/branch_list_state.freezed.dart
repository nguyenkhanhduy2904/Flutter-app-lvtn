// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BranchListState {

 BranchListLoadStatus get status; List<BranchInfoResponse> get branches; int get page; int get pageSize; int get totalItems; int get totalPage; BranchStatus? get searchStatus; String? get errorMessage;
/// Create a copy of BranchListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchListStateCopyWith<BranchListState> get copyWith => _$BranchListStateCopyWithImpl<BranchListState>(this as BranchListState, _$identity);

  /// Serializes this BranchListState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.branches, branches)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.searchStatus, searchStatus) || other.searchStatus == searchStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(branches),page,pageSize,totalItems,totalPage,searchStatus,errorMessage);

@override
String toString() {
  return 'BranchListState(status: $status, branches: $branches, page: $page, pageSize: $pageSize, totalItems: $totalItems, totalPage: $totalPage, searchStatus: $searchStatus, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $BranchListStateCopyWith<$Res>  {
  factory $BranchListStateCopyWith(BranchListState value, $Res Function(BranchListState) _then) = _$BranchListStateCopyWithImpl;
@useResult
$Res call({
 BranchListLoadStatus status, List<BranchInfoResponse> branches, int page, int pageSize, int totalItems, int totalPage, BranchStatus? searchStatus, String? errorMessage
});




}
/// @nodoc
class _$BranchListStateCopyWithImpl<$Res>
    implements $BranchListStateCopyWith<$Res> {
  _$BranchListStateCopyWithImpl(this._self, this._then);

  final BranchListState _self;
  final $Res Function(BranchListState) _then;

/// Create a copy of BranchListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? branches = null,Object? page = null,Object? pageSize = null,Object? totalItems = null,Object? totalPage = null,Object? searchStatus = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,searchStatus: freezed == searchStatus ? _self.searchStatus : searchStatus // ignore: cast_nullable_to_non_nullable
as BranchStatus?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BranchListState].
extension BranchListStatePatterns on BranchListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchListState value)  $default,){
final _that = this;
switch (_that) {
case _BranchListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchListState value)?  $default,){
final _that = this;
switch (_that) {
case _BranchListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchListLoadStatus status,  List<BranchInfoResponse> branches,  int page,  int pageSize,  int totalItems,  int totalPage,  BranchStatus? searchStatus,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchListState() when $default != null:
return $default(_that.status,_that.branches,_that.page,_that.pageSize,_that.totalItems,_that.totalPage,_that.searchStatus,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchListLoadStatus status,  List<BranchInfoResponse> branches,  int page,  int pageSize,  int totalItems,  int totalPage,  BranchStatus? searchStatus,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _BranchListState():
return $default(_that.status,_that.branches,_that.page,_that.pageSize,_that.totalItems,_that.totalPage,_that.searchStatus,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchListLoadStatus status,  List<BranchInfoResponse> branches,  int page,  int pageSize,  int totalItems,  int totalPage,  BranchStatus? searchStatus,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _BranchListState() when $default != null:
return $default(_that.status,_that.branches,_that.page,_that.pageSize,_that.totalItems,_that.totalPage,_that.searchStatus,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BranchListState implements BranchListState {
  const _BranchListState({this.status = BranchListLoadStatus.initial, final  List<BranchInfoResponse> branches = const [], this.page = 1, this.pageSize = 20, this.totalItems = 0, this.totalPage = 1, this.searchStatus, this.errorMessage}): _branches = branches;
  factory _BranchListState.fromJson(Map<String, dynamic> json) => _$BranchListStateFromJson(json);

@override@JsonKey() final  BranchListLoadStatus status;
 final  List<BranchInfoResponse> _branches;
@override@JsonKey() List<BranchInfoResponse> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalItems;
@override@JsonKey() final  int totalPage;
@override final  BranchStatus? searchStatus;
@override final  String? errorMessage;

/// Create a copy of BranchListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchListStateCopyWith<_BranchListState> get copyWith => __$BranchListStateCopyWithImpl<_BranchListState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BranchListStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._branches, _branches)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.searchStatus, searchStatus) || other.searchStatus == searchStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_branches),page,pageSize,totalItems,totalPage,searchStatus,errorMessage);

@override
String toString() {
  return 'BranchListState(status: $status, branches: $branches, page: $page, pageSize: $pageSize, totalItems: $totalItems, totalPage: $totalPage, searchStatus: $searchStatus, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$BranchListStateCopyWith<$Res> implements $BranchListStateCopyWith<$Res> {
  factory _$BranchListStateCopyWith(_BranchListState value, $Res Function(_BranchListState) _then) = __$BranchListStateCopyWithImpl;
@override @useResult
$Res call({
 BranchListLoadStatus status, List<BranchInfoResponse> branches, int page, int pageSize, int totalItems, int totalPage, BranchStatus? searchStatus, String? errorMessage
});




}
/// @nodoc
class __$BranchListStateCopyWithImpl<$Res>
    implements _$BranchListStateCopyWith<$Res> {
  __$BranchListStateCopyWithImpl(this._self, this._then);

  final _BranchListState _self;
  final $Res Function(_BranchListState) _then;

/// Create a copy of BranchListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? branches = null,Object? page = null,Object? pageSize = null,Object? totalItems = null,Object? totalPage = null,Object? searchStatus = freezed,Object? errorMessage = freezed,}) {
  return _then(_BranchListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,searchStatus: freezed == searchStatus ? _self.searchStatus : searchStatus // ignore: cast_nullable_to_non_nullable
as BranchStatus?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
