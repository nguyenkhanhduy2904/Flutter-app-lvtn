// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductDetailState {

 ProductInfoLoadStatus get status; String? get errorMessage; ProductResponse? get product; TagListLoadStatus get tagStatus; List<TagResponse> get tags; IngredientListLoadStatus get ingredientStatus; List<IngredientDto> get ingredients;
/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailStateCopyWith<ProductDetailState> get copyWith => _$ProductDetailStateCopyWithImpl<ProductDetailState>(this as ProductDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.product, product) || other.product == product)&&(identical(other.tagStatus, tagStatus) || other.tagStatus == tagStatus)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.ingredientStatus, ingredientStatus) || other.ingredientStatus == ingredientStatus)&&const DeepCollectionEquality().equals(other.ingredients, ingredients));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,product,tagStatus,const DeepCollectionEquality().hash(tags),ingredientStatus,const DeepCollectionEquality().hash(ingredients));

@override
String toString() {
  return 'ProductDetailState(status: $status, errorMessage: $errorMessage, product: $product, tagStatus: $tagStatus, tags: $tags, ingredientStatus: $ingredientStatus, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class $ProductDetailStateCopyWith<$Res>  {
  factory $ProductDetailStateCopyWith(ProductDetailState value, $Res Function(ProductDetailState) _then) = _$ProductDetailStateCopyWithImpl;
@useResult
$Res call({
 ProductInfoLoadStatus status, String? errorMessage, ProductResponse? product, TagListLoadStatus tagStatus, List<TagResponse> tags, IngredientListLoadStatus ingredientStatus, List<IngredientDto> ingredients
});


$ProductResponseCopyWith<$Res>? get product;

}
/// @nodoc
class _$ProductDetailStateCopyWithImpl<$Res>
    implements $ProductDetailStateCopyWith<$Res> {
  _$ProductDetailStateCopyWithImpl(this._self, this._then);

  final ProductDetailState _self;
  final $Res Function(ProductDetailState) _then;

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? product = freezed,Object? tagStatus = null,Object? tags = null,Object? ingredientStatus = null,Object? ingredients = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductInfoLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductResponse?,tagStatus: null == tagStatus ? _self.tagStatus : tagStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredientStatus: null == ingredientStatus ? _self.ingredientStatus : ingredientStatus // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,
  ));
}
/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductResponseCopyWith<$Res>? get product {
    if (_self.product == null) {
    return null;
  }

  return $ProductResponseCopyWith<$Res>(_self.product!, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetailState].
extension ProductDetailStatePatterns on ProductDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailState value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductInfoLoadStatus status,  String? errorMessage,  ProductResponse? product,  TagListLoadStatus tagStatus,  List<TagResponse> tags,  IngredientListLoadStatus ingredientStatus,  List<IngredientDto> ingredients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.product,_that.tagStatus,_that.tags,_that.ingredientStatus,_that.ingredients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductInfoLoadStatus status,  String? errorMessage,  ProductResponse? product,  TagListLoadStatus tagStatus,  List<TagResponse> tags,  IngredientListLoadStatus ingredientStatus,  List<IngredientDto> ingredients)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailState():
return $default(_that.status,_that.errorMessage,_that.product,_that.tagStatus,_that.tags,_that.ingredientStatus,_that.ingredients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductInfoLoadStatus status,  String? errorMessage,  ProductResponse? product,  TagListLoadStatus tagStatus,  List<TagResponse> tags,  IngredientListLoadStatus ingredientStatus,  List<IngredientDto> ingredients)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.product,_that.tagStatus,_that.tags,_that.ingredientStatus,_that.ingredients);case _:
  return null;

}
}

}

/// @nodoc


class _ProductDetailState implements ProductDetailState {
  const _ProductDetailState({this.status = ProductInfoLoadStatus.initial, this.errorMessage, this.product, this.tagStatus = TagListLoadStatus.initial, final  List<TagResponse> tags = const [], this.ingredientStatus = IngredientListLoadStatus.initial, final  List<IngredientDto> ingredients = const []}): _tags = tags,_ingredients = ingredients;
  

@override@JsonKey() final  ProductInfoLoadStatus status;
@override final  String? errorMessage;
@override final  ProductResponse? product;
@override@JsonKey() final  TagListLoadStatus tagStatus;
 final  List<TagResponse> _tags;
@override@JsonKey() List<TagResponse> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  IngredientListLoadStatus ingredientStatus;
 final  List<IngredientDto> _ingredients;
@override@JsonKey() List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}


/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailStateCopyWith<_ProductDetailState> get copyWith => __$ProductDetailStateCopyWithImpl<_ProductDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.product, product) || other.product == product)&&(identical(other.tagStatus, tagStatus) || other.tagStatus == tagStatus)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.ingredientStatus, ingredientStatus) || other.ingredientStatus == ingredientStatus)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,product,tagStatus,const DeepCollectionEquality().hash(_tags),ingredientStatus,const DeepCollectionEquality().hash(_ingredients));

@override
String toString() {
  return 'ProductDetailState(status: $status, errorMessage: $errorMessage, product: $product, tagStatus: $tagStatus, tags: $tags, ingredientStatus: $ingredientStatus, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailStateCopyWith<$Res> implements $ProductDetailStateCopyWith<$Res> {
  factory _$ProductDetailStateCopyWith(_ProductDetailState value, $Res Function(_ProductDetailState) _then) = __$ProductDetailStateCopyWithImpl;
@override @useResult
$Res call({
 ProductInfoLoadStatus status, String? errorMessage, ProductResponse? product, TagListLoadStatus tagStatus, List<TagResponse> tags, IngredientListLoadStatus ingredientStatus, List<IngredientDto> ingredients
});


@override $ProductResponseCopyWith<$Res>? get product;

}
/// @nodoc
class __$ProductDetailStateCopyWithImpl<$Res>
    implements _$ProductDetailStateCopyWith<$Res> {
  __$ProductDetailStateCopyWithImpl(this._self, this._then);

  final _ProductDetailState _self;
  final $Res Function(_ProductDetailState) _then;

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? product = freezed,Object? tagStatus = null,Object? tags = null,Object? ingredientStatus = null,Object? ingredients = null,}) {
  return _then(_ProductDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductInfoLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductResponse?,tagStatus: null == tagStatus ? _self.tagStatus : tagStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredientStatus: null == ingredientStatus ? _self.ingredientStatus : ingredientStatus // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,
  ));
}

/// Create a copy of ProductDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductResponseCopyWith<$Res>? get product {
    if (_self.product == null) {
    return null;
  }

  return $ProductResponseCopyWith<$Res>(_self.product!, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

// dart format on
