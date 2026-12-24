// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_select_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BranchSelectState {

 BranchListLoadStatus get status;// separate from status, so loading more doesn't hide the current list
 BranchListLoadStatus get loadMoreStatus; List<BranchInfoResponse> get branches; int get page; int get totalPage; String? get search;
/// Create a copy of BranchSelectState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchSelectStateCopyWith<BranchSelectState> get copyWith => _$BranchSelectStateCopyWithImpl<BranchSelectState>(this as BranchSelectState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchSelectState&&(identical(other.status, status) || other.status == status)&&(identical(other.loadMoreStatus, loadMoreStatus) || other.loadMoreStatus == loadMoreStatus)&&const DeepCollectionEquality().equals(other.branches, branches)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.search, search) || other.search == search));
}


@override
int get hashCode => Object.hash(runtimeType,status,loadMoreStatus,const DeepCollectionEquality().hash(branches),page,totalPage,search);

@override
String toString() {
  return 'BranchSelectState(status: $status, loadMoreStatus: $loadMoreStatus, branches: $branches, page: $page, totalPage: $totalPage, search: $search)';
}


}

/// @nodoc
abstract mixin class $BranchSelectStateCopyWith<$Res>  {
  factory $BranchSelectStateCopyWith(BranchSelectState value, $Res Function(BranchSelectState) _then) = _$BranchSelectStateCopyWithImpl;
@useResult
$Res call({
 BranchListLoadStatus status, BranchListLoadStatus loadMoreStatus, List<BranchInfoResponse> branches, int page, int totalPage, String? search
});




}
/// @nodoc
class _$BranchSelectStateCopyWithImpl<$Res>
    implements $BranchSelectStateCopyWith<$Res> {
  _$BranchSelectStateCopyWithImpl(this._self, this._then);

  final BranchSelectState _self;
  final $Res Function(BranchSelectState) _then;

/// Create a copy of BranchSelectState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? loadMoreStatus = null,Object? branches = null,Object? page = null,Object? totalPage = null,Object? search = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,loadMoreStatus: null == loadMoreStatus ? _self.loadMoreStatus : loadMoreStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BranchSelectState].
extension BranchSelectStatePatterns on BranchSelectState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchSelectState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchSelectState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchSelectState value)  $default,){
final _that = this;
switch (_that) {
case _BranchSelectState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchSelectState value)?  $default,){
final _that = this;
switch (_that) {
case _BranchSelectState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchListLoadStatus status,  BranchListLoadStatus loadMoreStatus,  List<BranchInfoResponse> branches,  int page,  int totalPage,  String? search)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchSelectState() when $default != null:
return $default(_that.status,_that.loadMoreStatus,_that.branches,_that.page,_that.totalPage,_that.search);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchListLoadStatus status,  BranchListLoadStatus loadMoreStatus,  List<BranchInfoResponse> branches,  int page,  int totalPage,  String? search)  $default,) {final _that = this;
switch (_that) {
case _BranchSelectState():
return $default(_that.status,_that.loadMoreStatus,_that.branches,_that.page,_that.totalPage,_that.search);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchListLoadStatus status,  BranchListLoadStatus loadMoreStatus,  List<BranchInfoResponse> branches,  int page,  int totalPage,  String? search)?  $default,) {final _that = this;
switch (_that) {
case _BranchSelectState() when $default != null:
return $default(_that.status,_that.loadMoreStatus,_that.branches,_that.page,_that.totalPage,_that.search);case _:
  return null;

}
}

}

/// @nodoc


class _BranchSelectState extends BranchSelectState {
  const _BranchSelectState({this.status = BranchListLoadStatus.initial, this.loadMoreStatus = BranchListLoadStatus.initial, final  List<BranchInfoResponse> branches = const [], this.page = 1, this.totalPage = 1, this.search}): _branches = branches,super._();
  

@override@JsonKey() final  BranchListLoadStatus status;
// separate from status, so loading more doesn't hide the current list
@override@JsonKey() final  BranchListLoadStatus loadMoreStatus;
 final  List<BranchInfoResponse> _branches;
@override@JsonKey() List<BranchInfoResponse> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int totalPage;
@override final  String? search;

/// Create a copy of BranchSelectState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchSelectStateCopyWith<_BranchSelectState> get copyWith => __$BranchSelectStateCopyWithImpl<_BranchSelectState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchSelectState&&(identical(other.status, status) || other.status == status)&&(identical(other.loadMoreStatus, loadMoreStatus) || other.loadMoreStatus == loadMoreStatus)&&const DeepCollectionEquality().equals(other._branches, _branches)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.search, search) || other.search == search));
}


@override
int get hashCode => Object.hash(runtimeType,status,loadMoreStatus,const DeepCollectionEquality().hash(_branches),page,totalPage,search);

@override
String toString() {
  return 'BranchSelectState(status: $status, loadMoreStatus: $loadMoreStatus, branches: $branches, page: $page, totalPage: $totalPage, search: $search)';
}


}

/// @nodoc
abstract mixin class _$BranchSelectStateCopyWith<$Res> implements $BranchSelectStateCopyWith<$Res> {
  factory _$BranchSelectStateCopyWith(_BranchSelectState value, $Res Function(_BranchSelectState) _then) = __$BranchSelectStateCopyWithImpl;
@override @useResult
$Res call({
 BranchListLoadStatus status, BranchListLoadStatus loadMoreStatus, List<BranchInfoResponse> branches, int page, int totalPage, String? search
});




}
/// @nodoc
class __$BranchSelectStateCopyWithImpl<$Res>
    implements _$BranchSelectStateCopyWith<$Res> {
  __$BranchSelectStateCopyWithImpl(this._self, this._then);

  final _BranchSelectState _self;
  final $Res Function(_BranchSelectState) _then;

/// Create a copy of BranchSelectState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? loadMoreStatus = null,Object? branches = null,Object? page = null,Object? totalPage = null,Object? search = freezed,}) {
  return _then(_BranchSelectState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,loadMoreStatus: null == loadMoreStatus ? _self.loadMoreStatus : loadMoreStatus // ignore: cast_nullable_to_non_nullable
as BranchListLoadStatus,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
