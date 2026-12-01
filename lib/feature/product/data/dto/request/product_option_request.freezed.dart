// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_option_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductOptionRequest {

 String get name; List<ProductOptionItemRequest> get optionItems; bool get isRequired;
/// Create a copy of ProductOptionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductOptionRequestCopyWith<ProductOptionRequest> get copyWith => _$ProductOptionRequestCopyWithImpl<ProductOptionRequest>(this as ProductOptionRequest, _$identity);

  /// Serializes this ProductOptionRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductOptionRequest&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.optionItems, optionItems)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(optionItems),isRequired);

@override
String toString() {
  return 'ProductOptionRequest(name: $name, optionItems: $optionItems, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class $ProductOptionRequestCopyWith<$Res>  {
  factory $ProductOptionRequestCopyWith(ProductOptionRequest value, $Res Function(ProductOptionRequest) _then) = _$ProductOptionRequestCopyWithImpl;
@useResult
$Res call({
 String name, List<ProductOptionItemRequest> optionItems, bool isRequired
});




}
/// @nodoc
class _$ProductOptionRequestCopyWithImpl<$Res>
    implements $ProductOptionRequestCopyWith<$Res> {
  _$ProductOptionRequestCopyWithImpl(this._self, this._then);

  final ProductOptionRequest _self;
  final $Res Function(ProductOptionRequest) _then;

/// Create a copy of ProductOptionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? optionItems = null,Object? isRequired = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,optionItems: null == optionItems ? _self.optionItems : optionItems // ignore: cast_nullable_to_non_nullable
as List<ProductOptionItemRequest>,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductOptionRequest].
extension ProductOptionRequestPatterns on ProductOptionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductOptionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductOptionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductOptionRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProductOptionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductOptionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProductOptionRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<ProductOptionItemRequest> optionItems,  bool isRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductOptionRequest() when $default != null:
return $default(_that.name,_that.optionItems,_that.isRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<ProductOptionItemRequest> optionItems,  bool isRequired)  $default,) {final _that = this;
switch (_that) {
case _ProductOptionRequest():
return $default(_that.name,_that.optionItems,_that.isRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<ProductOptionItemRequest> optionItems,  bool isRequired)?  $default,) {final _that = this;
switch (_that) {
case _ProductOptionRequest() when $default != null:
return $default(_that.name,_that.optionItems,_that.isRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductOptionRequest implements ProductOptionRequest {
  const _ProductOptionRequest({required this.name, required final  List<ProductOptionItemRequest> optionItems, required this.isRequired}): _optionItems = optionItems;
  factory _ProductOptionRequest.fromJson(Map<String, dynamic> json) => _$ProductOptionRequestFromJson(json);

@override final  String name;
 final  List<ProductOptionItemRequest> _optionItems;
@override List<ProductOptionItemRequest> get optionItems {
  if (_optionItems is EqualUnmodifiableListView) return _optionItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_optionItems);
}

@override final  bool isRequired;

/// Create a copy of ProductOptionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductOptionRequestCopyWith<_ProductOptionRequest> get copyWith => __$ProductOptionRequestCopyWithImpl<_ProductOptionRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductOptionRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductOptionRequest&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._optionItems, _optionItems)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_optionItems),isRequired);

@override
String toString() {
  return 'ProductOptionRequest(name: $name, optionItems: $optionItems, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class _$ProductOptionRequestCopyWith<$Res> implements $ProductOptionRequestCopyWith<$Res> {
  factory _$ProductOptionRequestCopyWith(_ProductOptionRequest value, $Res Function(_ProductOptionRequest) _then) = __$ProductOptionRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, List<ProductOptionItemRequest> optionItems, bool isRequired
});




}
/// @nodoc
class __$ProductOptionRequestCopyWithImpl<$Res>
    implements _$ProductOptionRequestCopyWith<$Res> {
  __$ProductOptionRequestCopyWithImpl(this._self, this._then);

  final _ProductOptionRequest _self;
  final $Res Function(_ProductOptionRequest) _then;

/// Create a copy of ProductOptionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? optionItems = null,Object? isRequired = null,}) {
  return _then(_ProductOptionRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,optionItems: null == optionItems ? _self._optionItems : optionItems // ignore: cast_nullable_to_non_nullable
as List<ProductOptionItemRequest>,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
