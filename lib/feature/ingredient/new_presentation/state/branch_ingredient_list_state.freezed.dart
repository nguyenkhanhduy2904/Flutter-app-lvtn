// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch_ingredient_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BranchIngredientListState {

 BranchIngredientListLoadStatus get status; String? get errorMessage; List<BranchIngredientDto> get branchIngredients; int get page; int get pageSize; int get totalPage;
/// Create a copy of BranchIngredientListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchIngredientListStateCopyWith<BranchIngredientListState> get copyWith => _$BranchIngredientListStateCopyWithImpl<BranchIngredientListState>(this as BranchIngredientListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchIngredientListState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.branchIngredients, branchIngredients)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,const DeepCollectionEquality().hash(branchIngredients),page,pageSize,totalPage);

@override
String toString() {
  return 'BranchIngredientListState(status: $status, errorMessage: $errorMessage, branchIngredients: $branchIngredients, page: $page, pageSize: $pageSize, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class $BranchIngredientListStateCopyWith<$Res>  {
  factory $BranchIngredientListStateCopyWith(BranchIngredientListState value, $Res Function(BranchIngredientListState) _then) = _$BranchIngredientListStateCopyWithImpl;
@useResult
$Res call({
 BranchIngredientListLoadStatus status, String? errorMessage, List<BranchIngredientDto> branchIngredients, int page, int pageSize, int totalPage
});




}
/// @nodoc
class _$BranchIngredientListStateCopyWithImpl<$Res>
    implements $BranchIngredientListStateCopyWith<$Res> {
  _$BranchIngredientListStateCopyWithImpl(this._self, this._then);

  final BranchIngredientListState _self;
  final $Res Function(BranchIngredientListState) _then;

/// Create a copy of BranchIngredientListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? branchIngredients = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchIngredientListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,branchIngredients: null == branchIngredients ? _self.branchIngredients : branchIngredients // ignore: cast_nullable_to_non_nullable
as List<BranchIngredientDto>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BranchIngredientListState].
extension BranchIngredientListStatePatterns on BranchIngredientListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchIngredientListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchIngredientListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchIngredientListState value)  $default,){
final _that = this;
switch (_that) {
case _BranchIngredientListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchIngredientListState value)?  $default,){
final _that = this;
switch (_that) {
case _BranchIngredientListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BranchIngredientListLoadStatus status,  String? errorMessage,  List<BranchIngredientDto> branchIngredients,  int page,  int pageSize,  int totalPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchIngredientListState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.branchIngredients,_that.page,_that.pageSize,_that.totalPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BranchIngredientListLoadStatus status,  String? errorMessage,  List<BranchIngredientDto> branchIngredients,  int page,  int pageSize,  int totalPage)  $default,) {final _that = this;
switch (_that) {
case _BranchIngredientListState():
return $default(_that.status,_that.errorMessage,_that.branchIngredients,_that.page,_that.pageSize,_that.totalPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BranchIngredientListLoadStatus status,  String? errorMessage,  List<BranchIngredientDto> branchIngredients,  int page,  int pageSize,  int totalPage)?  $default,) {final _that = this;
switch (_that) {
case _BranchIngredientListState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.branchIngredients,_that.page,_that.pageSize,_that.totalPage);case _:
  return null;

}
}

}

/// @nodoc


class _BranchIngredientListState implements BranchIngredientListState {
  const _BranchIngredientListState({this.status = BranchIngredientListLoadStatus.initial, this.errorMessage, final  List<BranchIngredientDto> branchIngredients = const [], this.page = 1, this.pageSize = 20, this.totalPage = 1}): _branchIngredients = branchIngredients;
  

@override@JsonKey() final  BranchIngredientListLoadStatus status;
@override final  String? errorMessage;
 final  List<BranchIngredientDto> _branchIngredients;
@override@JsonKey() List<BranchIngredientDto> get branchIngredients {
  if (_branchIngredients is EqualUnmodifiableListView) return _branchIngredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branchIngredients);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPage;

/// Create a copy of BranchIngredientListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchIngredientListStateCopyWith<_BranchIngredientListState> get copyWith => __$BranchIngredientListStateCopyWithImpl<_BranchIngredientListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchIngredientListState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._branchIngredients, _branchIngredients)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,const DeepCollectionEquality().hash(_branchIngredients),page,pageSize,totalPage);

@override
String toString() {
  return 'BranchIngredientListState(status: $status, errorMessage: $errorMessage, branchIngredients: $branchIngredients, page: $page, pageSize: $pageSize, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class _$BranchIngredientListStateCopyWith<$Res> implements $BranchIngredientListStateCopyWith<$Res> {
  factory _$BranchIngredientListStateCopyWith(_BranchIngredientListState value, $Res Function(_BranchIngredientListState) _then) = __$BranchIngredientListStateCopyWithImpl;
@override @useResult
$Res call({
 BranchIngredientListLoadStatus status, String? errorMessage, List<BranchIngredientDto> branchIngredients, int page, int pageSize, int totalPage
});




}
/// @nodoc
class __$BranchIngredientListStateCopyWithImpl<$Res>
    implements _$BranchIngredientListStateCopyWith<$Res> {
  __$BranchIngredientListStateCopyWithImpl(this._self, this._then);

  final _BranchIngredientListState _self;
  final $Res Function(_BranchIngredientListState) _then;

/// Create a copy of BranchIngredientListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? branchIngredients = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,}) {
  return _then(_BranchIngredientListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BranchIngredientListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,branchIngredients: null == branchIngredients ? _self._branchIngredients : branchIngredients // ignore: cast_nullable_to_non_nullable
as List<BranchIngredientDto>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
