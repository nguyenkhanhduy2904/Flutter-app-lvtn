// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductDraft {

 String get name; String get desc; String get unitPrice;// text, parsed at the end
 Map<String, String> get tags;// id to name, only ids are sent
 List<XFile> get images;// picked on this device
// edit only: images the product already has, and whether it is on sale
 List<ProductImageResponse> get existingImages; ProductStatus get status; List<OptionDraft> get options; List<SizeDraft> get sizes;
/// Create a copy of ProductDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDraftCopyWith<ProductDraft> get copyWith => _$ProductDraftCopyWithImpl<ProductDraft>(this as ProductDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.existingImages, existingImages)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.options, options)&&const DeepCollectionEquality().equals(other.sizes, sizes));
}


@override
int get hashCode => Object.hash(runtimeType,name,desc,unitPrice,const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(existingImages),status,const DeepCollectionEquality().hash(options),const DeepCollectionEquality().hash(sizes));

@override
String toString() {
  return 'ProductDraft(name: $name, desc: $desc, unitPrice: $unitPrice, tags: $tags, images: $images, existingImages: $existingImages, status: $status, options: $options, sizes: $sizes)';
}


}

/// @nodoc
abstract mixin class $ProductDraftCopyWith<$Res>  {
  factory $ProductDraftCopyWith(ProductDraft value, $Res Function(ProductDraft) _then) = _$ProductDraftCopyWithImpl;
@useResult
$Res call({
 String name, String desc, String unitPrice, Map<String, String> tags, List<XFile> images, List<ProductImageResponse> existingImages, ProductStatus status, List<OptionDraft> options, List<SizeDraft> sizes
});




}
/// @nodoc
class _$ProductDraftCopyWithImpl<$Res>
    implements $ProductDraftCopyWith<$Res> {
  _$ProductDraftCopyWithImpl(this._self, this._then);

  final ProductDraft _self;
  final $Res Function(ProductDraft) _then;

/// Create a copy of ProductDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? desc = null,Object? unitPrice = null,Object? tags = null,Object? images = null,Object? existingImages = null,Object? status = null,Object? options = null,Object? sizes = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as Map<String, String>,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<XFile>,existingImages: null == existingImages ? _self.existingImages : existingImages // ignore: cast_nullable_to_non_nullable
as List<ProductImageResponse>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<OptionDraft>,sizes: null == sizes ? _self.sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<SizeDraft>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductDraft].
extension ProductDraftPatterns on ProductDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDraft value)  $default,){
final _that = this;
switch (_that) {
case _ProductDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String desc,  String unitPrice,  Map<String, String> tags,  List<XFile> images,  List<ProductImageResponse> existingImages,  ProductStatus status,  List<OptionDraft> options,  List<SizeDraft> sizes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDraft() when $default != null:
return $default(_that.name,_that.desc,_that.unitPrice,_that.tags,_that.images,_that.existingImages,_that.status,_that.options,_that.sizes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String desc,  String unitPrice,  Map<String, String> tags,  List<XFile> images,  List<ProductImageResponse> existingImages,  ProductStatus status,  List<OptionDraft> options,  List<SizeDraft> sizes)  $default,) {final _that = this;
switch (_that) {
case _ProductDraft():
return $default(_that.name,_that.desc,_that.unitPrice,_that.tags,_that.images,_that.existingImages,_that.status,_that.options,_that.sizes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String desc,  String unitPrice,  Map<String, String> tags,  List<XFile> images,  List<ProductImageResponse> existingImages,  ProductStatus status,  List<OptionDraft> options,  List<SizeDraft> sizes)?  $default,) {final _that = this;
switch (_that) {
case _ProductDraft() when $default != null:
return $default(_that.name,_that.desc,_that.unitPrice,_that.tags,_that.images,_that.existingImages,_that.status,_that.options,_that.sizes);case _:
  return null;

}
}

}

/// @nodoc


class _ProductDraft implements ProductDraft {
  const _ProductDraft({this.name = '', this.desc = '', this.unitPrice = '', final  Map<String, String> tags = const {}, final  List<XFile> images = const [], final  List<ProductImageResponse> existingImages = const [], this.status = ProductStatus.ACTIVE, final  List<OptionDraft> options = const [], final  List<SizeDraft> sizes = const []}): _tags = tags,_images = images,_existingImages = existingImages,_options = options,_sizes = sizes;
  

@override@JsonKey() final  String name;
@override@JsonKey() final  String desc;
@override@JsonKey() final  String unitPrice;
// text, parsed at the end
 final  Map<String, String> _tags;
// text, parsed at the end
@override@JsonKey() Map<String, String> get tags {
  if (_tags is EqualUnmodifiableMapView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tags);
}

// id to name, only ids are sent
 final  List<XFile> _images;
// id to name, only ids are sent
@override@JsonKey() List<XFile> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

// picked on this device
// edit only: images the product already has, and whether it is on sale
 final  List<ProductImageResponse> _existingImages;
// picked on this device
// edit only: images the product already has, and whether it is on sale
@override@JsonKey() List<ProductImageResponse> get existingImages {
  if (_existingImages is EqualUnmodifiableListView) return _existingImages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_existingImages);
}

@override@JsonKey() final  ProductStatus status;
 final  List<OptionDraft> _options;
@override@JsonKey() List<OptionDraft> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  List<SizeDraft> _sizes;
@override@JsonKey() List<SizeDraft> get sizes {
  if (_sizes is EqualUnmodifiableListView) return _sizes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sizes);
}


/// Create a copy of ProductDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDraftCopyWith<_ProductDraft> get copyWith => __$ProductDraftCopyWithImpl<_ProductDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._existingImages, _existingImages)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._options, _options)&&const DeepCollectionEquality().equals(other._sizes, _sizes));
}


@override
int get hashCode => Object.hash(runtimeType,name,desc,unitPrice,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_existingImages),status,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_sizes));

@override
String toString() {
  return 'ProductDraft(name: $name, desc: $desc, unitPrice: $unitPrice, tags: $tags, images: $images, existingImages: $existingImages, status: $status, options: $options, sizes: $sizes)';
}


}

/// @nodoc
abstract mixin class _$ProductDraftCopyWith<$Res> implements $ProductDraftCopyWith<$Res> {
  factory _$ProductDraftCopyWith(_ProductDraft value, $Res Function(_ProductDraft) _then) = __$ProductDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, String desc, String unitPrice, Map<String, String> tags, List<XFile> images, List<ProductImageResponse> existingImages, ProductStatus status, List<OptionDraft> options, List<SizeDraft> sizes
});




}
/// @nodoc
class __$ProductDraftCopyWithImpl<$Res>
    implements _$ProductDraftCopyWith<$Res> {
  __$ProductDraftCopyWithImpl(this._self, this._then);

  final _ProductDraft _self;
  final $Res Function(_ProductDraft) _then;

/// Create a copy of ProductDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? desc = null,Object? unitPrice = null,Object? tags = null,Object? images = null,Object? existingImages = null,Object? status = null,Object? options = null,Object? sizes = null,}) {
  return _then(_ProductDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as Map<String, String>,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<XFile>,existingImages: null == existingImages ? _self._existingImages : existingImages // ignore: cast_nullable_to_non_nullable
as List<ProductImageResponse>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductStatus,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<OptionDraft>,sizes: null == sizes ? _self._sizes : sizes // ignore: cast_nullable_to_non_nullable
as List<SizeDraft>,
  ));
}


}

/// @nodoc
mixin _$OptionDraft {

 String get id;// UI id, never sent to the API
 String get name; bool get isRequired; List<OptionItemDraft> get items;
/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionDraftCopyWith<OptionDraft> get copyWith => _$OptionDraftCopyWithImpl<OptionDraft>(this as OptionDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OptionDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,isRequired,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'OptionDraft(id: $id, name: $name, isRequired: $isRequired, items: $items)';
}


}

/// @nodoc
abstract mixin class $OptionDraftCopyWith<$Res>  {
  factory $OptionDraftCopyWith(OptionDraft value, $Res Function(OptionDraft) _then) = _$OptionDraftCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool isRequired, List<OptionItemDraft> items
});




}
/// @nodoc
class _$OptionDraftCopyWithImpl<$Res>
    implements $OptionDraftCopyWith<$Res> {
  _$OptionDraftCopyWithImpl(this._self, this._then);

  final OptionDraft _self;
  final $Res Function(OptionDraft) _then;

/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? isRequired = null,Object? items = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OptionItemDraft>,
  ));
}

}


/// Adds pattern-matching-related methods to [OptionDraft].
extension OptionDraftPatterns on OptionDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OptionDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OptionDraft value)  $default,){
final _that = this;
switch (_that) {
case _OptionDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OptionDraft value)?  $default,){
final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool isRequired,  List<OptionItemDraft> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool isRequired,  List<OptionItemDraft> items)  $default,) {final _that = this;
switch (_that) {
case _OptionDraft():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool isRequired,  List<OptionItemDraft> items)?  $default,) {final _that = this;
switch (_that) {
case _OptionDraft() when $default != null:
return $default(_that.id,_that.name,_that.isRequired,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _OptionDraft implements OptionDraft {
  const _OptionDraft({required this.id, this.name = '', this.isRequired = false, final  List<OptionItemDraft> items = const []}): _items = items;
  

@override final  String id;
// UI id, never sent to the API
@override@JsonKey() final  String name;
@override@JsonKey() final  bool isRequired;
 final  List<OptionItemDraft> _items;
@override@JsonKey() List<OptionItemDraft> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionDraftCopyWith<_OptionDraft> get copyWith => __$OptionDraftCopyWithImpl<_OptionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OptionDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,isRequired,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'OptionDraft(id: $id, name: $name, isRequired: $isRequired, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OptionDraftCopyWith<$Res> implements $OptionDraftCopyWith<$Res> {
  factory _$OptionDraftCopyWith(_OptionDraft value, $Res Function(_OptionDraft) _then) = __$OptionDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool isRequired, List<OptionItemDraft> items
});




}
/// @nodoc
class __$OptionDraftCopyWithImpl<$Res>
    implements _$OptionDraftCopyWith<$Res> {
  __$OptionDraftCopyWithImpl(this._self, this._then);

  final _OptionDraft _self;
  final $Res Function(_OptionDraft) _then;

/// Create a copy of OptionDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? isRequired = null,Object? items = null,}) {
  return _then(_OptionDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OptionItemDraft>,
  ));
}


}

/// @nodoc
mixin _$OptionItemDraft {

 String get id;// UI id, never sent to the API
 String get name;
/// Create a copy of OptionItemDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OptionItemDraftCopyWith<OptionItemDraft> get copyWith => _$OptionItemDraftCopyWithImpl<OptionItemDraft>(this as OptionItemDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OptionItemDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'OptionItemDraft(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $OptionItemDraftCopyWith<$Res>  {
  factory $OptionItemDraftCopyWith(OptionItemDraft value, $Res Function(OptionItemDraft) _then) = _$OptionItemDraftCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$OptionItemDraftCopyWithImpl<$Res>
    implements $OptionItemDraftCopyWith<$Res> {
  _$OptionItemDraftCopyWithImpl(this._self, this._then);

  final OptionItemDraft _self;
  final $Res Function(OptionItemDraft) _then;

/// Create a copy of OptionItemDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OptionItemDraft].
extension OptionItemDraftPatterns on OptionItemDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OptionItemDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OptionItemDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OptionItemDraft value)  $default,){
final _that = this;
switch (_that) {
case _OptionItemDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OptionItemDraft value)?  $default,){
final _that = this;
switch (_that) {
case _OptionItemDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OptionItemDraft() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _OptionItemDraft():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _OptionItemDraft() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _OptionItemDraft implements OptionItemDraft {
  const _OptionItemDraft({required this.id, this.name = ''});
  

@override final  String id;
// UI id, never sent to the API
@override@JsonKey() final  String name;

/// Create a copy of OptionItemDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OptionItemDraftCopyWith<_OptionItemDraft> get copyWith => __$OptionItemDraftCopyWithImpl<_OptionItemDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OptionItemDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'OptionItemDraft(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$OptionItemDraftCopyWith<$Res> implements $OptionItemDraftCopyWith<$Res> {
  factory _$OptionItemDraftCopyWith(_OptionItemDraft value, $Res Function(_OptionItemDraft) _then) = __$OptionItemDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$OptionItemDraftCopyWithImpl<$Res>
    implements _$OptionItemDraftCopyWith<$Res> {
  __$OptionItemDraftCopyWithImpl(this._self, this._then);

  final _OptionItemDraft _self;
  final $Res Function(_OptionItemDraft) _then;

/// Create a copy of OptionItemDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_OptionItemDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SizeDraft {

 String get id; String get name; String get additionalPrice; List<SizeIngredientDraft> get ingredients;
/// Create a copy of SizeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SizeDraftCopyWith<SizeDraft> get copyWith => _$SizeDraftCopyWithImpl<SizeDraft>(this as SizeDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SizeDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.additionalPrice, additionalPrice) || other.additionalPrice == additionalPrice)&&const DeepCollectionEquality().equals(other.ingredients, ingredients));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,additionalPrice,const DeepCollectionEquality().hash(ingredients));

@override
String toString() {
  return 'SizeDraft(id: $id, name: $name, additionalPrice: $additionalPrice, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class $SizeDraftCopyWith<$Res>  {
  factory $SizeDraftCopyWith(SizeDraft value, $Res Function(SizeDraft) _then) = _$SizeDraftCopyWithImpl;
@useResult
$Res call({
 String id, String name, String additionalPrice, List<SizeIngredientDraft> ingredients
});




}
/// @nodoc
class _$SizeDraftCopyWithImpl<$Res>
    implements $SizeDraftCopyWith<$Res> {
  _$SizeDraftCopyWithImpl(this._self, this._then);

  final SizeDraft _self;
  final $Res Function(SizeDraft) _then;

/// Create a copy of SizeDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? additionalPrice = null,Object? ingredients = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,additionalPrice: null == additionalPrice ? _self.additionalPrice : additionalPrice // ignore: cast_nullable_to_non_nullable
as String,ingredients: null == ingredients ? _self.ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<SizeIngredientDraft>,
  ));
}

}


/// Adds pattern-matching-related methods to [SizeDraft].
extension SizeDraftPatterns on SizeDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SizeDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SizeDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SizeDraft value)  $default,){
final _that = this;
switch (_that) {
case _SizeDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SizeDraft value)?  $default,){
final _that = this;
switch (_that) {
case _SizeDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String additionalPrice,  List<SizeIngredientDraft> ingredients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SizeDraft() when $default != null:
return $default(_that.id,_that.name,_that.additionalPrice,_that.ingredients);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String additionalPrice,  List<SizeIngredientDraft> ingredients)  $default,) {final _that = this;
switch (_that) {
case _SizeDraft():
return $default(_that.id,_that.name,_that.additionalPrice,_that.ingredients);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String additionalPrice,  List<SizeIngredientDraft> ingredients)?  $default,) {final _that = this;
switch (_that) {
case _SizeDraft() when $default != null:
return $default(_that.id,_that.name,_that.additionalPrice,_that.ingredients);case _:
  return null;

}
}

}

/// @nodoc


class _SizeDraft implements SizeDraft {
  const _SizeDraft({required this.id, this.name = '', this.additionalPrice = '0', final  List<SizeIngredientDraft> ingredients = const []}): _ingredients = ingredients;
  

@override final  String id;
@override@JsonKey() final  String name;
@override@JsonKey() final  String additionalPrice;
 final  List<SizeIngredientDraft> _ingredients;
@override@JsonKey() List<SizeIngredientDraft> get ingredients {
  if (_ingredients is EqualUnmodifiableListView) return _ingredients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredients);
}


/// Create a copy of SizeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SizeDraftCopyWith<_SizeDraft> get copyWith => __$SizeDraftCopyWithImpl<_SizeDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SizeDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.additionalPrice, additionalPrice) || other.additionalPrice == additionalPrice)&&const DeepCollectionEquality().equals(other._ingredients, _ingredients));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,additionalPrice,const DeepCollectionEquality().hash(_ingredients));

@override
String toString() {
  return 'SizeDraft(id: $id, name: $name, additionalPrice: $additionalPrice, ingredients: $ingredients)';
}


}

/// @nodoc
abstract mixin class _$SizeDraftCopyWith<$Res> implements $SizeDraftCopyWith<$Res> {
  factory _$SizeDraftCopyWith(_SizeDraft value, $Res Function(_SizeDraft) _then) = __$SizeDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String additionalPrice, List<SizeIngredientDraft> ingredients
});




}
/// @nodoc
class __$SizeDraftCopyWithImpl<$Res>
    implements _$SizeDraftCopyWith<$Res> {
  __$SizeDraftCopyWithImpl(this._self, this._then);

  final _SizeDraft _self;
  final $Res Function(_SizeDraft) _then;

/// Create a copy of SizeDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? additionalPrice = null,Object? ingredients = null,}) {
  return _then(_SizeDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,additionalPrice: null == additionalPrice ? _self.additionalPrice : additionalPrice // ignore: cast_nullable_to_non_nullable
as String,ingredients: null == ingredients ? _self._ingredients : ingredients // ignore: cast_nullable_to_non_nullable
as List<SizeIngredientDraft>,
  ));
}


}

/// @nodoc
mixin _$SizeIngredientDraft {

 String get id; String get ingredientId;// '' = not chosen yet
 String get ingredientName;// for display, not sent
 String get unit;// for display, not sent
 String get quantity;
/// Create a copy of SizeIngredientDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SizeIngredientDraftCopyWith<SizeIngredientDraft> get copyWith => _$SizeIngredientDraftCopyWithImpl<SizeIngredientDraft>(this as SizeIngredientDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SizeIngredientDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.ingredientName, ingredientName) || other.ingredientName == ingredientName)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,id,ingredientId,ingredientName,unit,quantity);

@override
String toString() {
  return 'SizeIngredientDraft(id: $id, ingredientId: $ingredientId, ingredientName: $ingredientName, unit: $unit, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $SizeIngredientDraftCopyWith<$Res>  {
  factory $SizeIngredientDraftCopyWith(SizeIngredientDraft value, $Res Function(SizeIngredientDraft) _then) = _$SizeIngredientDraftCopyWithImpl;
@useResult
$Res call({
 String id, String ingredientId, String ingredientName, String unit, String quantity
});




}
/// @nodoc
class _$SizeIngredientDraftCopyWithImpl<$Res>
    implements $SizeIngredientDraftCopyWith<$Res> {
  _$SizeIngredientDraftCopyWithImpl(this._self, this._then);

  final SizeIngredientDraft _self;
  final $Res Function(SizeIngredientDraft) _then;

/// Create a copy of SizeIngredientDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ingredientId = null,Object? ingredientName = null,Object? unit = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,ingredientName: null == ingredientName ? _self.ingredientName : ingredientName // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SizeIngredientDraft].
extension SizeIngredientDraftPatterns on SizeIngredientDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SizeIngredientDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SizeIngredientDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SizeIngredientDraft value)  $default,){
final _that = this;
switch (_that) {
case _SizeIngredientDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SizeIngredientDraft value)?  $default,){
final _that = this;
switch (_that) {
case _SizeIngredientDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String ingredientId,  String ingredientName,  String unit,  String quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SizeIngredientDraft() when $default != null:
return $default(_that.id,_that.ingredientId,_that.ingredientName,_that.unit,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String ingredientId,  String ingredientName,  String unit,  String quantity)  $default,) {final _that = this;
switch (_that) {
case _SizeIngredientDraft():
return $default(_that.id,_that.ingredientId,_that.ingredientName,_that.unit,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String ingredientId,  String ingredientName,  String unit,  String quantity)?  $default,) {final _that = this;
switch (_that) {
case _SizeIngredientDraft() when $default != null:
return $default(_that.id,_that.ingredientId,_that.ingredientName,_that.unit,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _SizeIngredientDraft implements SizeIngredientDraft {
  const _SizeIngredientDraft({required this.id, this.ingredientId = '', this.ingredientName = '', this.unit = '', this.quantity = ''});
  

@override final  String id;
@override@JsonKey() final  String ingredientId;
// '' = not chosen yet
@override@JsonKey() final  String ingredientName;
// for display, not sent
@override@JsonKey() final  String unit;
// for display, not sent
@override@JsonKey() final  String quantity;

/// Create a copy of SizeIngredientDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SizeIngredientDraftCopyWith<_SizeIngredientDraft> get copyWith => __$SizeIngredientDraftCopyWithImpl<_SizeIngredientDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SizeIngredientDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.ingredientId, ingredientId) || other.ingredientId == ingredientId)&&(identical(other.ingredientName, ingredientName) || other.ingredientName == ingredientName)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,id,ingredientId,ingredientName,unit,quantity);

@override
String toString() {
  return 'SizeIngredientDraft(id: $id, ingredientId: $ingredientId, ingredientName: $ingredientName, unit: $unit, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$SizeIngredientDraftCopyWith<$Res> implements $SizeIngredientDraftCopyWith<$Res> {
  factory _$SizeIngredientDraftCopyWith(_SizeIngredientDraft value, $Res Function(_SizeIngredientDraft) _then) = __$SizeIngredientDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, String ingredientId, String ingredientName, String unit, String quantity
});




}
/// @nodoc
class __$SizeIngredientDraftCopyWithImpl<$Res>
    implements _$SizeIngredientDraftCopyWith<$Res> {
  __$SizeIngredientDraftCopyWithImpl(this._self, this._then);

  final _SizeIngredientDraft _self;
  final $Res Function(_SizeIngredientDraft) _then;

/// Create a copy of SizeIngredientDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ingredientId = null,Object? ingredientName = null,Object? unit = null,Object? quantity = null,}) {
  return _then(_SizeIngredientDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ingredientId: null == ingredientId ? _self.ingredientId : ingredientId // ignore: cast_nullable_to_non_nullable
as String,ingredientName: null == ingredientName ? _self.ingredientName : ingredientName // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ImageDraft {

 String get id; XFile get file; String? get uploadId;
/// Create a copy of ImageDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageDraftCopyWith<ImageDraft> get copyWith => _$ImageDraftCopyWithImpl<ImageDraft>(this as ImageDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.file, file) || other.file == file)&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId));
}


@override
int get hashCode => Object.hash(runtimeType,id,file,uploadId);

@override
String toString() {
  return 'ImageDraft(id: $id, file: $file, uploadId: $uploadId)';
}


}

/// @nodoc
abstract mixin class $ImageDraftCopyWith<$Res>  {
  factory $ImageDraftCopyWith(ImageDraft value, $Res Function(ImageDraft) _then) = _$ImageDraftCopyWithImpl;
@useResult
$Res call({
 String id, XFile file, String? uploadId
});




}
/// @nodoc
class _$ImageDraftCopyWithImpl<$Res>
    implements $ImageDraftCopyWith<$Res> {
  _$ImageDraftCopyWithImpl(this._self, this._then);

  final ImageDraft _self;
  final $Res Function(ImageDraft) _then;

/// Create a copy of ImageDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? file = null,Object? uploadId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as XFile,uploadId: freezed == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageDraft].
extension ImageDraftPatterns on ImageDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageDraft value)  $default,){
final _that = this;
switch (_that) {
case _ImageDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ImageDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  XFile file,  String? uploadId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageDraft() when $default != null:
return $default(_that.id,_that.file,_that.uploadId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  XFile file,  String? uploadId)  $default,) {final _that = this;
switch (_that) {
case _ImageDraft():
return $default(_that.id,_that.file,_that.uploadId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  XFile file,  String? uploadId)?  $default,) {final _that = this;
switch (_that) {
case _ImageDraft() when $default != null:
return $default(_that.id,_that.file,_that.uploadId);case _:
  return null;

}
}

}

/// @nodoc


class _ImageDraft implements ImageDraft {
  const _ImageDraft({required this.id, required this.file, this.uploadId});
  

@override final  String id;
@override final  XFile file;
@override final  String? uploadId;

/// Create a copy of ImageDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageDraftCopyWith<_ImageDraft> get copyWith => __$ImageDraftCopyWithImpl<_ImageDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.file, file) || other.file == file)&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId));
}


@override
int get hashCode => Object.hash(runtimeType,id,file,uploadId);

@override
String toString() {
  return 'ImageDraft(id: $id, file: $file, uploadId: $uploadId)';
}


}

/// @nodoc
abstract mixin class _$ImageDraftCopyWith<$Res> implements $ImageDraftCopyWith<$Res> {
  factory _$ImageDraftCopyWith(_ImageDraft value, $Res Function(_ImageDraft) _then) = __$ImageDraftCopyWithImpl;
@override @useResult
$Res call({
 String id, XFile file, String? uploadId
});




}
/// @nodoc
class __$ImageDraftCopyWithImpl<$Res>
    implements _$ImageDraftCopyWith<$Res> {
  __$ImageDraftCopyWithImpl(this._self, this._then);

  final _ImageDraft _self;
  final $Res Function(_ImageDraft) _then;

/// Create a copy of ImageDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? file = null,Object? uploadId = freezed,}) {
  return _then(_ImageDraft(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as XFile,uploadId: freezed == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
