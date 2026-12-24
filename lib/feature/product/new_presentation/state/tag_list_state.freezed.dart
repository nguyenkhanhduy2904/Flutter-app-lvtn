// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TagListState {

 TagListLoadStatus get status; List<TagResponse> get tags; int get page; int get pageSize; int get totalItems; int get totalPage; String? get searchName; String? get errorMessage;// separate from status, so loading more doesn't hide the current list
 TagListLoadStatus get loadMoreStatus;
/// Create a copy of TagListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagListStateCopyWith<TagListState> get copyWith => _$TagListStateCopyWithImpl<TagListState>(this as TagListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.searchName, searchName) || other.searchName == searchName)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.loadMoreStatus, loadMoreStatus) || other.loadMoreStatus == loadMoreStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(tags),page,pageSize,totalItems,totalPage,searchName,errorMessage,loadMoreStatus);

@override
String toString() {
  return 'TagListState(status: $status, tags: $tags, page: $page, pageSize: $pageSize, totalItems: $totalItems, totalPage: $totalPage, searchName: $searchName, errorMessage: $errorMessage, loadMoreStatus: $loadMoreStatus)';
}


}

/// @nodoc
abstract mixin class $TagListStateCopyWith<$Res>  {
  factory $TagListStateCopyWith(TagListState value, $Res Function(TagListState) _then) = _$TagListStateCopyWithImpl;
@useResult
$Res call({
 TagListLoadStatus status, List<TagResponse> tags, int page, int pageSize, int totalItems, int totalPage, String? searchName, String? errorMessage, TagListLoadStatus loadMoreStatus
});




}
/// @nodoc
class _$TagListStateCopyWithImpl<$Res>
    implements $TagListStateCopyWith<$Res> {
  _$TagListStateCopyWithImpl(this._self, this._then);

  final TagListState _self;
  final $Res Function(TagListState) _then;

/// Create a copy of TagListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? tags = null,Object? page = null,Object? pageSize = null,Object? totalItems = null,Object? totalPage = null,Object? searchName = freezed,Object? errorMessage = freezed,Object? loadMoreStatus = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,loadMoreStatus: null == loadMoreStatus ? _self.loadMoreStatus : loadMoreStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [TagListState].
extension TagListStatePatterns on TagListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagListState value)  $default,){
final _that = this;
switch (_that) {
case _TagListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagListState value)?  $default,){
final _that = this;
switch (_that) {
case _TagListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TagListLoadStatus status,  List<TagResponse> tags,  int page,  int pageSize,  int totalItems,  int totalPage,  String? searchName,  String? errorMessage,  TagListLoadStatus loadMoreStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagListState() when $default != null:
return $default(_that.status,_that.tags,_that.page,_that.pageSize,_that.totalItems,_that.totalPage,_that.searchName,_that.errorMessage,_that.loadMoreStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TagListLoadStatus status,  List<TagResponse> tags,  int page,  int pageSize,  int totalItems,  int totalPage,  String? searchName,  String? errorMessage,  TagListLoadStatus loadMoreStatus)  $default,) {final _that = this;
switch (_that) {
case _TagListState():
return $default(_that.status,_that.tags,_that.page,_that.pageSize,_that.totalItems,_that.totalPage,_that.searchName,_that.errorMessage,_that.loadMoreStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TagListLoadStatus status,  List<TagResponse> tags,  int page,  int pageSize,  int totalItems,  int totalPage,  String? searchName,  String? errorMessage,  TagListLoadStatus loadMoreStatus)?  $default,) {final _that = this;
switch (_that) {
case _TagListState() when $default != null:
return $default(_that.status,_that.tags,_that.page,_that.pageSize,_that.totalItems,_that.totalPage,_that.searchName,_that.errorMessage,_that.loadMoreStatus);case _:
  return null;

}
}

}

/// @nodoc


class _TagListState extends TagListState {
  const _TagListState({this.status = TagListLoadStatus.initial, final  List<TagResponse> tags = const [], this.page = 1, this.pageSize = 20, this.totalItems = 0, this.totalPage = 1, this.searchName, this.errorMessage, this.loadMoreStatus = TagListLoadStatus.initial}): _tags = tags,super._();
  

@override@JsonKey() final  TagListLoadStatus status;
 final  List<TagResponse> _tags;
@override@JsonKey() List<TagResponse> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override@JsonKey() final  int totalItems;
@override@JsonKey() final  int totalPage;
@override final  String? searchName;
@override final  String? errorMessage;
// separate from status, so loading more doesn't hide the current list
@override@JsonKey() final  TagListLoadStatus loadMoreStatus;

/// Create a copy of TagListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagListStateCopyWith<_TagListState> get copyWith => __$TagListStateCopyWithImpl<_TagListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagListState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.totalItems, totalItems) || other.totalItems == totalItems)&&(identical(other.totalPage, totalPage) || other.totalPage == totalPage)&&(identical(other.searchName, searchName) || other.searchName == searchName)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.loadMoreStatus, loadMoreStatus) || other.loadMoreStatus == loadMoreStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_tags),page,pageSize,totalItems,totalPage,searchName,errorMessage,loadMoreStatus);

@override
String toString() {
  return 'TagListState(status: $status, tags: $tags, page: $page, pageSize: $pageSize, totalItems: $totalItems, totalPage: $totalPage, searchName: $searchName, errorMessage: $errorMessage, loadMoreStatus: $loadMoreStatus)';
}


}

/// @nodoc
abstract mixin class _$TagListStateCopyWith<$Res> implements $TagListStateCopyWith<$Res> {
  factory _$TagListStateCopyWith(_TagListState value, $Res Function(_TagListState) _then) = __$TagListStateCopyWithImpl;
@override @useResult
$Res call({
 TagListLoadStatus status, List<TagResponse> tags, int page, int pageSize, int totalItems, int totalPage, String? searchName, String? errorMessage, TagListLoadStatus loadMoreStatus
});




}
/// @nodoc
class __$TagListStateCopyWithImpl<$Res>
    implements _$TagListStateCopyWith<$Res> {
  __$TagListStateCopyWithImpl(this._self, this._then);

  final _TagListState _self;
  final $Res Function(_TagListState) _then;

/// Create a copy of TagListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? tags = null,Object? page = null,Object? pageSize = null,Object? totalItems = null,Object? totalPage = null,Object? searchName = freezed,Object? errorMessage = freezed,Object? loadMoreStatus = null,}) {
  return _then(_TagListState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagResponse>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,totalItems: null == totalItems ? _self.totalItems : totalItems // ignore: cast_nullable_to_non_nullable
as int,totalPage: null == totalPage ? _self.totalPage : totalPage // ignore: cast_nullable_to_non_nullable
as int,searchName: freezed == searchName ? _self.searchName : searchName // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,loadMoreStatus: null == loadMoreStatus ? _self.loadMoreStatus : loadMoreStatus // ignore: cast_nullable_to_non_nullable
as TagListLoadStatus,
  ));
}


}

// dart format on
