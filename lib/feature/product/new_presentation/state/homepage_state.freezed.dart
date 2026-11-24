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

 ProductListLoadStatus get productListStatus; TagListLoadStatus get tagListLoadStatus; List<ProductSummaryResponse> get products; List<TagResponse> get tags; String? get productsError; String? get tagsError;
/// Create a copy of HomepageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomepageStateCopyWith<HomepageState> get copyWith => _$HomepageStateCopyWithImpl<HomepageState>(this as HomepageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomepageState&&(identical(other.productListStatus, productListStatus) || other.productListStatus == productListStatus)&&(identical(other.tagListLoadStatus, tagListLoadStatus) || other.tagListLoadStatus == tagListLoadStatus)&&const DeepCollectionEquality().equals(other.products, products)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.productsError, productsError) || other.productsError == productsError)&&(identical(other.tagsError, tagsError) || other.tagsError == tagsError));
}


@override
int get hashCode => Object.hash(runtimeType,productListStatus,tagListLoadStatus,const DeepCollectionEquality().hash(products),const DeepCollectionEquality().hash(tags),productsError,tagsError);

@override
String toString() {
  return 'HomepageState(productListStatus: $productListStatus, tagListLoadStatus: $tagListLoadStatus, products: $products, tags: $tags, productsError: $productsError, tagsError: $tagsError)';
}


}

/// @nodoc
abstract mixin class $HomepageStateCopyWith<$Res>  {
  factory $HomepageStateCopyWith(HomepageState value, $Res Function(HomepageState) _then) = _$HomepageStateCopyWithImpl;
@useResult
$Res call({
 ProductListLoadStatus productListStatus, TagListLoadStatus tagListLoadStatus, List<ProductSummaryResponse> products, List<TagResponse> tags, String? productsError, String? tagsError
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
@pragma('vm:prefer-inline') @override $Res call({Object? productListStatus = null,Object? tagListLoadStatus = null,Object? products = null,Object? tags = null,Object? productsError = freezed,Object? tagsError = freezed,}) {
  return _then(_self.copyWith(
productListStatus: null == productListStatus ? _self.productListStatus : productListStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,tagListLoadStatus: null == tagListLoadStatus ? _self.tagListLoadStatus : tagListLoadStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,productsError: freezed == productsError ? _self.productsError : productsError // ignore: cast_nullable_to_non_nullable
as String?,tagsError: freezed == tagsError ? _self.tagsError : tagsError // ignore: cast_nullable_to_non_nullable
as String?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductListLoadStatus productListStatus,  TagListLoadStatus tagListLoadStatus,  List<ProductSummaryResponse> products,  List<TagResponse> tags,  String? productsError,  String? tagsError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomepageState() when $default != null:
return $default(_that.productListStatus,_that.tagListLoadStatus,_that.products,_that.tags,_that.productsError,_that.tagsError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductListLoadStatus productListStatus,  TagListLoadStatus tagListLoadStatus,  List<ProductSummaryResponse> products,  List<TagResponse> tags,  String? productsError,  String? tagsError)  $default,) {final _that = this;
switch (_that) {
case _HomepageState():
return $default(_that.productListStatus,_that.tagListLoadStatus,_that.products,_that.tags,_that.productsError,_that.tagsError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductListLoadStatus productListStatus,  TagListLoadStatus tagListLoadStatus,  List<ProductSummaryResponse> products,  List<TagResponse> tags,  String? productsError,  String? tagsError)?  $default,) {final _that = this;
switch (_that) {
case _HomepageState() when $default != null:
return $default(_that.productListStatus,_that.tagListLoadStatus,_that.products,_that.tags,_that.productsError,_that.tagsError);case _:
  return null;

}
}

}

/// @nodoc


class _HomepageState implements HomepageState {
  const _HomepageState({this.productListStatus = ProductListLoadStatus.initial, this.tagListLoadStatus = TagListLoadStatus.initial, final  List<ProductSummaryResponse> products = const [], final  List<TagResponse> tags = const [], this.productsError, this.tagsError}): _products = products,_tags = tags;
  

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

@override final  String? productsError;
@override final  String? tagsError;

/// Create a copy of HomepageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomepageStateCopyWith<_HomepageState> get copyWith => __$HomepageStateCopyWithImpl<_HomepageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomepageState&&(identical(other.productListStatus, productListStatus) || other.productListStatus == productListStatus)&&(identical(other.tagListLoadStatus, tagListLoadStatus) || other.tagListLoadStatus == tagListLoadStatus)&&const DeepCollectionEquality().equals(other._products, _products)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.productsError, productsError) || other.productsError == productsError)&&(identical(other.tagsError, tagsError) || other.tagsError == tagsError));
}


@override
int get hashCode => Object.hash(runtimeType,productListStatus,tagListLoadStatus,const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_tags),productsError,tagsError);

@override
String toString() {
  return 'HomepageState(productListStatus: $productListStatus, tagListLoadStatus: $tagListLoadStatus, products: $products, tags: $tags, productsError: $productsError, tagsError: $tagsError)';
}


}

/// @nodoc
abstract mixin class _$HomepageStateCopyWith<$Res> implements $HomepageStateCopyWith<$Res> {
  factory _$HomepageStateCopyWith(_HomepageState value, $Res Function(_HomepageState) _then) = __$HomepageStateCopyWithImpl;
@override @useResult
$Res call({
 ProductListLoadStatus productListStatus, TagListLoadStatus tagListLoadStatus, List<ProductSummaryResponse> products, List<TagResponse> tags, String? productsError, String? tagsError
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
@override @pragma('vm:prefer-inline') $Res call({Object? productListStatus = null,Object? tagListLoadStatus = null,Object? products = null,Object? tags = null,Object? productsError = freezed,Object? tagsError = freezed,}) {
  return _then(_HomepageState(
productListStatus: null == productListStatus ? _self.productListStatus : productListStatus // ignore: cast_nullable_to_non_nullable
as ProductListLoadStatus,tagListLoadStatus: null == tagListLoadStatus ? _self.tagListLoadStatus : tagListLoadStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,productsError: freezed == productsError ? _self.productsError : productsError // ignore: cast_nullable_to_non_nullable
as String?,tagsError: freezed == tagsError ? _self.tagsError : tagsError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
