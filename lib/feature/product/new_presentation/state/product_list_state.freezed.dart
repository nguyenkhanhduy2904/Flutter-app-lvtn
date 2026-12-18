// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListState {

 ProductListLoadStatus get status; String? get error; List<ProductSummaryResponse> get productList; int get page;// 1-based, as the UI shows it
 int get pageSize; int get totalPage; int get totalItems;// the active filters, kept so paging doesn't drop them
 String? get searchName; List<String> get searchTagIds; bool get matchAllTags;
/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListStateCopyWith<ProductListState> get copyWith => _$ProductListStateCopyWithImpl<ProductListState>(this as ProductListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListState&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.productList, productList)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.searchName, searchName) || other.searchName == searchName)&&const DeepCollectionEquality().equals(other.searchTagIds, searchTagIds)&&(identical(other.matchAllTags, matchAllTags) || other.matchAllTags == matchAllTags));
}


@override
int get hashCode => Object.hash(runtimeType,status,error,const DeepCollectionEquality().hash(productList),page,pageSize,totalPage,totalItems,searchName,const DeepCollectionEquality().hash(searchTagIds),matchAllTags);

@override
String toString() {
  return 'ProductListState(status: $status, error: $error, productList: $productList, page: $page, pageSize: $pageSize, totalPage: $totalPage, totalItems: $totalItems, searchName: $searchName, searchTagIds: $searchTagIds, matchAllTags: $matchAllTags)';
}


}

/// @nodoc
abstract mixin class $ProductListStateCopyWith<$Res>  {
  factory $ProductListStateCopyWith(ProductListState value, $Res Function(ProductListState) _then) = _$ProductListStateCopyWithImpl;
@useResult
$Res call({
 ProductListLoadStatus status, String? error, List<ProductSummaryResponse> productList, int page, int pageSize, int totalPage, int totalItems, String? searchName, List<String> searchTagIds, bool matchAllTags
});




}
/// @nodoc
class _$ProductListStateCopyWithImpl<$Res>
    implements $ProductListStateCopyWith<$Res> {
  _$ProductListStateCopyWithImpl(this._self, this._then);

  final ProductListState _self;
  final $Res Function(ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? error = freezed,Object? productList = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,Object? totalItems = null,Object? searchName = freezed,Object? searchTagIds = null,Object? matchAllTags = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,productList: null == productList ? _self.productList : productList // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,searchTagIds: null == searchTagIds ? _self.searchTagIds : searchTagIds // ignore: cast_nullable_to_non_nullable
as List<String>,matchAllTags: null == matchAllTags ? _self.matchAllTags : matchAllTags // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductListState].
extension ProductListStatePatterns on ProductListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductListState value)  $default,){
final _that = this;
switch (_that) {
case _ProductListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductListState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductListLoadStatus status,  String? error,  List<ProductSummaryResponse> productList,  int page,  int pageSize,  int totalPage,  int totalItems,  String? searchName,  List<String> searchTagIds,  bool matchAllTags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
return $default(_that.status,_that.error,_that.productList,_that.page,_that.pageSize,_that.totalPage,_that.totalItems,_that.searchName,_that.searchTagIds,_that.matchAllTags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductListLoadStatus status,  String? error,  List<ProductSummaryResponse> productList,  int page,  int pageSize,  int totalPage,  int totalItems,  String? searchName,  List<String> searchTagIds,  bool matchAllTags)  $default,) {final _that = this;
switch (_that) {
case _ProductListState():
return $default(_that.status,_that.error,_that.productList,_that.page,_that.pageSize,_that.totalPage,_that.totalItems,_that.searchName,_that.searchTagIds,_that.matchAllTags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductListLoadStatus status,  String? error,  List<ProductSummaryResponse> productList,  int page,  int pageSize,  int totalPage,  int totalItems,  String? searchName,  List<String> searchTagIds,  bool matchAllTags)?  $default,) {final _that = this;
switch (_that) {
case _ProductListState() when $default != null:
return $default(_that.status,_that.error,_that.productList,_that.page,_that.pageSize,_that.totalPage,_that.totalItems,_that.searchName,_that.searchTagIds,_that.matchAllTags);case _:
  return null;

}
}

}

/// @nodoc


class _ProductListState implements ProductListState {
  const _ProductListState({this.status = ProductListLoadStatus.initial, this.error, final  List<ProductSummaryResponse> productList = const [], this.page = 1, this.pageSize = 20, this.totalPage = 1, this.totalItems = 0, this.searchName, final  List<String> searchTagIds = const [], this.matchAllTags = false}): _productList = productList,_searchTagIds = searchTagIds;
  

@override@JsonKey() final  ProductListLoadStatus status;
@override final  String? error;
 final  List<ProductSummaryResponse> _productList;
@override@JsonKey() List<ProductSummaryResponse> get productList {
  if (_productList is EqualUnmodifiableListView) return _productList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_productList);
}

@override@JsonKey() final  int page;
// 1-based, as the UI shows it
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPage;
@override@JsonKey() final  int totalItems;
// the active filters, kept so paging doesn't drop them
@override final  String? searchName;
 final  List<String> _searchTagIds;
@override@JsonKey() List<String> get searchTagIds {
  if (_searchTagIds is EqualUnmodifiableListView) return _searchTagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchTagIds);
}

@override@JsonKey() final  bool matchAllTags;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductListStateCopyWith<_ProductListState> get copyWith => __$ProductListStateCopyWithImpl<_ProductListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductListState&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other._productList, _productList)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.searchName, searchName) || other.searchName == searchName)&&const DeepCollectionEquality().equals(other._searchTagIds, _searchTagIds)&&(identical(other.matchAllTags, matchAllTags) || other.matchAllTags == matchAllTags));
}


@override
int get hashCode => Object.hash(runtimeType,status,error,const DeepCollectionEquality().hash(_productList),page,pageSize,totalPage,totalItems,searchName,const DeepCollectionEquality().hash(_searchTagIds),matchAllTags);

@override
String toString() {
  return 'ProductListState(status: $status, error: $error, productList: $productList, page: $page, pageSize: $pageSize, totalPage: $totalPage, totalItems: $totalItems, searchName: $searchName, searchTagIds: $searchTagIds, matchAllTags: $matchAllTags)';
}


}

/// @nodoc
abstract mixin class _$ProductListStateCopyWith<$Res> implements $ProductListStateCopyWith<$Res> {
  factory _$ProductListStateCopyWith(_ProductListState value, $Res Function(_ProductListState) _then) = __$ProductListStateCopyWithImpl;
@override @useResult
$Res call({
 ProductListLoadStatus status, String? error, List<ProductSummaryResponse> productList, int page, int pageSize, int totalPage, int totalItems, String? searchName, List<String> searchTagIds, bool matchAllTags
});




}
/// @nodoc
class __$ProductListStateCopyWithImpl<$Res>
    implements _$ProductListStateCopyWith<$Res> {
  __$ProductListStateCopyWithImpl(this._self, this._then);

  final _ProductListState _self;
  final $Res Function(_ProductListState) _then;

/// Create a copy of ProductListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? error = freezed,Object? productList = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,Object? totalItems = null,Object? searchName = freezed,Object? searchTagIds = null,Object? matchAllTags = null,}) {
  return _then(_ProductListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,productList: null == productList ? _self._productList : productList // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,searchTagIds: null == searchTagIds ? _self._searchTagIds : searchTagIds // ignore: cast_nullable_to_non_nullable
as List<String>,matchAllTags: null == matchAllTags ? _self.matchAllTags : matchAllTags // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
