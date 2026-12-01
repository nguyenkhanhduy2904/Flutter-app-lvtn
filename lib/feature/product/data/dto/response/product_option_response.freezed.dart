// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_option_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductOptionResponse {

 String get id; String get name; bool get isRequired; List<ProductOptionItemResponse> get items;
/// Create a copy of ProductOptionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductOptionResponseCopyWith<ProductOptionResponse> get copyWith => _$ProductOptionResponseCopyWithImpl<ProductOptionResponse>(this as ProductOptionResponse, _$identity);

  /// Serializes this ProductOptionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductOptionResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isRequired,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ProductOptionResponse(id: $id, name: $name, isRequired: $isRequired, items: $items)';
}


}

/// @nodoc
abstract mixin class $ProductOptionResponseCopyWith<$Res>  {
  factory $ProductOptionResponseCopyWith(ProductOptionResponse value, $Res Function(ProductOptionResponse) _then) = _$ProductOptionResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool isRequired, List<ProductOptionItemResponse> items
});




}
/// @nodoc
class _$ProductOptionResponseCopyWithImpl<$Res>
    implements $ProductOptionResponseCopyWith<$Res> {
  _$ProductOptionResponseCopyWithImpl(this._self, this._then);

  final ProductOptionResponse _self;
  final $Res Function(ProductOptionResponse) _then;

/// Create a copy of ProductOptionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? isRequired = null,Object? items = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ProductOptionItemResponse>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductOptionResponse].
extension ProductOptionResponsePatterns on ProductOptionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductOptionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductOptionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductOptionResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductOptionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductOptionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductOptionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool isRequired,  List<ProductOptionItemResponse> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductOptionResponse() when $default != null:
return $default(_that.id,_that.name,_that.isRequired,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool isRequired,  List<ProductOptionItemResponse> items)  $default,) {final _that = this;
switch (_that) {
case _ProductOptionResponse():
return $default(_that.id,_that.name,_that.isRequired,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool isRequired,  List<ProductOptionItemResponse> items)?  $default,) {final _that = this;
switch (_that) {
case _ProductOptionResponse() when $default != null:
return $default(_that.id,_that.name,_that.isRequired,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductOptionResponse implements ProductOptionResponse {
  const _ProductOptionResponse({required this.id, required this.name, required this.isRequired, required final  List<ProductOptionItemResponse> items}): _items = items;
  factory _ProductOptionResponse.fromJson(Map<String, dynamic> json) => _$ProductOptionResponseFromJson(json);

@override final  String id;
@override final  String name;
@override final  bool isRequired;
 final  List<ProductOptionItemResponse> _items;
@override List<ProductOptionItemResponse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ProductOptionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductOptionResponseCopyWith<_ProductOptionResponse> get copyWith => __$ProductOptionResponseCopyWithImpl<_ProductOptionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductOptionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductOptionResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isRequired,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ProductOptionResponse(id: $id, name: $name, isRequired: $isRequired, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ProductOptionResponseCopyWith<$Res> implements $ProductOptionResponseCopyWith<$Res> {
  factory _$ProductOptionResponseCopyWith(_ProductOptionResponse value, $Res Function(_ProductOptionResponse) _then) = __$ProductOptionResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool isRequired, List<ProductOptionItemResponse> items
});




}
/// @nodoc
class __$ProductOptionResponseCopyWithImpl<$Res>
    implements _$ProductOptionResponseCopyWith<$Res> {
  __$ProductOptionResponseCopyWithImpl(this._self, this._then);

  final _ProductOptionResponse _self;
  final $Res Function(_ProductOptionResponse) _then;

/// Create a copy of ProductOptionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? isRequired = null,Object? items = null,}) {
  return _then(_ProductOptionResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ProductOptionItemResponse>,
  ));
}


}

// dart format on
