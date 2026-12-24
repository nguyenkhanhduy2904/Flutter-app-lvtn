// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_picker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IngredientPickerState {

 IngredientListLoadStatus get status;// separate from status, so loading more doesn't hide the current list
 IngredientListLoadStatus get loadMoreStatus; List<IngredientDto> get ingredients; int get page; int get totalPage; String? get searchName;
/// Create a copy of IngredientPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientPickerStateCopyWith<IngredientPickerState> get copyWith => _$IngredientPickerStateCopyWithImpl<IngredientPickerState>(this as IngredientPickerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientPickerState&&(identical(other.status, status) || other.status == status)&&(identical(other.loadMoreStatus, loadMoreStatus) || other.loadMoreStatus == loadMoreStatus)&&const DeepCollectionEquality().equals(other.ingredients, ingredients)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.searchName, searchName) || other.searchName == searchName));
}


@override
int get hashCode => Object.hash(runtimeType,status,loadMoreStatus,const DeepCollectionEquality().hash(ingredients),page,totalPage,searchName);

@override
String toString() {
  return 'IngredientPickerState(status: $status, loadMoreStatus: $loadMoreStatus, ingredients: $ingredients, page: $page, totalPage: $totalPage, searchName: $searchName)';
}


}

/// @nodoc
abstract mixin class $IngredientPickerStateCopyWith<$Res>  {
  factory $IngredientPickerStateCopyWith(IngredientPickerState value, $Res Function(IngredientPickerState) _then) = _$IngredientPickerStateCopyWithImpl;
@useResult
$Res call({
 IngredientListLoadStatus status, IngredientListLoadStatus loadMoreStatus, List<IngredientDto> ingredients, int page, int totalPage, String? searchName
});




}
/// @nodoc
class _$IngredientPickerStateCopyWithImpl<$Res>
    implements $IngredientPickerStateCopyWith<$Res> {
  _$IngredientPickerStateCopyWithImpl(this._self, this._then);

  final IngredientPickerState _self;
  final $Res Function(IngredientPickerState) _then;

/// Create a copy of IngredientPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? loadMoreStatus = null,Object? ingredients = null,Object? page = null,Object? totalPage = null,Object? searchName = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,loadMoreStatus: null == loadMoreStatus ? _self.loadMoreStatus : loadMoreStatus // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IngredientPickerState].
extension IngredientPickerStatePatterns on IngredientPickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientPickerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientPickerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientPickerState value)  $default,){
final _that = this;
switch (_that) {
case _IngredientPickerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientPickerState value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientPickerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientListLoadStatus status,  IngredientListLoadStatus loadMoreStatus,  List<IngredientDto> ingredients,  int page,  int totalPage,  String? searchName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientPickerState() when $default != null:
return $default(_that.status,_that.loadMoreStatus,_that.ingredients,_that.page,_that.totalPage,_that.searchName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientListLoadStatus status,  IngredientListLoadStatus loadMoreStatus,  List<IngredientDto> ingredients,  int page,  int totalPage,  String? searchName)  $default,) {final _that = this;
switch (_that) {
case _IngredientPickerState():
return $default(_that.status,_that.loadMoreStatus,_that.ingredients,_that.page,_that.totalPage,_that.searchName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientListLoadStatus status,  IngredientListLoadStatus loadMoreStatus,  List<IngredientDto> ingredients,  int page,  int totalPage,  String? searchName)?  $default,) {final _that = this;
switch (_that) {
case _IngredientPickerState() when $default != null:
return $default(_that.status,_that.loadMoreStatus,_that.ingredients,_that.page,_that.totalPage,_that.searchName);case _:
  return null;

}
}

}

/// @nodoc


class _IngredientPickerState extends IngredientPickerState {
  const _IngredientPickerState({this.status = IngredientListLoadStatus.initial, this.loadMoreStatus = IngredientListLoadStatus.initial, final  List<IngredientDto> ingredients = const [], this.page = 1, this.totalPage = 1, this.searchName}): _ingredients = ingredients,super._();
  

@override@JsonKey() final  IngredientListLoadStatus status;
// separate from status, so loading more doesn't hide the current list
@override@JsonKey() final  IngredientListLoadStatus loadMoreStatus;
 final  List<IngredientDto> _ingredients;
@override@JsonKey() List<IngredientDto> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int totalPage;
@override final  String? searchName;

/// Create a copy of IngredientPickerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientPickerStateCopyWith<_IngredientPickerState> get copyWith => __$IngredientPickerStateCopyWithImpl<_IngredientPickerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientPickerState&&(identical(other.status, status) || other.status == status)&&(identical(other.loadMoreStatus, loadMoreStatus) || other.loadMoreStatus == loadMoreStatus)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.searchName, searchName) || other.searchName == searchName));
}


@override
int get hashCode => Object.hash(runtimeType,status,loadMoreStatus,const DeepCollectionEquality().hash(_ingredients),page,totalPage,searchName);

@override
String toString() {
  return 'IngredientPickerState(status: $status, loadMoreStatus: $loadMoreStatus, ingredients: $ingredients, page: $page, totalPage: $totalPage, searchName: $searchName)';
}


}

/// @nodoc
abstract mixin class _$IngredientPickerStateCopyWith<$Res> implements $IngredientPickerStateCopyWith<$Res> {
  factory _$IngredientPickerStateCopyWith(_IngredientPickerState value, $Res Function(_IngredientPickerState) _then) = __$IngredientPickerStateCopyWithImpl;
@override @useResult
$Res call({
 IngredientListLoadStatus status, IngredientListLoadStatus loadMoreStatus, List<IngredientDto> ingredients, int page, int totalPage, String? searchName
});




}
/// @nodoc
class __$IngredientPickerStateCopyWithImpl<$Res>
    implements _$IngredientPickerStateCopyWith<$Res> {
  __$IngredientPickerStateCopyWithImpl(this._self, this._then);

  final _IngredientPickerState _self;
  final $Res Function(_IngredientPickerState) _then;

/// Create a copy of IngredientPickerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? loadMoreStatus = null,Object? ingredients = null,Object? page = null,Object? totalPage = null,Object? searchName = freezed,}) {
  return _then(_IngredientPickerState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,loadMoreStatus: null == loadMoreStatus ? _self.loadMoreStatus : loadMoreStatus // ignore: cast_nullable_to_non_nullable
as IngredientListLoadStatus,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<IngredientDto>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
