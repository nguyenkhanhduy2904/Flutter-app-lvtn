// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forgot_password_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ForgotPasswordRequest {

 String get email; String get newPass; ForgotPasswordCode get verifyRequest;
/// Create a copy of ForgotPasswordRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordRequestCopyWith<ForgotPasswordRequest> get copyWith => _$ForgotPasswordRequestCopyWithImpl<ForgotPasswordRequest>(this as ForgotPasswordRequest, _$identity);

  /// Serializes this ForgotPasswordRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordRequest&&(identical(other.email, email) || other.email == email)&&(identical(other.newPass, newPass) || other.newPass == newPass)&&(identical(other.verifyRequest, verifyRequest) || other.verifyRequest == verifyRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,newPass,verifyRequest);

@override
String toString() {
  return 'ForgotPasswordRequest(email: $email, newPass: $newPass, verifyRequest: $verifyRequest)';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordRequestCopyWith<$Res>  {
  factory $ForgotPasswordRequestCopyWith(ForgotPasswordRequest value, $Res Function(ForgotPasswordRequest) _then) = _$ForgotPasswordRequestCopyWithImpl;
@useResult
$Res call({
 String email, String newPass, ForgotPasswordCode verifyRequest
});


$ForgotPasswordCodeCopyWith<$Res> get verifyRequest;

}
/// @nodoc
class _$ForgotPasswordRequestCopyWithImpl<$Res>
    implements $ForgotPasswordRequestCopyWith<$Res> {
  _$ForgotPasswordRequestCopyWithImpl(this._self, this._then);

  final ForgotPasswordRequest _self;
  final $Res Function(ForgotPasswordRequest) _then;

/// Create a copy of ForgotPasswordRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? newPass = null,Object? verifyRequest = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,newPass: null == newPass ? _self.newPass : newPass // ignore: cast_nullable_to_non_nullable
as String,verifyRequest: null == verifyRequest ? _self.verifyRequest : verifyRequest // ignore: cast_nullable_to_non_nullable
as ForgotPasswordCode,
  ));
}
/// Create a copy of ForgotPasswordRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForgotPasswordCodeCopyWith<$Res> get verifyRequest {
  
  return $ForgotPasswordCodeCopyWith<$Res>(_self.verifyRequest, (value) {
    return _then(_self.copyWith(verifyRequest: value));
  });
}
}


/// Adds pattern-matching-related methods to [ForgotPasswordRequest].
extension ForgotPasswordRequestPatterns on ForgotPasswordRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForgotPasswordRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForgotPasswordRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForgotPasswordRequest value)  $default,){
final _that = this;
switch (_that) {
case _ForgotPasswordRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForgotPasswordRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ForgotPasswordRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String newPass,  ForgotPasswordCode verifyRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForgotPasswordRequest() when $default != null:
return $default(_that.email,_that.newPass,_that.verifyRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String newPass,  ForgotPasswordCode verifyRequest)  $default,) {final _that = this;
switch (_that) {
case _ForgotPasswordRequest():
return $default(_that.email,_that.newPass,_that.verifyRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String newPass,  ForgotPasswordCode verifyRequest)?  $default,) {final _that = this;
switch (_that) {
case _ForgotPasswordRequest() when $default != null:
return $default(_that.email,_that.newPass,_that.verifyRequest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ForgotPasswordRequest implements ForgotPasswordRequest {
  const _ForgotPasswordRequest({required this.email, required this.newPass, required this.verifyRequest});
  factory _ForgotPasswordRequest.fromJson(Map<String, dynamic> json) => _$ForgotPasswordRequestFromJson(json);

@override final  String email;
@override final  String newPass;
@override final  ForgotPasswordCode verifyRequest;

/// Create a copy of ForgotPasswordRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForgotPasswordRequestCopyWith<_ForgotPasswordRequest> get copyWith => __$ForgotPasswordRequestCopyWithImpl<_ForgotPasswordRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ForgotPasswordRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForgotPasswordRequest&&(identical(other.email, email) || other.email == email)&&(identical(other.newPass, newPass) || other.newPass == newPass)&&(identical(other.verifyRequest, verifyRequest) || other.verifyRequest == verifyRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,newPass,verifyRequest);

@override
String toString() {
  return 'ForgotPasswordRequest(email: $email, newPass: $newPass, verifyRequest: $verifyRequest)';
}


}

/// @nodoc
abstract mixin class _$ForgotPasswordRequestCopyWith<$Res> implements $ForgotPasswordRequestCopyWith<$Res> {
  factory _$ForgotPasswordRequestCopyWith(_ForgotPasswordRequest value, $Res Function(_ForgotPasswordRequest) _then) = __$ForgotPasswordRequestCopyWithImpl;
@override @useResult
$Res call({
 String email, String newPass, ForgotPasswordCode verifyRequest
});


@override $ForgotPasswordCodeCopyWith<$Res> get verifyRequest;

}
/// @nodoc
class __$ForgotPasswordRequestCopyWithImpl<$Res>
    implements _$ForgotPasswordRequestCopyWith<$Res> {
  __$ForgotPasswordRequestCopyWithImpl(this._self, this._then);

  final _ForgotPasswordRequest _self;
  final $Res Function(_ForgotPasswordRequest) _then;

/// Create a copy of ForgotPasswordRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? newPass = null,Object? verifyRequest = null,}) {
  return _then(_ForgotPasswordRequest(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,newPass: null == newPass ? _self.newPass : newPass // ignore: cast_nullable_to_non_nullable
as String,verifyRequest: null == verifyRequest ? _self.verifyRequest : verifyRequest // ignore: cast_nullable_to_non_nullable
as ForgotPasswordCode,
  ));
}

/// Create a copy of ForgotPasswordRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForgotPasswordCodeCopyWith<$Res> get verifyRequest {
  
  return $ForgotPasswordCodeCopyWith<$Res>(_self.verifyRequest, (value) {
    return _then(_self.copyWith(verifyRequest: value));
  });
}
}


/// @nodoc
mixin _$ForgotPasswordCode {

 String get otp; String get purpose;
/// Create a copy of ForgotPasswordCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordCodeCopyWith<ForgotPasswordCode> get copyWith => _$ForgotPasswordCodeCopyWithImpl<ForgotPasswordCode>(this as ForgotPasswordCode, _$identity);

  /// Serializes this ForgotPasswordCode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordCode&&(identical(other.otp, otp) || other.otp == otp)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,otp,purpose);

@override
String toString() {
  return 'ForgotPasswordCode(otp: $otp, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordCodeCopyWith<$Res>  {
  factory $ForgotPasswordCodeCopyWith(ForgotPasswordCode value, $Res Function(ForgotPasswordCode) _then) = _$ForgotPasswordCodeCopyWithImpl;
@useResult
$Res call({
 String otp, String purpose
});




}
/// @nodoc
class _$ForgotPasswordCodeCopyWithImpl<$Res>
    implements $ForgotPasswordCodeCopyWith<$Res> {
  _$ForgotPasswordCodeCopyWithImpl(this._self, this._then);

  final ForgotPasswordCode _self;
  final $Res Function(ForgotPasswordCode) _then;

/// Create a copy of ForgotPasswordCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? otp = null,Object? purpose = null,}) {
  return _then(_self.copyWith(
otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as String,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ForgotPasswordCode].
extension ForgotPasswordCodePatterns on ForgotPasswordCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForgotPasswordCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForgotPasswordCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForgotPasswordCode value)  $default,){
final _that = this;
switch (_that) {
case _ForgotPasswordCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForgotPasswordCode value)?  $default,){
final _that = this;
switch (_that) {
case _ForgotPasswordCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String otp,  String purpose)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForgotPasswordCode() when $default != null:
return $default(_that.otp,_that.purpose);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String otp,  String purpose)  $default,) {final _that = this;
switch (_that) {
case _ForgotPasswordCode():
return $default(_that.otp,_that.purpose);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String otp,  String purpose)?  $default,) {final _that = this;
switch (_that) {
case _ForgotPasswordCode() when $default != null:
return $default(_that.otp,_that.purpose);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ForgotPasswordCode implements ForgotPasswordCode {
  const _ForgotPasswordCode({required this.otp, this.purpose = 'FORGOT_PASSWORD'});
  factory _ForgotPasswordCode.fromJson(Map<String, dynamic> json) => _$ForgotPasswordCodeFromJson(json);

@override final  String otp;
@override@JsonKey() final  String purpose;

/// Create a copy of ForgotPasswordCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForgotPasswordCodeCopyWith<_ForgotPasswordCode> get copyWith => __$ForgotPasswordCodeCopyWithImpl<_ForgotPasswordCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ForgotPasswordCodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForgotPasswordCode&&(identical(other.otp, otp) || other.otp == otp)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,otp,purpose);

@override
String toString() {
  return 'ForgotPasswordCode(otp: $otp, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class _$ForgotPasswordCodeCopyWith<$Res> implements $ForgotPasswordCodeCopyWith<$Res> {
  factory _$ForgotPasswordCodeCopyWith(_ForgotPasswordCode value, $Res Function(_ForgotPasswordCode) _then) = __$ForgotPasswordCodeCopyWithImpl;
@override @useResult
$Res call({
 String otp, String purpose
});




}
/// @nodoc
class __$ForgotPasswordCodeCopyWithImpl<$Res>
    implements _$ForgotPasswordCodeCopyWith<$Res> {
  __$ForgotPasswordCodeCopyWithImpl(this._self, this._then);

  final _ForgotPasswordCode _self;
  final $Res Function(_ForgotPasswordCode) _then;

/// Create a copy of ForgotPasswordCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? otp = null,Object? purpose = null,}) {
  return _then(_ForgotPasswordCode(
otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as String,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
