// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_create_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductCreateState {

 ProductCreateStep get step; List<TagResponse> get tags; List<IngredientDto> get ingredients; ProductFormLoadStatus get formStatus; String? get error; ProductSubmitStatus get submitStatus; ProductDraft get draft; CreateProductResponse? get response;
/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCreateStateCopyWith<ProductCreateState> get copyWith => _$ProductCreateStateCopyWithImpl<ProductCreateState>(this as ProductCreateState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCreateState&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.ingredients, ingredients)&&(identical(other.formStatus, formStatus) || other.formStatus == formStatus)&&(identical(other.error, error) || other.error == error)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,step,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(ingredients),formStatus,error,submitStatus,draft,response);

@override
String toString() {
  return 'ProductCreateState(step: $step, tags: $tags, ingredients: $ingredients, formStatus: $formStatus, error: $error, submitStatus: $submitStatus, draft: $draft, response: $response)';
}


}

/// @nodoc
abstract mixin class $ProductCreateStateCopyWith<$Res>  {
  factory $ProductCreateStateCopyWith(ProductCreateState value, $Res Function(ProductCreateState) _then) = _$ProductCreateStateCopyWithImpl;
@useResult
$Res call({
 ProductCreateStep step, List<TagResponse> tags, List<IngredientDto> ingredients, ProductFormLoadStatus formStatus, String? error, ProductSubmitStatus submitStatus, ProductDraft draft, CreateProductResponse? response
});


$ProductDraftCopyWith<$Res> get draft;$CreateProductResponseCopyWith<$Res>? get response;

}
/// @nodoc
class _$ProductCreateStateCopyWithImpl<$Res>
    implements $ProductCreateStateCopyWith<$Res> {
  _$ProductCreateStateCopyWithImpl(this._self, this._then);

  final ProductCreateState _self;
  final $Res Function(ProductCreateState) _then;

/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? tags = null,Object? ingredients = null,Object? formStatus = null,Object? error = freezed,Object? submitStatus = null,Object? draft = null,Object? response = freezed,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ProductCreateStep,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,formStatus: null == formStatus ? _self.formStatus : formStatus // ignore: cast_nullable_to_non_nullable
as ProductFormLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ProductSubmitStatus,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as ProductDraft,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateProductResponse?,
  ));
}
/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDraftCopyWith<$Res> get draft {
  
  return $ProductDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateProductResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $CreateProductResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductCreateState].
extension ProductCreateStatePatterns on ProductCreateState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCreateState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCreateState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCreateState value)  $default,){
final _that = this;
switch (_that) {
case _ProductCreateState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCreateState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCreateState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductCreateStep step,  List<TagResponse> tags,  List<IngredientDto> ingredients,  ProductFormLoadStatus formStatus,  String? error,  ProductSubmitStatus submitStatus,  ProductDraft draft,  CreateProductResponse? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCreateState() when $default != null:
return $default(_that.step,_that.tags,_that.ingredients,_that.formStatus,_that.error,_that.submitStatus,_that.draft,_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductCreateStep step,  List<TagResponse> tags,  List<IngredientDto> ingredients,  ProductFormLoadStatus formStatus,  String? error,  ProductSubmitStatus submitStatus,  ProductDraft draft,  CreateProductResponse? response)  $default,) {final _that = this;
switch (_that) {
case _ProductCreateState():
return $default(_that.step,_that.tags,_that.ingredients,_that.formStatus,_that.error,_that.submitStatus,_that.draft,_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductCreateStep step,  List<TagResponse> tags,  List<IngredientDto> ingredients,  ProductFormLoadStatus formStatus,  String? error,  ProductSubmitStatus submitStatus,  ProductDraft draft,  CreateProductResponse? response)?  $default,) {final _that = this;
switch (_that) {
case _ProductCreateState() when $default != null:
return $default(_that.step,_that.tags,_that.ingredients,_that.formStatus,_that.error,_that.submitStatus,_that.draft,_that.response);case _:
  return null;

}
}

}

/// @nodoc


class _ProductCreateState implements ProductCreateState {
  const _ProductCreateState({this.step = ProductCreateStep.basics, final  List<TagResponse> tags = const [], final  List<IngredientDto> ingredients = const [], this.formStatus = ProductFormLoadStatus.initial, this.error, this.submitStatus = ProductSubmitStatus.idle, this.draft = const ProductDraft(), this.response}): _tags = tags,_ingredients = ingredients;
  

@override@JsonKey() final  ProductCreateStep step;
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

@override@JsonKey() final  ProductFormLoadStatus formStatus;
@override final  String? error;
@override@JsonKey() final  ProductSubmitStatus submitStatus;
@override@JsonKey() final  ProductDraft draft;
@override final  CreateProductResponse? response;

/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCreateStateCopyWith<_ProductCreateState> get copyWith => __$ProductCreateStateCopyWithImpl<_ProductCreateState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCreateState&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients)&&(identical(other.formStatus, formStatus) || other.formStatus == formStatus)&&(identical(other.error, error) || other.error == error)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,step,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_ingredients),formStatus,error,submitStatus,draft,response);

@override
String toString() {
  return 'ProductCreateState(step: $step, tags: $tags, ingredients: $ingredients, formStatus: $formStatus, error: $error, submitStatus: $submitStatus, draft: $draft, response: $response)';
}


}

/// @nodoc
abstract mixin class _$ProductCreateStateCopyWith<$Res> implements $ProductCreateStateCopyWith<$Res> {
  factory _$ProductCreateStateCopyWith(_ProductCreateState value, $Res Function(_ProductCreateState) _then) = __$ProductCreateStateCopyWithImpl;
@override @useResult
$Res call({
 ProductCreateStep step, List<TagResponse> tags, List<IngredientDto> ingredients, ProductFormLoadStatus formStatus, String? error, ProductSubmitStatus submitStatus, ProductDraft draft, CreateProductResponse? response
});


@override $ProductDraftCopyWith<$Res> get draft;@override $CreateProductResponseCopyWith<$Res>? get response;

}
/// @nodoc
class __$ProductCreateStateCopyWithImpl<$Res>
    implements _$ProductCreateStateCopyWith<$Res> {
  __$ProductCreateStateCopyWithImpl(this._self, this._then);

  final _ProductCreateState _self;
  final $Res Function(_ProductCreateState) _then;

/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? tags = null,Object? ingredients = null,Object? formStatus = null,Object? error = freezed,Object? submitStatus = null,Object? draft = null,Object? response = freezed,}) {
  return _then(_ProductCreateState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ProductCreateStep,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,formStatus: null == formStatus ? _self.formStatus : formStatus // ignore: cast_nullable_to_non_nullable
as ProductFormLoadStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ProductSubmitStatus,draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as ProductDraft,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateProductResponse?,
  ));
}

/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDraftCopyWith<$Res> get draft {
  
  return $ProductDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}/// Create a copy of ProductCreateState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateProductResponseCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $CreateProductResponseCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}

// dart format on
