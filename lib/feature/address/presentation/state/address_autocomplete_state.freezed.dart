// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'address_autocomplete_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddressAutocompleteState {

 AddressSearchStatus get status; String get query; String? get errorMessage; List<Address> get addresses;
/// Create a copy of AddressAutocompleteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressAutocompleteStateCopyWith<AddressAutocompleteState> get copyWith => _$AddressAutocompleteStateCopyWithImpl<AddressAutocompleteState>(this as AddressAutocompleteState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressAutocompleteState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.addresses, addresses));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,errorMessage,const DeepCollectionEquality().hash(addresses));

@override
String toString() {
  return 'AddressAutocompleteState(status: $status, query: $query, errorMessage: $errorMessage, addresses: $addresses)';
}


}

/// @nodoc
abstract mixin class $AddressAutocompleteStateCopyWith<$Res>  {
  factory $AddressAutocompleteStateCopyWith(AddressAutocompleteState value, $Res Function(AddressAutocompleteState) _then) = _$AddressAutocompleteStateCopyWithImpl;
@useResult
$Res call({
 AddressSearchStatus status, String query, String? errorMessage, List<Address> addresses
});




}
/// @nodoc
class _$AddressAutocompleteStateCopyWithImpl<$Res>
    implements $AddressAutocompleteStateCopyWith<$Res> {
  _$AddressAutocompleteStateCopyWithImpl(this._self, this._then);

  final AddressAutocompleteState _self;
  final $Res Function(AddressAutocompleteState) _then;

/// Create a copy of AddressAutocompleteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,Object? errorMessage = freezed,Object? addresses = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddressSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,addresses: null == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<Address>,
  ));
}

}


/// Adds pattern-matching-related methods to [AddressAutocompleteState].
extension AddressAutocompleteStatePatterns on AddressAutocompleteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressAutocompleteState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressAutocompleteState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressAutocompleteState value)  $default,){
final _that = this;
switch (_that) {
case _AddressAutocompleteState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressAutocompleteState value)?  $default,){
final _that = this;
switch (_that) {
case _AddressAutocompleteState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AddressSearchStatus status,  String query,  String? errorMessage,  List<Address> addresses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressAutocompleteState() when $default != null:
return $default(_that.status,_that.query,_that.errorMessage,_that.addresses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AddressSearchStatus status,  String query,  String? errorMessage,  List<Address> addresses)  $default,) {final _that = this;
switch (_that) {
case _AddressAutocompleteState():
return $default(_that.status,_that.query,_that.errorMessage,_that.addresses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AddressSearchStatus status,  String query,  String? errorMessage,  List<Address> addresses)?  $default,) {final _that = this;
switch (_that) {
case _AddressAutocompleteState() when $default != null:
return $default(_that.status,_that.query,_that.errorMessage,_that.addresses);case _:
  return null;

}
}

}

/// @nodoc


class _AddressAutocompleteState implements AddressAutocompleteState {
  const _AddressAutocompleteState({this.status = AddressSearchStatus.initial, this.query = '', this.errorMessage, final  List<Address> addresses = const []}): _addresses = addresses;
  

@override@JsonKey() final  AddressSearchStatus status;
@override@JsonKey() final  String query;
@override final  String? errorMessage;
 final  List<Address> _addresses;
@override@JsonKey() List<Address> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}


/// Create a copy of AddressAutocompleteState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressAutocompleteStateCopyWith<_AddressAutocompleteState> get copyWith => __$AddressAutocompleteStateCopyWithImpl<_AddressAutocompleteState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressAutocompleteState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._addresses, _addresses));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,errorMessage,const DeepCollectionEquality().hash(_addresses));

@override
String toString() {
  return 'AddressAutocompleteState(status: $status, query: $query, errorMessage: $errorMessage, addresses: $addresses)';
}


}

/// @nodoc
abstract mixin class _$AddressAutocompleteStateCopyWith<$Res> implements $AddressAutocompleteStateCopyWith<$Res> {
  factory _$AddressAutocompleteStateCopyWith(_AddressAutocompleteState value, $Res Function(_AddressAutocompleteState) _then) = __$AddressAutocompleteStateCopyWithImpl;
@override @useResult
$Res call({
 AddressSearchStatus status, String query, String? errorMessage, List<Address> addresses
});




}
/// @nodoc
class __$AddressAutocompleteStateCopyWithImpl<$Res>
    implements _$AddressAutocompleteStateCopyWith<$Res> {
  __$AddressAutocompleteStateCopyWithImpl(this._self, this._then);

  final _AddressAutocompleteState _self;
  final $Res Function(_AddressAutocompleteState) _then;

/// Create a copy of AddressAutocompleteState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,Object? errorMessage = freezed,Object? addresses = null,}) {
  return _then(_AddressAutocompleteState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AddressSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,addresses: null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<Address>,
  ));
}


}

// dart format on
