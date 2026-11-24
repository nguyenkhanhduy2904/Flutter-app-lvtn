// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_submit_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductSubmitFormState {

 ProductSubmitStatus get submitStatus; String? get submitError; ProductInfoLoadStatus get infoStatus; String? get infoError; ProductFormLoadStatus get formStatus; String? get formError; List<TagResponse> get tags; List<IngredientDto> get ingredients; ProductResponse? get product;
/// Create a copy of ProductSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSubmitFormStateCopyWith<ProductSubmitFormState> get copyWith => _$ProductSubmitFormStateCopyWithImpl<ProductSubmitFormState>(this as ProductSubmitFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSubmitFormState&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.submitError, submitError) || other.submitError == submitError)&&(identical(other.infoStatus, infoStatus) || other.infoStatus == infoStatus)&&(identical(other.infoError, infoError) || other.infoError == infoError)&&(identical(other.formStatus, formStatus) || other.formStatus == formStatus)&&(identical(other.formError, formError) || other.formError == formError)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.ingredients, ingredients)&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,submitStatus,submitError,infoStatus,infoError,formStatus,formError,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(ingredients),product);

@override
String toString() {
  return 'ProductSubmitFormState(submitStatus: $submitStatus, submitError: $submitError, infoStatus: $infoStatus, infoError: $infoError, formStatus: $formStatus, formError: $formError, tags: $tags, ingredients: $ingredients, product: $product)';
}


}

/// @nodoc
abstract mixin class $ProductSubmitFormStateCopyWith<$Res>  {
  factory $ProductSubmitFormStateCopyWith(ProductSubmitFormState value, $Res Function(ProductSubmitFormState) _then) = _$ProductSubmitFormStateCopyWithImpl;
@useResult
$Res call({
 ProductSubmitStatus submitStatus, String? submitError, ProductInfoLoadStatus infoStatus, String? infoError, ProductFormLoadStatus formStatus, String? formError, List<TagResponse> tags, List<IngredientDto> ingredients, ProductResponse? product
});


$ProductResponseCopyWith<$Res>? get product;

}
/// @nodoc
class _$ProductSubmitFormStateCopyWithImpl<$Res>
    implements $ProductSubmitFormStateCopyWith<$Res> {
  _$ProductSubmitFormStateCopyWithImpl(this._self, this._then);

  final ProductSubmitFormState _self;
  final $Res Function(ProductSubmitFormState) _then;

/// Create a copy of ProductSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? submitStatus = null,Object? submitError = freezed,Object? infoStatus = null,Object? infoError = freezed,Object? formStatus = null,Object? formError = freezed,Object? tags = null,Object? ingredients = null,Object? product = freezed,}) {
  return _then(_self.copyWith(
submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ProductSubmitStatus,submitError: freezed == submitError ? _self.submitError : submitError // ignore: cast_nullable_to_non_nullable
as String?,infoStatus: null == infoStatus ? _self.infoStatus : infoStatus // ignore: cast_nullable_to_non_nullable
as ProductInfoLoadStatus,infoError: freezed == infoError ? _self.infoError : infoError // ignore: cast_nullable_to_non_nullable
as String?,formStatus: null == formStatus ? _self.formStatus : formStatus // ignore: cast_nullable_to_non_nullable
as ProductFormLoadStatus,formError: freezed == formError ? _self.formError : formError // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductResponse?,
  ));
}
/// Create a copy of ProductSubmitFormState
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


/// Adds pattern-matching-related methods to [ProductSubmitFormState].
extension ProductSubmitFormStatePatterns on ProductSubmitFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSubmitFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSubmitFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSubmitFormState value)  $default,){
final _that = this;
switch (_that) {
case _ProductSubmitFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSubmitFormState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSubmitFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductSubmitStatus submitStatus,  String? submitError,  ProductInfoLoadStatus infoStatus,  String? infoError,  ProductFormLoadStatus formStatus,  String? formError,  List<TagResponse> tags,  List<IngredientDto> ingredients,  ProductResponse? product)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSubmitFormState() when $default != null:
return $default(_that.submitStatus,_that.submitError,_that.infoStatus,_that.infoError,_that.formStatus,_that.formError,_that.tags,_that.ingredients,_that.product);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductSubmitStatus submitStatus,  String? submitError,  ProductInfoLoadStatus infoStatus,  String? infoError,  ProductFormLoadStatus formStatus,  String? formError,  List<TagResponse> tags,  List<IngredientDto> ingredients,  ProductResponse? product)  $default,) {final _that = this;
switch (_that) {
case _ProductSubmitFormState():
return $default(_that.submitStatus,_that.submitError,_that.infoStatus,_that.infoError,_that.formStatus,_that.formError,_that.tags,_that.ingredients,_that.product);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductSubmitStatus submitStatus,  String? submitError,  ProductInfoLoadStatus infoStatus,  String? infoError,  ProductFormLoadStatus formStatus,  String? formError,  List<TagResponse> tags,  List<IngredientDto> ingredients,  ProductResponse? product)?  $default,) {final _that = this;
switch (_that) {
case _ProductSubmitFormState() when $default != null:
return $default(_that.submitStatus,_that.submitError,_that.infoStatus,_that.infoError,_that.formStatus,_that.formError,_that.tags,_that.ingredients,_that.product);case _:
  return null;

}
}

}

/// @nodoc


class _ProductSubmitFormState implements ProductSubmitFormState {
  const _ProductSubmitFormState({this.submitStatus = ProductSubmitStatus.idle, this.submitError, this.infoStatus = ProductInfoLoadStatus.initial, this.infoError, this.formStatus = ProductFormLoadStatus.initial, this.formError, final  List<TagResponse> tags = const [], final  List<IngredientDto> ingredients = const [], this.product}): _tags = tags,_ingredients = ingredients;
  

@override@JsonKey() final  ProductSubmitStatus submitStatus;
@override final  String? submitError;
@override@JsonKey() final  ProductInfoLoadStatus infoStatus;
@override final  String? infoError;
@override@JsonKey() final  ProductFormLoadStatus formStatus;
@override final  String? formError;
 final  List<TagResponse> _tags;
@override@JsonKey() List<TagResponse> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<IngredientDto> _ingredients;
@override@JsonKey() List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

@override final  ProductResponse? product;

/// Create a copy of ProductSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSubmitFormStateCopyWith<_ProductSubmitFormState> get copyWith => __$ProductSubmitFormStateCopyWithImpl<_ProductSubmitFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSubmitFormState&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.submitError, submitError) || other.submitError == submitError)&&(identical(other.infoStatus, infoStatus) || other.infoStatus == infoStatus)&&(identical(other.infoError, infoError) || other.infoError == infoError)&&(identical(other.formStatus, formStatus) || other.formStatus == formStatus)&&(identical(other.formError, formError) || other.formError == formError)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients)&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,submitStatus,submitError,infoStatus,infoError,formStatus,formError,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_ingredients),product);

@override
String toString() {
  return 'ProductSubmitFormState(submitStatus: $submitStatus, submitError: $submitError, infoStatus: $infoStatus, infoError: $infoError, formStatus: $formStatus, formError: $formError, tags: $tags, ingredients: $ingredients, product: $product)';
}


}

/// @nodoc
abstract mixin class _$ProductSubmitFormStateCopyWith<$Res> implements $ProductSubmitFormStateCopyWith<$Res> {
  factory _$ProductSubmitFormStateCopyWith(_ProductSubmitFormState value, $Res Function(_ProductSubmitFormState) _then) = __$ProductSubmitFormStateCopyWithImpl;
@override @useResult
$Res call({
 ProductSubmitStatus submitStatus, String? submitError, ProductInfoLoadStatus infoStatus, String? infoError, ProductFormLoadStatus formStatus, String? formError, List<TagResponse> tags, List<IngredientDto> ingredients, ProductResponse? product
});


@override $ProductResponseCopyWith<$Res>? get product;

}
/// @nodoc
class __$ProductSubmitFormStateCopyWithImpl<$Res>
    implements _$ProductSubmitFormStateCopyWith<$Res> {
  __$ProductSubmitFormStateCopyWithImpl(this._self, this._then);

  final _ProductSubmitFormState _self;
  final $Res Function(_ProductSubmitFormState) _then;

/// Create a copy of ProductSubmitFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? submitStatus = null,Object? submitError = freezed,Object? infoStatus = null,Object? infoError = freezed,Object? formStatus = null,Object? formError = freezed,Object? tags = null,Object? ingredients = null,Object? product = freezed,}) {
  return _then(_ProductSubmitFormState(
submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ProductSubmitStatus,submitError: freezed == submitError ? _self.submitError : submitError // ignore: cast_nullable_to_non_nullable
as String?,infoStatus: null == infoStatus ? _self.infoStatus : infoStatus // ignore: cast_nullable_to_non_nullable
as ProductInfoLoadStatus,infoError: freezed == infoError ? _self.infoError : infoError // ignore: cast_nullable_to_non_nullable
as String?,formStatus: null == formStatus ? _self.formStatus : formStatus // ignore: cast_nullable_to_non_nullable
as ProductFormLoadStatus,formError: freezed == formError ? _self.formError : formError // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductResponse?,
  ));
}

/// Create a copy of ProductSubmitFormState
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
