// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_item_review_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderItemReviewResponse {

 String get id; String get orderItemId; String? get sizeName; List<String>? get optionsName; String get userName; String? get userAvatarUrl; int get rating; String? get comment;@UtcDateTimeConverter() DateTime get createdAt;@UtcDateTimeConverter() DateTime get updatedAt;
/// Create a copy of OrderItemReviewResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemReviewResponseCopyWith<OrderItemReviewResponse> get copyWith => _$OrderItemReviewResponseCopyWithImpl<OrderItemReviewResponse>(this as OrderItemReviewResponse, _$identity);

  /// Serializes this OrderItemReviewResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemReviewResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId)&&(identical(other.sizeName, sizeName) || other.sizeName == sizeName)&&const DeepCollectionEquality().equals(other.optionsName, optionsName)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatarUrl, userAvatarUrl) || other.userAvatarUrl == userAvatarUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderItemId,sizeName,const DeepCollectionEquality().hash(optionsName),userName,userAvatarUrl,rating,comment,createdAt,updatedAt);

@override
String toString() {
  return 'OrderItemReviewResponse(id: $id, orderItemId: $orderItemId, sizeName: $sizeName, optionsName: $optionsName, userName: $userName, userAvatarUrl: $userAvatarUrl, rating: $rating, comment: $comment, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $OrderItemReviewResponseCopyWith<$Res>  {
  factory $OrderItemReviewResponseCopyWith(OrderItemReviewResponse value, $Res Function(OrderItemReviewResponse) _then) = _$OrderItemReviewResponseCopyWithImpl;
@useResult
$Res call({
 String id, String orderItemId, String? sizeName, List<String>? optionsName, String userName, String? userAvatarUrl, int rating, String? comment,@UtcDateTimeConverter() DateTime createdAt,@UtcDateTimeConverter() DateTime updatedAt
});




}
/// @nodoc
class _$OrderItemReviewResponseCopyWithImpl<$Res>
    implements $OrderItemReviewResponseCopyWith<$Res> {
  _$OrderItemReviewResponseCopyWithImpl(this._self, this._then);

  final OrderItemReviewResponse _self;
  final $Res Function(OrderItemReviewResponse) _then;

/// Create a copy of OrderItemReviewResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orderItemId = null,Object? sizeName = freezed,Object? optionsName = freezed,Object? userName = null,Object? userAvatarUrl = freezed,Object? rating = null,Object? comment = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderItemId: null == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as String,sizeName: freezed == sizeName ? _self.sizeName : sizeName // ignore: cast_nullable_to_non_nullable
as String?,optionsName: freezed == optionsName ? _self.optionsName : optionsName // ignore: cast_nullable_to_non_nullable
as List<String>?,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userAvatarUrl: freezed == userAvatarUrl ? _self.userAvatarUrl : userAvatarUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItemReviewResponse].
extension OrderItemReviewResponsePatterns on OrderItemReviewResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemReviewResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemReviewResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemReviewResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemReviewResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemReviewResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemReviewResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String orderItemId,  String? sizeName,  List<String>? optionsName,  String userName,  String? userAvatarUrl,  int rating,  String? comment, @UtcDateTimeConverter()  DateTime createdAt, @UtcDateTimeConverter()  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemReviewResponse() when $default != null:
return $default(_that.id,_that.orderItemId,_that.sizeName,_that.optionsName,_that.userName,_that.userAvatarUrl,_that.rating,_that.comment,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String orderItemId,  String? sizeName,  List<String>? optionsName,  String userName,  String? userAvatarUrl,  int rating,  String? comment, @UtcDateTimeConverter()  DateTime createdAt, @UtcDateTimeConverter()  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _OrderItemReviewResponse():
return $default(_that.id,_that.orderItemId,_that.sizeName,_that.optionsName,_that.userName,_that.userAvatarUrl,_that.rating,_that.comment,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String orderItemId,  String? sizeName,  List<String>? optionsName,  String userName,  String? userAvatarUrl,  int rating,  String? comment, @UtcDateTimeConverter()  DateTime createdAt, @UtcDateTimeConverter()  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemReviewResponse() when $default != null:
return $default(_that.id,_that.orderItemId,_that.sizeName,_that.optionsName,_that.userName,_that.userAvatarUrl,_that.rating,_that.comment,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemReviewResponse implements OrderItemReviewResponse {
  const _OrderItemReviewResponse({required this.id, required this.orderItemId, this.sizeName, final  List<String>? optionsName, required this.userName, this.userAvatarUrl, required this.rating, this.comment, @UtcDateTimeConverter() required this.createdAt, @UtcDateTimeConverter() required this.updatedAt}): _optionsName = optionsName;
  factory _OrderItemReviewResponse.fromJson(Map<String, dynamic> json) => _$OrderItemReviewResponseFromJson(json);

@override final  String id;
@override final  String orderItemId;
@override final  String? sizeName;
 final  List<String>? _optionsName;
@override List<String>? get optionsName {
  final value = _optionsName;
  if (value == null) return null;
  if (_optionsName is EqualUnmodifiableListView) return _optionsName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String userName;
@override final  String? userAvatarUrl;
@override final  int rating;
@override final  String? comment;
@override@UtcDateTimeConverter() final  DateTime createdAt;
@override@UtcDateTimeConverter() final  DateTime updatedAt;

/// Create a copy of OrderItemReviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemReviewResponseCopyWith<_OrderItemReviewResponse> get copyWith => __$OrderItemReviewResponseCopyWithImpl<_OrderItemReviewResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemReviewResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemReviewResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId)&&(identical(other.sizeName, sizeName) || other.sizeName == sizeName)&&const DeepCollectionEquality().equals(other._optionsName, _optionsName)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatarUrl, userAvatarUrl) || other.userAvatarUrl == userAvatarUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,orderItemId,sizeName,const DeepCollectionEquality().hash(_optionsName),userName,userAvatarUrl,rating,comment,createdAt,updatedAt);

@override
String toString() {
  return 'OrderItemReviewResponse(id: $id, orderItemId: $orderItemId, sizeName: $sizeName, optionsName: $optionsName, userName: $userName, userAvatarUrl: $userAvatarUrl, rating: $rating, comment: $comment, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OrderItemReviewResponseCopyWith<$Res> implements $OrderItemReviewResponseCopyWith<$Res> {
  factory _$OrderItemReviewResponseCopyWith(_OrderItemReviewResponse value, $Res Function(_OrderItemReviewResponse) _then) = __$OrderItemReviewResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String orderItemId, String? sizeName, List<String>? optionsName, String userName, String? userAvatarUrl, int rating, String? comment,@UtcDateTimeConverter() DateTime createdAt,@UtcDateTimeConverter() DateTime updatedAt
});




}
/// @nodoc
class __$OrderItemReviewResponseCopyWithImpl<$Res>
    implements _$OrderItemReviewResponseCopyWith<$Res> {
  __$OrderItemReviewResponseCopyWithImpl(this._self, this._then);

  final _OrderItemReviewResponse _self;
  final $Res Function(_OrderItemReviewResponse) _then;

/// Create a copy of OrderItemReviewResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orderItemId = null,Object? sizeName = freezed,Object? optionsName = freezed,Object? userName = null,Object? userAvatarUrl = freezed,Object? rating = null,Object? comment = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_OrderItemReviewResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,orderItemId: null == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as String,sizeName: freezed == sizeName ? _self.sizeName : sizeName // ignore: cast_nullable_to_non_nullable
as String?,optionsName: freezed == optionsName ? _self._optionsName : optionsName // ignore: cast_nullable_to_non_nullable
as List<String>?,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userAvatarUrl: freezed == userAvatarUrl ? _self.userAvatarUrl : userAvatarUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
