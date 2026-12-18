// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffListState {

 StaffListLoadStatus get status; String? get errorMessage; List<StaffInfo> get response; int get page; int get pageSize; int get totalPage;
/// Create a copy of StaffListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffListStateCopyWith<StaffListState> get copyWith => _$StaffListStateCopyWithImpl<StaffListState>(this as StaffListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffListState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.response, response)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,const DeepCollectionEquality().hash(response),page,pageSize,totalPage);

@override
String toString() {
  return 'StaffListState(status: $status, errorMessage: $errorMessage, response: $response, page: $page, pageSize: $pageSize, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class $StaffListStateCopyWith<$Res>  {
  factory $StaffListStateCopyWith(StaffListState value, $Res Function(StaffListState) _then) = _$StaffListStateCopyWithImpl;
@useResult
$Res call({
 StaffListLoadStatus status, String? errorMessage, List<StaffInfo> response, int page, int pageSize, int totalPage
});




}
/// @nodoc
class _$StaffListStateCopyWithImpl<$Res>
    implements $StaffListStateCopyWith<$Res> {
  _$StaffListStateCopyWithImpl(this._self, this._then);

  final StaffListState _self;
  final $Res Function(StaffListState) _then;

/// Create a copy of StaffListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StaffListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as List<StaffInfo>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffListState].
extension StaffListStatePatterns on StaffListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffListState value)  $default,){
final _that = this;
switch (_that) {
case _StaffListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffListState value)?  $default,){
final _that = this;
switch (_that) {
case _StaffListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StaffListLoadStatus status,  String? errorMessage,  List<StaffInfo> response,  int page,  int pageSize,  int totalPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffListState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.response,_that.page,_that.pageSize,_that.totalPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StaffListLoadStatus status,  String? errorMessage,  List<StaffInfo> response,  int page,  int pageSize,  int totalPage)  $default,) {final _that = this;
switch (_that) {
case _StaffListState():
return $default(_that.status,_that.errorMessage,_that.response,_that.page,_that.pageSize,_that.totalPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StaffListLoadStatus status,  String? errorMessage,  List<StaffInfo> response,  int page,  int pageSize,  int totalPage)?  $default,) {final _that = this;
switch (_that) {
case _StaffListState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.response,_that.page,_that.pageSize,_that.totalPage);case _:
  return null;

}
}

}

/// @nodoc


class _StaffListState implements StaffListState {
  const _StaffListState({this.status = StaffListLoadStatus.initial, this.errorMessage, final  List<StaffInfo> response = const [], this.page = 1, this.pageSize = 20, this.totalPage = 1}): _response = response;
  

@override@JsonKey() final  StaffListLoadStatus status;
@override final  String? errorMessage;
 final  List<StaffInfo> _response;
@override@JsonKey() List<StaffInfo> get response {
  if (_response is EqualUnmodifiableListView) return _response;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_response);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalPage;

/// Create a copy of StaffListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffListStateCopyWith<_StaffListState> get copyWith => __$StaffListStateCopyWithImpl<_StaffListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffListState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._response, _response)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,const DeepCollectionEquality().hash(_response),page,pageSize,totalPage);

@override
String toString() {
  return 'StaffListState(status: $status, errorMessage: $errorMessage, response: $response, page: $page, pageSize: $pageSize, totalPage: $totalPage)';
}


}

/// @nodoc
abstract mixin class _$StaffListStateCopyWith<$Res> implements $StaffListStateCopyWith<$Res> {
  factory _$StaffListStateCopyWith(_StaffListState value, $Res Function(_StaffListState) _then) = __$StaffListStateCopyWithImpl;
@override @useResult
$Res call({
 StaffListLoadStatus status, String? errorMessage, List<StaffInfo> response, int page, int pageSize, int totalPage
});




}
/// @nodoc
class __$StaffListStateCopyWithImpl<$Res>
    implements _$StaffListStateCopyWith<$Res> {
  __$StaffListStateCopyWithImpl(this._self, this._then);

  final _StaffListState _self;
  final $Res Function(_StaffListState) _then;

/// Create a copy of StaffListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? response = null,Object? page = null,Object? pageSize = null,Object? totalPage = null,}) {
  return _then(_StaffListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StaffListLoadStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,response: null == response ? _self._response : response // ignore: cast_nullable_to_non_nullable
as List<StaffInfo>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
