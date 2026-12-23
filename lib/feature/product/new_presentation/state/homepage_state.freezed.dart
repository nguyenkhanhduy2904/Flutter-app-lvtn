// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homepage_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomepageState {

 ProductListLoadStatus get productListStatus; TagListLoadStatus get tagListLoadStatus; List<ProductSummaryResponse> get products; List<TagResponse> get tags; ProductListLoadStatus get bestSellStatus; List<ProductSummaryResponse> get bestSell; ProductListLoadStatus get newArriveStatus; List<ProductSummaryResponse> get newArrive; String? get bestSellerError; String? get newArrivalError; String? get productsError; String? get tagsError;// Pagination of `tags`. Pages are 1-based; 0 means nothing loaded yet.
 int get tagsPage; int get tagsTotalPages; TagListLoadStatus get tagsLoadMoreStatus;// Pagination of `products`. Pages are 1-based; 0 means nothing loaded yet.
 int get productsPage; int get productsTotalPages; ProductListLoadStatus get productsLoadMoreStatus;/// Tags the `products` list is currently filtered by; empty means all.
 List<String> get selectedTagIds;
/// Create a copy of HomepageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomepageStateCopyWith<HomepageState> get copyWith => _$HomepageStateCopyWithImpl<HomepageState>(this as HomepageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomepageState&&(identical(other.productListStatus, productListStatus) || other.productListStatus == productListStatus)&&(identical(other.tagListLoadStatus, tagListLoadStatus) || other.tagListLoadStatus == tagListLoadStatus)&&const DeepCollectionEquality().equals(other.products, products)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.bestSellStatus, bestSellStatus) || other.bestSellStatus == bestSellStatus)&&const DeepCollectionEquality().equals(other.bestSell, bestSell)&&(identical(other.newArriveStatus, newArriveStatus) || other.newArriveStatus == newArriveStatus)&&const DeepCollectionEquality().equals(other.newArrive, newArrive)&&(identical(other.bestSellerError, bestSellerError) || other.bestSellerError == bestSellerError)&&(identical(other.newArrivalError, newArrivalError) || other.newArrivalError == newArrivalError)&&(identical(other.productsError, productsError) || other.productsError == productsError)&&(identical(other.tagsError, tagsError) || other.tagsError == tagsError)&&(identical(other.tagsPage, tagsPage) || other.tagsPage == tagsPage)&&(identical(other.tagsTotalPages, tagsTotalPages) || other.tagsTotalPages == tagsTotalPages)&&(identical(other.tagsLoadMoreStatus, tagsLoadMoreStatus) || other.tagsLoadMoreStatus == tagsLoadMoreStatus)&&(identical(other.productsPage, productsPage) || other.productsPage == productsPage)&&(identical(other.productsTotalPages, productsTotalPages) || other.productsTotalPages == productsTotalPages)&&(identical(other.productsLoadMoreStatus, productsLoadMoreStatus) || other.productsLoadMoreStatus == productsLoadMoreStatus)&&const DeepCollectionEquality().equals(other.selectedTagIds, selectedTagIds));
}


@override
int get hashCode => Object.hashAll([runtimeType,productListStatus,tagListLoadStatus,const DeepCollectionEquality().hash(products),const DeepCollectionEquality().hash(tags),bestSellStatus,const DeepCollectionEquality().hash(bestSell),newArriveStatus,const DeepCollectionEquality().hash(newArrive),bestSellerError,newArrivalError,productsError,tagsError,tagsPage,tagsTotalPages,tagsLoadMoreStatus,productsPage,productsTotalPages,productsLoadMoreStatus,const DeepCollectionEquality().hash(selectedTagIds)]);

@override
String toString() {
  return 'HomepageState(productListStatus: $productListStatus, tagListLoadStatus: $tagListLoadStatus, products: $products, tags: $tags, bestSellStatus: $bestSellStatus, bestSell: $bestSell, newArriveStatus: $newArriveStatus, newArrive: $newArrive, bestSellerError: $bestSellerError, newArrivalError: $newArrivalError, productsError: $productsError, tagsError: $tagsError, tagsPage: $tagsPage, tagsTotalPages: $tagsTotalPages, tagsLoadMoreStatus: $tagsLoadMoreStatus, productsPage: $productsPage, productsTotalPages: $productsTotalPages, productsLoadMoreStatus: $productsLoadMoreStatus, selectedTagIds: $selectedTagIds)';
}


}

/// @nodoc
abstract mixin class $HomepageStateCopyWith<$Res>  {
  factory $HomepageStateCopyWith(HomepageState value, $Res Function(HomepageState) _then) = _$HomepageStateCopyWithImpl;
@useResult
$Res call({
 ProductListLoadStatus productListStatus, TagListLoadStatus tagListLoadStatus, List<ProductSummaryResponse> products, List<TagResponse> tags, ProductListLoadStatus bestSellStatus, List<ProductSummaryResponse> bestSell, ProductListLoadStatus newArriveStatus, List<ProductSummaryResponse> newArrive, String? bestSellerError, String? newArrivalError, String? productsError, String? tagsError, int tagsPage, int tagsTotalPages, TagListLoadStatus tagsLoadMoreStatus, int productsPage, int productsTotalPages, ProductListLoadStatus productsLoadMoreStatus, List<String> selectedTagIds
});




}
/// @nodoc
class _$HomepageStateCopyWithImpl<$Res>
    implements $HomepageStateCopyWith<$Res> {
  _$HomepageStateCopyWithImpl(this._self, this._then);

  final HomepageState _self;
  final $Res Function(HomepageState) _then;

/// Create a copy of HomepageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productListStatus = null,Object? tagListLoadStatus = null,Object? products = null,Object? tags = null,Object? bestSellStatus = null,Object? bestSell = null,Object? newArriveStatus = null,Object? newArrive = null,Object? bestSellerError = freezed,Object? newArrivalError = freezed,Object? productsError = freezed,Object? tagsError = freezed,Object? tagsPage = null,Object? tagsTotalPages = null,Object? tagsLoadMoreStatus = null,Object? productsPage = null,Object? productsTotalPages = null,Object? productsLoadMoreStatus = null,Object? selectedTagIds = null,}) {
  return _then(_self.copyWith(
productListStatus: null == productListStatus ? _self.productListStatus : productListStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,tagListLoadStatus: null == tagListLoadStatus ? _self.tagListLoadStatus : tagListLoadStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,bestSellStatus: null == bestSellStatus ? _self.bestSellStatus : bestSellStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,bestSell: null == bestSell ? _self.bestSell : bestSell // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,newArriveStatus: null == newArriveStatus ? _self.newArriveStatus : newArriveStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,newArrive: null == newArrive ? _self.newArrive : newArrive // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,bestSellerError: freezed == bestSellerError ? _self.bestSellerError : bestSellerError // ignore: cast_nullable_to_non_nullable
as String?,newArrivalError: freezed == newArrivalError ? _self.newArrivalError : newArrivalError // ignore: cast_nullable_to_non_nullable
as String?,productsError: freezed == productsError ? _self.productsError : productsError // ignore: cast_nullable_to_non_nullable
as String?,tagsError: freezed == tagsError ? _self.tagsError : tagsError // ignore: cast_nullable_to_non_nullable
as String?,tagsPage: null == tagsPage ? _self.tagsPage : tagsPage // ignore: cast_nullable_to_non_nullable
as int,tagsTotalPages: null == tagsTotalPages ? _self.tagsTotalPages : tagsTotalPages // ignore: cast_nullable_to_non_nullable
as int,tagsLoadMoreStatus: null == tagsLoadMoreStatus ? _self.tagsLoadMoreStatus : tagsLoadMoreStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,productsPage: null == productsPage ? _self.productsPage : productsPage // ignore: cast_nullable_to_non_nullable
as int,productsTotalPages: null == productsTotalPages ? _self.productsTotalPages : productsTotalPages // ignore: cast_nullable_to_non_nullable
as int,productsLoadMoreStatus: null == productsLoadMoreStatus ? _self.productsLoadMoreStatus : productsLoadMoreStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,selectedTagIds: null == selectedTagIds ? _self.selectedTagIds : selectedTagIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomepageState].
extension HomepageStatePatterns on HomepageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomepageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomepageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomepageState value)  $default,){
final _that = this;
switch (_that) {
case _HomepageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomepageState value)?  $default,){
final _that = this;
switch (_that) {
case _HomepageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductListLoadStatus productListStatus,  TagListLoadStatus tagListLoadStatus,  List<ProductSummaryResponse> products,  List<TagResponse> tags,  ProductListLoadStatus bestSellStatus,  List<ProductSummaryResponse> bestSell,  ProductListLoadStatus newArriveStatus,  List<ProductSummaryResponse> newArrive,  String? bestSellerError,  String? newArrivalError,  String? productsError,  String? tagsError,  int tagsPage,  int tagsTotalPages,  TagListLoadStatus tagsLoadMoreStatus,  int productsPage,  int productsTotalPages,  ProductListLoadStatus productsLoadMoreStatus,  List<String> selectedTagIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomepageState() when $default != null:
return $default(_that.productListStatus,_that.tagListLoadStatus,_that.products,_that.tags,_that.bestSellStatus,_that.bestSell,_that.newArriveStatus,_that.newArrive,_that.bestSellerError,_that.newArrivalError,_that.productsError,_that.tagsError,_that.tagsPage,_that.tagsTotalPages,_that.tagsLoadMoreStatus,_that.productsPage,_that.productsTotalPages,_that.productsLoadMoreStatus,_that.selectedTagIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductListLoadStatus productListStatus,  TagListLoadStatus tagListLoadStatus,  List<ProductSummaryResponse> products,  List<TagResponse> tags,  ProductListLoadStatus bestSellStatus,  List<ProductSummaryResponse> bestSell,  ProductListLoadStatus newArriveStatus,  List<ProductSummaryResponse> newArrive,  String? bestSellerError,  String? newArrivalError,  String? productsError,  String? tagsError,  int tagsPage,  int tagsTotalPages,  TagListLoadStatus tagsLoadMoreStatus,  int productsPage,  int productsTotalPages,  ProductListLoadStatus productsLoadMoreStatus,  List<String> selectedTagIds)  $default,) {final _that = this;
switch (_that) {
case _HomepageState():
return $default(_that.productListStatus,_that.tagListLoadStatus,_that.products,_that.tags,_that.bestSellStatus,_that.bestSell,_that.newArriveStatus,_that.newArrive,_that.bestSellerError,_that.newArrivalError,_that.productsError,_that.tagsError,_that.tagsPage,_that.tagsTotalPages,_that.tagsLoadMoreStatus,_that.productsPage,_that.productsTotalPages,_that.productsLoadMoreStatus,_that.selectedTagIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductListLoadStatus productListStatus,  TagListLoadStatus tagListLoadStatus,  List<ProductSummaryResponse> products,  List<TagResponse> tags,  ProductListLoadStatus bestSellStatus,  List<ProductSummaryResponse> bestSell,  ProductListLoadStatus newArriveStatus,  List<ProductSummaryResponse> newArrive,  String? bestSellerError,  String? newArrivalError,  String? productsError,  String? tagsError,  int tagsPage,  int tagsTotalPages,  TagListLoadStatus tagsLoadMoreStatus,  int productsPage,  int productsTotalPages,  ProductListLoadStatus productsLoadMoreStatus,  List<String> selectedTagIds)?  $default,) {final _that = this;
switch (_that) {
case _HomepageState() when $default != null:
return $default(_that.productListStatus,_that.tagListLoadStatus,_that.products,_that.tags,_that.bestSellStatus,_that.bestSell,_that.newArriveStatus,_that.newArrive,_that.bestSellerError,_that.newArrivalError,_that.productsError,_that.tagsError,_that.tagsPage,_that.tagsTotalPages,_that.tagsLoadMoreStatus,_that.productsPage,_that.productsTotalPages,_that.productsLoadMoreStatus,_that.selectedTagIds);case _:
  return null;

}
}

}

/// @nodoc


class _HomepageState extends HomepageState {
  const _HomepageState({this.productListStatus = ProductListLoadStatus.initial, this.tagListLoadStatus = TagListLoadStatus.initial, final  List<ProductSummaryResponse> products = const [], final  List<TagResponse> tags = const [], this.bestSellStatus = ProductListLoadStatus.initial, final  List<ProductSummaryResponse> bestSell = const [], this.newArriveStatus = ProductListLoadStatus.initial, final  List<ProductSummaryResponse> newArrive = const [], this.bestSellerError, this.newArrivalError, this.productsError, this.tagsError, this.tagsPage = 0, this.tagsTotalPages = 1, this.tagsLoadMoreStatus = TagListLoadStatus.initial, this.productsPage = 0, this.productsTotalPages = 1, this.productsLoadMoreStatus = ProductListLoadStatus.initial, final  List<String> selectedTagIds = const []}): _products = products,_tags = tags,_bestSell = bestSell,_newArrive = newArrive,_selectedTagIds = selectedTagIds,super._();
  

@override@JsonKey() final  ProductListLoadStatus productListStatus;
@override@JsonKey() final  TagListLoadStatus tagListLoadStatus;
 final  List<ProductSummaryResponse> _products;
@override@JsonKey() List<ProductSummaryResponse> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  List<TagResponse> _tags;
@override@JsonKey() List<TagResponse> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  ProductListLoadStatus bestSellStatus;
 final  List<ProductSummaryResponse> _bestSell;
@override@JsonKey() List<ProductSummaryResponse> get bestSell {
  if (_bestSell is EqualUnmodifiableListView) return _bestSell;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bestSell);
}

@override@JsonKey() final  ProductListLoadStatus newArriveStatus;
 final  List<ProductSummaryResponse> _newArrive;
@override@JsonKey() List<ProductSummaryResponse> get newArrive {
  if (_newArrive is EqualUnmodifiableListView) return _newArrive;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newArrive);
}

@override final  String? bestSellerError;
@override final  String? newArrivalError;
@override final  String? productsError;
@override final  String? tagsError;
// Pagination of `tags`. Pages are 1-based; 0 means nothing loaded yet.
@override@JsonKey() final  int tagsPage;
@override@JsonKey() final  int tagsTotalPages;
@override@JsonKey() final  TagListLoadStatus tagsLoadMoreStatus;
// Pagination of `products`. Pages are 1-based; 0 means nothing loaded yet.
@override@JsonKey() final  int productsPage;
@override@JsonKey() final  int productsTotalPages;
@override@JsonKey() final  ProductListLoadStatus productsLoadMoreStatus;
/// Tags the `products` list is currently filtered by; empty means all.
 final  List<String> _selectedTagIds;
/// Tags the `products` list is currently filtered by; empty means all.
@override@JsonKey() List<String> get selectedTagIds {
  if (_selectedTagIds is EqualUnmodifiableListView) return _selectedTagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedTagIds);
}


/// Create a copy of HomepageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomepageStateCopyWith<_HomepageState> get copyWith => __$HomepageStateCopyWithImpl<_HomepageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomepageState&&(identical(other.productListStatus, productListStatus) || other.productListStatus == productListStatus)&&(identical(other.tagListLoadStatus, tagListLoadStatus) || other.tagListLoadStatus == tagListLoadStatus)&&const DeepCollectionEquality().equals(other._products, _products)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.bestSellStatus, bestSellStatus) || other.bestSellStatus == bestSellStatus)&&const DeepCollectionEquality().equals(other._bestSell, _bestSell)&&(identical(other.newArriveStatus, newArriveStatus) || other.newArriveStatus == newArriveStatus)&&const DeepCollectionEquality().equals(other._newArrive, _newArrive)&&(identical(other.bestSellerError, bestSellerError) || other.bestSellerError == bestSellerError)&&(identical(other.newArrivalError, newArrivalError) || other.newArrivalError == newArrivalError)&&(identical(other.productsError, productsError) || other.productsError == productsError)&&(identical(other.tagsError, tagsError) || other.tagsError == tagsError)&&(identical(other.tagsPage, tagsPage) || other.tagsPage == tagsPage)&&(identical(other.tagsTotalPages, tagsTotalPages) || other.tagsTotalPages == tagsTotalPages)&&(identical(other.tagsLoadMoreStatus, tagsLoadMoreStatus) || other.tagsLoadMoreStatus == tagsLoadMoreStatus)&&(identical(other.productsPage, productsPage) || other.productsPage == productsPage)&&(identical(other.productsTotalPages, productsTotalPages) || other.productsTotalPages == productsTotalPages)&&(identical(other.productsLoadMoreStatus, productsLoadMoreStatus) || other.productsLoadMoreStatus == productsLoadMoreStatus)&&const DeepCollectionEquality().equals(other._selectedTagIds, _selectedTagIds));
}


@override
int get hashCode => Object.hashAll([runtimeType,productListStatus,tagListLoadStatus,const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_tags),bestSellStatus,const DeepCollectionEquality().hash(_bestSell),newArriveStatus,const DeepCollectionEquality().hash(_newArrive),bestSellerError,newArrivalError,productsError,tagsError,tagsPage,tagsTotalPages,tagsLoadMoreStatus,productsPage,productsTotalPages,productsLoadMoreStatus,const DeepCollectionEquality().hash(_selectedTagIds)]);

@override
String toString() {
  return 'HomepageState(productListStatus: $productListStatus, tagListLoadStatus: $tagListLoadStatus, products: $products, tags: $tags, bestSellStatus: $bestSellStatus, bestSell: $bestSell, newArriveStatus: $newArriveStatus, newArrive: $newArrive, bestSellerError: $bestSellerError, newArrivalError: $newArrivalError, productsError: $productsError, tagsError: $tagsError, tagsPage: $tagsPage, tagsTotalPages: $tagsTotalPages, tagsLoadMoreStatus: $tagsLoadMoreStatus, productsPage: $productsPage, productsTotalPages: $productsTotalPages, productsLoadMoreStatus: $productsLoadMoreStatus, selectedTagIds: $selectedTagIds)';
}


}

/// @nodoc
abstract mixin class _$HomepageStateCopyWith<$Res> implements $HomepageStateCopyWith<$Res> {
  factory _$HomepageStateCopyWith(_HomepageState value, $Res Function(_HomepageState) _then) = __$HomepageStateCopyWithImpl;
@override @useResult
$Res call({
 ProductListLoadStatus productListStatus, TagListLoadStatus tagListLoadStatus, List<ProductSummaryResponse> products, List<TagResponse> tags, ProductListLoadStatus bestSellStatus, List<ProductSummaryResponse> bestSell, ProductListLoadStatus newArriveStatus, List<ProductSummaryResponse> newArrive, String? bestSellerError, String? newArrivalError, String? productsError, String? tagsError, int tagsPage, int tagsTotalPages, TagListLoadStatus tagsLoadMoreStatus, int productsPage, int productsTotalPages, ProductListLoadStatus productsLoadMoreStatus, List<String> selectedTagIds
});




}
/// @nodoc
class __$HomepageStateCopyWithImpl<$Res>
    implements _$HomepageStateCopyWith<$Res> {
  __$HomepageStateCopyWithImpl(this._self, this._then);

  final _HomepageState _self;
  final $Res Function(_HomepageState) _then;

/// Create a copy of HomepageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productListStatus = null,Object? tagListLoadStatus = null,Object? products = null,Object? tags = null,Object? bestSellStatus = null,Object? bestSell = null,Object? newArriveStatus = null,Object? newArrive = null,Object? bestSellerError = freezed,Object? newArrivalError = freezed,Object? productsError = freezed,Object? tagsError = freezed,Object? tagsPage = null,Object? tagsTotalPages = null,Object? tagsLoadMoreStatus = null,Object? productsPage = null,Object? productsTotalPages = null,Object? productsLoadMoreStatus = null,Object? selectedTagIds = null,}) {
  return _then(_HomepageState(
productListStatus: null == productListStatus ? _self.productListStatus : productListStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,tagListLoadStatus: null == tagListLoadStatus ? _self.tagListLoadStatus : tagListLoadStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,bestSellStatus: null == bestSellStatus ? _self.bestSellStatus : bestSellStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,bestSell: null == bestSell ? _self._bestSell : bestSell // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,newArriveStatus: null == newArriveStatus ? _self.newArriveStatus : newArriveStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,newArrive: null == newArrive ? _self._newArrive : newArrive // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,bestSellerError: freezed == bestSellerError ? _self.bestSellerError : bestSellerError // ignore: cast_nullable_to_non_nullable
as String?,newArrivalError: freezed == newArrivalError ? _self.newArrivalError : newArrivalError // ignore: cast_nullable_to_non_nullable
as String?,productsError: freezed == productsError ? _self.productsError : productsError // ignore: cast_nullable_to_non_nullable
as String?,tagsError: freezed == tagsError ? _self.tagsError : tagsError // ignore: cast_nullable_to_non_nullable
as String?,tagsPage: null == tagsPage ? _self.tagsPage : tagsPage // ignore: cast_nullable_to_non_nullable
as int,tagsTotalPages: null == tagsTotalPages ? _self.tagsTotalPages : tagsTotalPages // ignore: cast_nullable_to_non_nullable
as int,tagsLoadMoreStatus: null == tagsLoadMoreStatus ? _self.tagsLoadMoreStatus : tagsLoadMoreStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,productsPage: null == productsPage ? _self.productsPage : productsPage // ignore: cast_nullable_to_non_nullable
as int,productsTotalPages: null == productsTotalPages ? _self.productsTotalPages : productsTotalPages // ignore: cast_nullable_to_non_nullable
as int,productsLoadMoreStatus: null == productsLoadMoreStatus ? _self.productsLoadMoreStatus : productsLoadMoreStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,selectedTagIds: null == selectedTagIds ? _self._selectedTagIds : selectedTagIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
