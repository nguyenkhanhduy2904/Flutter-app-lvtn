// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_list_by_product_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewListByProductState {

 ReviewListLoadStatus get listStatus; String? get errorMessage; List<OrderItemReviewResponse> get response; int get currentPage; int get totalPage;
/// Create a copy of ReviewListByProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewListByProductStateCopyWith<ReviewListByProductState> get copyWith => _$ReviewListByProductStateCopyWithImpl<ReviewListByProductState>(this as ReviewListByProductState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewListByProductState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.response, response)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,errorMessage,const DeepCollectionEquality().hash(response),currentPage,totalPage);

@override
String toString() {
  return 'ReviewListByProductState(listStatus: $listStatus, errorMessage: $errorMessage, response: $response, currentPage: $currentPage, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class $ReviewListByProductStateCopyWith<$Res>  {
  factory $ReviewListByProductStateCopyWith(ReviewListByProductState value, $Res Function(ReviewListByProductState) _then) = _$ReviewListByProductStateCopyWithImpl;
@useResult
$Res call({
 ReviewListLoadStatus listStatus, String? errorMessage, List<OrderItemReviewResponse> response, int currentPage, int totalPage
});




}
/// @nodoc
class _$ReviewListByProductStateCopyWithImpl<$Res>
    implements $ReviewListByProductStateCopyWith<$Res> {
  _$ReviewListByProductStateCopyWithImpl(this._self, this._then);

  final ReviewListByProductState _self;
  final $Res Function(ReviewListByProductState) _then;

/// Create a copy of ReviewListByProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listStatus = null,Object? errorMessage = freezed,Object? response = null,Object? currentPage = null,Object? totalPage = null,}) {
  return _then(_self.copyWith(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as ReviewListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as List<OrderItemReviewResponse>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewListByProductState].
extension ReviewListByProductStatePatterns on ReviewListByProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewListByProductState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewListByProductState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewListByProductState value)  $default,){
final _that = this;
switch (_that) {
case _ReviewListByProductState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewListByProductState value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewListByProductState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewListLoadStatus listStatus,  String? errorMessage,  List<OrderItemReviewResponse> response,  int currentPage,  int totalPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewListByProductState() when $default != null:
return $default(_that.listStatus,_that.errorMessage,_that.response,_that.currentPage,_that.totalPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewListLoadStatus listStatus,  String? errorMessage,  List<OrderItemReviewResponse> response,  int currentPage,  int totalPage)  $default,) {final _that = this;
switch (_that) {
case _ReviewListByProductState():
return $default(_that.listStatus,_that.errorMessage,_that.response,_that.currentPage,_that.totalPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewListLoadStatus listStatus,  String? errorMessage,  List<OrderItemReviewResponse> response,  int currentPage,  int totalPage)?  $default,) {final _that = this;
switch (_that) {
case _ReviewListByProductState() when $default != null:
return $default(_that.listStatus,_that.errorMessage,_that.response,_that.currentPage,_that.totalPage);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewListByProductState implements ReviewListByProductState {
  const _ReviewListByProductState({this.listStatus = ReviewListLoadStatus.initial, this.errorMessage, final  List<OrderItemReviewResponse> response = const [], this.currentPage = 0, this.totalPage = 1}): _response = response;
  

@override@JsonKey() final  ReviewListLoadStatus listStatus;
@override final  String? errorMessage;
 final  List<OrderItemReviewResponse> _response;
@override@JsonKey() List<OrderItemReviewResponse> get response {
  if (_response is EqualUnmodifiableListView) return _response;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_response);
}

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPage;

/// Create a copy of ReviewListByProductState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewListByProductStateCopyWith<_ReviewListByProductState> get copyWith => __$ReviewListByProductStateCopyWithImpl<_ReviewListByProductState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewListByProductState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._response, _response)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,errorMessage,const DeepCollectionEquality().hash(_response),currentPage,totalPage);

@override
String toString() {
  return 'ReviewListByProductState(listStatus: $listStatus, errorMessage: $errorMessage, response: $response, currentPage: $currentPage, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class _$ReviewListByProductStateCopyWith<$Res> implements $ReviewListByProductStateCopyWith<$Res> {
  factory _$ReviewListByProductStateCopyWith(_ReviewListByProductState value, $Res Function(_ReviewListByProductState) _then) = __$ReviewListByProductStateCopyWithImpl;
@override @useResult
$Res call({
 ReviewListLoadStatus listStatus, String? errorMessage, List<OrderItemReviewResponse> response, int currentPage, int totalPage
});




}
/// @nodoc
class __$ReviewListByProductStateCopyWithImpl<$Res>
    implements _$ReviewListByProductStateCopyWith<$Res> {
  __$ReviewListByProductStateCopyWithImpl(this._self, this._then);

  final _ReviewListByProductState _self;
  final $Res Function(_ReviewListByProductState) _then;

/// Create a copy of ReviewListByProductState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listStatus = null,Object? errorMessage = freezed,Object? response = null,Object? currentPage = null,Object? totalPage = null,}) {
  return _then(_ReviewListByProductState(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as ReviewListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: null == response ? _self._response : response // ignore: cast_nullable_to_non_nullable
as List<OrderItemReviewResponse>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
