// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductState {

// @Default(false) bool isCreatingProduct,
// @Default(false) bool isLoadingFormData,
// @Default(false) bool hasLoadedFormData,
 ProductInfoLoadStatus get productLoadStatus; ProductSubmitStatus get submitStatus; FormLoadStatus get formLoadStatus; String? get errorMessage; String? get formDataErrorMessage; String? get productLoadErrorMessage; ProductResponse? get response; List<TagResponse> get tags; List<IngredientDto> get ingredients; List<BranchInfoResponse> get branches;
/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductStateCopyWith<ProductState> get copyWith => _$ProductStateCopyWithImpl<ProductState>(this as ProductState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductState&&(identical(other.productLoadStatus, productLoadStatus) || other.productLoadStatus == productLoadStatus)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.formLoadStatus, formLoadStatus) || other.formLoadStatus == formLoadStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.formDataErrorMessage, formDataErrorMessage) || other.formDataErrorMessage == formDataErrorMessage)&&(identical(other.productLoadErrorMessage, productLoadErrorMessage) || other.productLoadErrorMessage == productLoadErrorMessage)&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.ingredients, ingredients)&&const DeepCollectionEquality().equals(other.branches, branches));
}


@override
int get hashCode => Object.hash(runtimeType,productLoadStatus,submitStatus,formLoadStatus,errorMessage,formDataErrorMessage,productLoadErrorMessage,response,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(ingredients),const DeepCollectionEquality().hash(branches));

@override
String toString() {
  return 'ProductState(productLoadStatus: $productLoadStatus, submitStatus: $submitStatus, formLoadStatus: $formLoadStatus, errorMessage: $errorMessage, formDataErrorMessage: $formDataErrorMessage, productLoadErrorMessage: $productLoadErrorMessage, response: $response, tags: $tags, ingredients: $ingredients, branches: $branches)';
}


}

/// @nodoc
abstract mixin class $ProductStateCopyWith<$Res>  {
  factory $ProductStateCopyWith(ProductState value, $Res Function(ProductState) _then) = _$ProductStateCopyWithImpl;
@useResult
$Res call({
 ProductInfoLoadStatus productLoadStatus, ProductSubmitStatus submitStatus, FormLoadStatus formLoadStatus, String? errorMessage, String? formDataErrorMessage, String? productLoadErrorMessage, ProductResponse? response, List<TagResponse> tags, List<IngredientDto> ingredients, List<BranchInfoResponse> branches
});


$ProductResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$ProductStateCopyWithImpl<$Res>
    implements $ProductStateCopyWith<$Res> {
  _$ProductStateCopyWithImpl(this._self, this._then);

  final ProductState _self;
  final $Res Function(ProductState) _then;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productLoadStatus = null,Object? submitStatus = null,Object? formLoadStatus = null,Object? errorMessage = freezed,Object? formDataErrorMessage = freezed,Object? productLoadErrorMessage = freezed,Object? response = freezed,Object? tags = null,Object? ingredients = null,Object? branches = null,}) {
  return _then(_self.copyWith(
productLoadStatus: null == productLoadStatus ? _self.productLoadStatus : productLoadStatus // ignore: cast_nullable_to_non_nullable
as ProductInfoLoadStatus,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ProductSubmitStatus,formLoadStatus: null == formLoadStatus ? _self.formLoadStatus : formLoadStatus // ignore: cast_nullable_to_non_nullable
as FormLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,formDataErrorMessage: freezed == formDataErrorMessage ? _self.formDataErrorMessage : formDataErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,productLoadErrorMessage: freezed == productLoadErrorMessage ? _self.productLoadErrorMessage : productLoadErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as ProductResponse?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,
  ));
}
/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $ProductResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductState].
extension ProductStatePatterns on ProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductState value)  $default,){
final _that = this;
switch (_that) {
case _ProductState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductInfoLoadStatus productLoadStatus,  ProductSubmitStatus submitStatus,  FormLoadStatus formLoadStatus,  String? errorMessage,  String? formDataErrorMessage,  String? productLoadErrorMessage,  ProductResponse? response,  List<TagResponse> tags,  List<IngredientDto> ingredients,  List<BranchInfoResponse> branches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductState() when $default != null:
return $default(_that.productLoadStatus,_that.submitStatus,_that.formLoadStatus,_that.errorMessage,_that.formDataErrorMessage,_that.productLoadErrorMessage,_that.response,_that.tags,_that.ingredients,_that.branches);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductInfoLoadStatus productLoadStatus,  ProductSubmitStatus submitStatus,  FormLoadStatus formLoadStatus,  String? errorMessage,  String? formDataErrorMessage,  String? productLoadErrorMessage,  ProductResponse? response,  List<TagResponse> tags,  List<IngredientDto> ingredients,  List<BranchInfoResponse> branches)  $default,) {final _that = this;
switch (_that) {
case _ProductState():
return $default(_that.productLoadStatus,_that.submitStatus,_that.formLoadStatus,_that.errorMessage,_that.formDataErrorMessage,_that.productLoadErrorMessage,_that.response,_that.tags,_that.ingredients,_that.branches);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductInfoLoadStatus productLoadStatus,  ProductSubmitStatus submitStatus,  FormLoadStatus formLoadStatus,  String? errorMessage,  String? formDataErrorMessage,  String? productLoadErrorMessage,  ProductResponse? response,  List<TagResponse> tags,  List<IngredientDto> ingredients,  List<BranchInfoResponse> branches)?  $default,) {final _that = this;
switch (_that) {
case _ProductState() when $default != null:
return $default(_that.productLoadStatus,_that.submitStatus,_that.formLoadStatus,_that.errorMessage,_that.formDataErrorMessage,_that.productLoadErrorMessage,_that.response,_that.tags,_that.ingredients,_that.branches);case _:
  return null;

}
}

}

/// @nodoc


class _ProductState implements ProductState {
  const _ProductState({this.productLoadStatus = ProductInfoLoadStatus.initial, this.submitStatus = ProductSubmitStatus.idle, this.formLoadStatus = FormLoadStatus.initial, this.errorMessage, this.formDataErrorMessage, this.productLoadErrorMessage, this.response, final  List<TagResponse> tags = const [], final  List<IngredientDto> ingredients = const [], final  List<BranchInfoResponse> branches = const []}): _tags = tags,_ingredients = ingredients,_branches = branches;
  

// @Default(false) bool isCreatingProduct,
// @Default(false) bool isLoadingFormData,
// @Default(false) bool hasLoadedFormData,
@override@JsonKey() final  ProductInfoLoadStatus productLoadStatus;
@override@JsonKey() final  ProductSubmitStatus submitStatus;
@override@JsonKey() final  FormLoadStatus formLoadStatus;
@override final  String? errorMessage;
@override final  String? formDataErrorMessage;
@override final  String? productLoadErrorMessage;
@override final  ProductResponse? response;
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

 final  List<BranchInfoResponse> _branches;
@override@JsonKey() List<BranchInfoResponse> get branches {
  if (_branches is EqualUnmodifiableListView) return _branches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_branches);
}


/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductStateCopyWith<_ProductState> get copyWith => __$ProductStateCopyWithImpl<_ProductState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductState&&(identical(other.productLoadStatus, productLoadStatus) || other.productLoadStatus == productLoadStatus)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.formLoadStatus, formLoadStatus) || other.formLoadStatus == formLoadStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.formDataErrorMessage, formDataErrorMessage) || other.formDataErrorMessage == formDataErrorMessage)&&(identical(other.productLoadErrorMessage, productLoadErrorMessage) || other.productLoadErrorMessage == productLoadErrorMessage)&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients)&&const DeepCollectionEquality().equals(other._branches, _branches));
}


@override
int get hashCode => Object.hash(runtimeType,productLoadStatus,submitStatus,formLoadStatus,errorMessage,formDataErrorMessage,productLoadErrorMessage,response,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_ingredients),const DeepCollectionEquality().hash(_branches));

@override
String toString() {
  return 'ProductState(productLoadStatus: $productLoadStatus, submitStatus: $submitStatus, formLoadStatus: $formLoadStatus, errorMessage: $errorMessage, formDataErrorMessage: $formDataErrorMessage, productLoadErrorMessage: $productLoadErrorMessage, response: $response, tags: $tags, ingredients: $ingredients, branches: $branches)';
}


}

/// @nodoc
abstract mixin class _$ProductStateCopyWith<$Res> implements $ProductStateCopyWith<$Res> {
  factory _$ProductStateCopyWith(_ProductState value, $Res Function(_ProductState) _then) = __$ProductStateCopyWithImpl;
@override @useResult
$Res call({
 ProductInfoLoadStatus productLoadStatus, ProductSubmitStatus submitStatus, FormLoadStatus formLoadStatus, String? errorMessage, String? formDataErrorMessage, String? productLoadErrorMessage, ProductResponse? response, List<TagResponse> tags, List<IngredientDto> ingredients, List<BranchInfoResponse> branches
});


@override $ProductResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$ProductStateCopyWithImpl<$Res>
    implements _$ProductStateCopyWith<$Res> {
  __$ProductStateCopyWithImpl(this._self, this._then);

  final _ProductState _self;
  final $Res Function(_ProductState) _then;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productLoadStatus = null,Object? submitStatus = null,Object? formLoadStatus = null,Object? errorMessage = freezed,Object? formDataErrorMessage = freezed,Object? productLoadErrorMessage = freezed,Object? response = freezed,Object? tags = null,Object? ingredients = null,Object? branches = null,}) {
  return _then(_ProductState(
productLoadStatus: null == productLoadStatus ? _self.productLoadStatus : productLoadStatus // ignore: cast_nullable_to_non_nullable
as ProductInfoLoadStatus,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ProductSubmitStatus,formLoadStatus: null == formLoadStatus ? _self.formLoadStatus : formLoadStatus // ignore: cast_nullable_to_non_nullable
as FormLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,formDataErrorMessage: freezed == formDataErrorMessage ? _self.formDataErrorMessage : formDataErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,productLoadErrorMessage: freezed == productLoadErrorMessage ? _self.productLoadErrorMessage : productLoadErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as ProductResponse?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,branches: null == branches ? _self._branches : branches // ignore: cast_nullable_to_non_nullable
as List<BranchInfoResponse>,
  ));
}

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $ProductResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
