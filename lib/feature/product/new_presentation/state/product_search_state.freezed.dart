// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSearchState {

 ProductSearchStatus get status; String get query; List<ProductSummaryResponse> get results; String? get errorMessage;
/// Create a copy of ProductSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSearchStateCopyWith<ProductSearchState> get copyWith => _$ProductSearchStateCopyWithImpl<ProductSearchState>(this as ProductSearchState, _$identity);

  /// Serializes this ProductSearchState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.results, results)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,query,const DeepCollectionEquality().hash(results),errorMessage);

@override
String toString() {
  return 'ProductSearchState(status: $status, query: $query, results: $results, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ProductSearchStateCopyWith<$Res>  {
  factory $ProductSearchStateCopyWith(ProductSearchState value, $Res Function(ProductSearchState) _then) = _$ProductSearchStateCopyWithImpl;
@useResult
$Res call({
 ProductSearchStatus status, String query, List<ProductSummaryResponse> results, String? errorMessage
});




}
/// @nodoc
class _$ProductSearchStateCopyWithImpl<$Res>
    implements $ProductSearchStateCopyWith<$Res> {
  _$ProductSearchStateCopyWithImpl(this._self, this._then);

  final ProductSearchState _self;
  final $Res Function(ProductSearchState) _then;

/// Create a copy of ProductSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,Object? results = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSearchState].
extension ProductSearchStatePatterns on ProductSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSearchState value)  $default,){
final _that = this;
switch (_that) {
case _ProductSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductSearchStatus status,  String query,  List<ProductSummaryResponse> results,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSearchState() when $default != null:
return $default(_that.status,_that.query,_that.results,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductSearchStatus status,  String query,  List<ProductSummaryResponse> results,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ProductSearchState():
return $default(_that.status,_that.query,_that.results,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductSearchStatus status,  String query,  List<ProductSummaryResponse> results,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ProductSearchState() when $default != null:
return $default(_that.status,_that.query,_that.results,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSearchState implements ProductSearchState {
  const _ProductSearchState({this.status = ProductSearchStatus.initial, this.query = '', final  List<ProductSummaryResponse> results = const [], this.errorMessage}): _results = results;
  factory _ProductSearchState.fromJson(Map<String, dynamic> json) => _$ProductSearchStateFromJson(json);

@override@JsonKey() final  ProductSearchStatus status;
@override@JsonKey() final  String query;
 final  List<ProductSummaryResponse> _results;
@override@JsonKey() List<ProductSummaryResponse> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override final  String? errorMessage;

/// Create a copy of ProductSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSearchStateCopyWith<_ProductSearchState> get copyWith => __$ProductSearchStateCopyWithImpl<_ProductSearchState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSearchStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,query,const DeepCollectionEquality().hash(_results),errorMessage);

@override
String toString() {
  return 'ProductSearchState(status: $status, query: $query, results: $results, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ProductSearchStateCopyWith<$Res> implements $ProductSearchStateCopyWith<$Res> {
  factory _$ProductSearchStateCopyWith(_ProductSearchState value, $Res Function(_ProductSearchState) _then) = __$ProductSearchStateCopyWithImpl;
@override @useResult
$Res call({
 ProductSearchStatus status, String query, List<ProductSummaryResponse> results, String? errorMessage
});




}
/// @nodoc
class __$ProductSearchStateCopyWithImpl<$Res>
    implements _$ProductSearchStateCopyWith<$Res> {
  __$ProductSearchStateCopyWithImpl(this._self, this._then);

  final _ProductSearchState _self;
  final $Res Function(_ProductSearchState) _then;

/// Create a copy of ProductSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,Object? results = null,Object? errorMessage = freezed,}) {
  return _then(_ProductSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
