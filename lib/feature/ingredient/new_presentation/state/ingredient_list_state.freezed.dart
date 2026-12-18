// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IngredientListState {

 IngredientListLoadStatus get status; String? get errorMessage; List<IngredientDto> get ingredients; int get page; int get pageSize; int get totalPage; int get totalItems; String? get searchName;
/// Create a copy of IngredientListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientListStateCopyWith<IngredientListState> get copyWith => _$IngredientListStateCopyWithImpl<IngredientListState>(this as IngredientListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientListState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.ingredients, ingredients)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.searchName, searchName) || other.searchName == searchName));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,const DeepCollectionEquality().hash(ingredients),page,pageSize,totalPage,totalItems,searchName);

@override
String toString() {
  return 'IngredientListState(status: $status, errorMessage: $errorMessage, ingredients: $ingredients, page: $page, pageSize: $pageSize, totalPage: $totalPage, totalItems: $totalItems, searchName: $searchName)';
}


}

/// @nodoc
abstract mixin class $IngredientListStateCopyWith<$Res>  {
  factory $IngredientListStateCopyWith(IngredientListState value, $Res Function(IngredientListState) _then) = _$IngredientListStateCopyWithImpl;
@useResult
$Res call({
 IngredientListLoadStatus status, String? errorMessage, List<IngredientDto> ingredients, int page, int pageSize, int totalPage, int totalItems, String? searchName
});




}
/// @nodoc
class _$IngredientListStateCopyWithImpl<$Res>
    implements $IngredientListStateCopyWith<$Res> {
  _$IngredientListStateCopyWithImpl(this._self, this._then);

  final IngredientListState _self;
  final $Res Function(IngredientListState) _then;

/// Create a copy of IngredientListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? ingredients = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,Object? totalItems = null,Object? searchName = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IngredientListState].
extension IngredientListStatePatterns on IngredientListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientListState value)  $default,){
final _that = this;
switch (_that) {
case _IngredientListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientListState value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientListLoadStatus status,  String? errorMessage,  List<IngredientDto> ingredients,  int page,  int pageSize,  int totalPage,  int totalItems,  String? searchName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientListState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.ingredients,_that.page,_that.pageSize,_that.totalPage,_that.totalItems,_that.searchName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientListLoadStatus status,  String? errorMessage,  List<IngredientDto> ingredients,  int page,  int pageSize,  int totalPage,  int totalItems,  String? searchName)  $default,) {final _that = this;
switch (_that) {
case _IngredientListState():
return $default(_that.status,_that.errorMessage,_that.ingredients,_that.page,_that.pageSize,_that.totalPage,_that.totalItems,_that.searchName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientListLoadStatus status,  String? errorMessage,  List<IngredientDto> ingredients,  int page,  int pageSize,  int totalPage,  int totalItems,  String? searchName)?  $default,) {final _that = this;
switch (_that) {
case _IngredientListState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.ingredients,_that.page,_that.pageSize,_that.totalPage,_that.totalItems,_that.searchName);case _:
  return null;

}
}

}

/// @nodoc


class _IngredientListState implements IngredientListState {
  const _IngredientListState({this.status = IngredientListLoadStatus.initial, this.errorMessage, final  List<IngredientDto> ingredients = const [], this.page = 1, this.pageSize = 20, this.totalPage = 1, this.totalItems = 0, this.searchName}): _ingredients = ingredients;
  

@override@JsonKey() final  IngredientListLoadStatus status;
@override final  String? errorMessage;
 final  List<IngredientDto> _ingredients;
@override@JsonKey() List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPage;
@override@JsonKey() final  int totalItems;
@override final  String? searchName;

/// Create a copy of IngredientListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientListStateCopyWith<_IngredientListState> get copyWith => __$IngredientListStateCopyWithImpl<_IngredientListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientListState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.searchName, searchName) || other.searchName == searchName));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,const DeepCollectionEquality().hash(_ingredients),page,pageSize,totalPage,totalItems,searchName);

@override
String toString() {
  return 'IngredientListState(status: $status, errorMessage: $errorMessage, ingredients: $ingredients, page: $page, pageSize: $pageSize, totalPage: $totalPage, totalItems: $totalItems, searchName: $searchName)';
}


}

/// @nodoc
abstract mixin class _$IngredientListStateCopyWith<$Res> implements $IngredientListStateCopyWith<$Res> {
  factory _$IngredientListStateCopyWith(_IngredientListState value, $Res Function(_IngredientListState) _then) = __$IngredientListStateCopyWithImpl;
@override @useResult
$Res call({
 IngredientListLoadStatus status, String? errorMessage, List<IngredientDto> ingredients, int page, int pageSize, int totalPage, int totalItems, String? searchName
});




}
/// @nodoc
class __$IngredientListStateCopyWithImpl<$Res>
    implements _$IngredientListStateCopyWith<$Res> {
  __$IngredientListStateCopyWithImpl(this._self, this._then);

  final _IngredientListState _self;
  final $Res Function(_IngredientListState) _then;

/// Create a copy of IngredientListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? ingredients = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,Object? totalItems = null,Object? searchName = freezed,}) {
  return _then(_IngredientListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
