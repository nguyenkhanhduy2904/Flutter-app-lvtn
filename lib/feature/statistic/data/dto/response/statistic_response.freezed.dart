// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistic_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatisticResponse {

/// Sum of the final price of completed orders.
@DecimalConverter() Decimal get totalRevenue;/// Total item quantity in completed orders (not distinct products).
 int get totalProductSold;/// Up to 5 products, best seller first. Sold quantity is not returned.
 List<ProductSummaryResponse> get topProducts;/// Number of cancelled orders.
 int get cancelledOrder;/// Number of completed orders.
 int get completedOrder;/// Branch with the highest revenue, null when nothing was completed.
 BranchInfoResponse? get bestBranch;
/// Create a copy of StatisticResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticResponseCopyWith<StatisticResponse> get copyWith => _$StatisticResponseCopyWithImpl<StatisticResponse>(this as StatisticResponse, _$identity);

  /// Serializes this StatisticResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticResponse&&(identical(other.totalRevenue, totalRevenue) || other.totalRevenue == totalRevenue)&&(identical(other.totalProductSold, totalProductSold) || other.totalProductSold == totalProductSold)&&const DeepCollectionEquality().equals(other.topProducts, topProducts)&&(identical(other.cancelledOrder, cancelledOrder) || other.cancelledOrder == cancelledOrder)&&(identical(other.completedOrder, completedOrder) || other.completedOrder == completedOrder)&&(identical(other.bestBranch, bestBranch) || other.bestBranch == bestBranch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRevenue,totalProductSold,const DeepCollectionEquality().hash(topProducts),cancelledOrder,completedOrder,bestBranch);

@override
String toString() {
  return 'StatisticResponse(totalRevenue: $totalRevenue, totalProductSold: $totalProductSold, topProducts: $topProducts, cancelledOrder: $cancelledOrder, completedOrder: $completedOrder, bestBranch: $bestBranch)';
}


}

/// @nodoc
abstract mixin class $StatisticResponseCopyWith<$Res>  {
  factory $StatisticResponseCopyWith(StatisticResponse value, $Res Function(StatisticResponse) _then) = _$StatisticResponseCopyWithImpl;
@useResult
$Res call({
@DecimalConverter() Decimal totalRevenue, int totalProductSold, List<ProductSummaryResponse> topProducts, int cancelledOrder, int completedOrder, BranchInfoResponse? bestBranch
});


$BranchInfoResponseCopyWith<$Res>? get bestBranch;

}
/// @nodoc
class _$StatisticResponseCopyWithImpl<$Res>
    implements $StatisticResponseCopyWith<$Res> {
  _$StatisticResponseCopyWithImpl(this._self, this._then);

  final StatisticResponse _self;
  final $Res Function(StatisticResponse) _then;

/// Create a copy of StatisticResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRevenue = null,Object? totalProductSold = null,Object? topProducts = null,Object? cancelledOrder = null,Object? completedOrder = null,Object? bestBranch = freezed,}) {
  return _then(_self.copyWith(
totalRevenue: null == totalRevenue ? _self.totalRevenue : totalRevenue // ignore: cast_nullable_to_non_nullable
as Decimal,totalProductSold: null == totalProductSold ? _self.totalProductSold : totalProductSold // ignore: cast_nullable_to_non_nullable
as int,topProducts: null == topProducts ? _self.topProducts : topProducts // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,cancelledOrder: null == cancelledOrder ? _self.cancelledOrder : cancelledOrder // ignore: cast_nullable_to_non_nullable
as int,completedOrder: null == completedOrder ? _self.completedOrder : completedOrder // ignore: cast_nullable_to_non_nullable
as int,bestBranch: freezed == bestBranch ? _self.bestBranch : bestBranch // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse?,
  ));
}
/// Create a copy of StatisticResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res>? get bestBranch {
    if (_self.bestBranch == null) {
    return null;
  }

  return $BranchInfoResponseCopyWith<$Res>(_self.bestBranch!, (value) {
    return _then(_self.copyWith(bestBranch: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatisticResponse].
extension StatisticResponsePatterns on StatisticResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticResponse value)  $default,){
final _that = this;
switch (_that) {
case _StatisticResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticResponse value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DecimalConverter()  Decimal totalRevenue,  int totalProductSold,  List<ProductSummaryResponse> topProducts,  int cancelledOrder,  int completedOrder,  BranchInfoResponse? bestBranch)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticResponse() when $default != null:
return $default(_that.totalRevenue,_that.totalProductSold,_that.topProducts,_that.cancelledOrder,_that.completedOrder,_that.bestBranch);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DecimalConverter()  Decimal totalRevenue,  int totalProductSold,  List<ProductSummaryResponse> topProducts,  int cancelledOrder,  int completedOrder,  BranchInfoResponse? bestBranch)  $default,) {final _that = this;
switch (_that) {
case _StatisticResponse():
return $default(_that.totalRevenue,_that.totalProductSold,_that.topProducts,_that.cancelledOrder,_that.completedOrder,_that.bestBranch);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DecimalConverter()  Decimal totalRevenue,  int totalProductSold,  List<ProductSummaryResponse> topProducts,  int cancelledOrder,  int completedOrder,  BranchInfoResponse? bestBranch)?  $default,) {final _that = this;
switch (_that) {
case _StatisticResponse() when $default != null:
return $default(_that.totalRevenue,_that.totalProductSold,_that.topProducts,_that.cancelledOrder,_that.completedOrder,_that.bestBranch);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatisticResponse implements StatisticResponse {
  const _StatisticResponse({@DecimalConverter() required this.totalRevenue, required this.totalProductSold, final  List<ProductSummaryResponse> topProducts = const [], required this.cancelledOrder, required this.completedOrder, this.bestBranch}): _topProducts = topProducts;
  factory _StatisticResponse.fromJson(Map<String, dynamic> json) => _$StatisticResponseFromJson(json);

/// Sum of the final price of completed orders.
@override@DecimalConverter() final  Decimal totalRevenue;
/// Total item quantity in completed orders (not distinct products).
@override final  int totalProductSold;
/// Up to 5 products, best seller first. Sold quantity is not returned.
 final  List<ProductSummaryResponse> _topProducts;
/// Up to 5 products, best seller first. Sold quantity is not returned.
@override@JsonKey() List<ProductSummaryResponse> get topProducts {
  if (_topProducts is EqualUnmodifiableListView) return _topProducts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topProducts);
}

/// Number of cancelled orders.
@override final  int cancelledOrder;
/// Number of completed orders.
@override final  int completedOrder;
/// Branch with the highest revenue, null when nothing was completed.
@override final  BranchInfoResponse? bestBranch;

/// Create a copy of StatisticResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticResponseCopyWith<_StatisticResponse> get copyWith => __$StatisticResponseCopyWithImpl<_StatisticResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatisticResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticResponse&&(identical(other.totalRevenue, totalRevenue) || other.totalRevenue == totalRevenue)&&(identical(other.totalProductSold, totalProductSold) || other.totalProductSold == totalProductSold)&&const DeepCollectionEquality().equals(other._topProducts, _topProducts)&&(identical(other.cancelledOrder, cancelledOrder) || other.cancelledOrder == cancelledOrder)&&(identical(other.completedOrder, completedOrder) || other.completedOrder == completedOrder)&&(identical(other.bestBranch, bestBranch) || other.bestBranch == bestBranch));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRevenue,totalProductSold,const DeepCollectionEquality().hash(_topProducts),cancelledOrder,completedOrder,bestBranch);

@override
String toString() {
  return 'StatisticResponse(totalRevenue: $totalRevenue, totalProductSold: $totalProductSold, topProducts: $topProducts, cancelledOrder: $cancelledOrder, completedOrder: $completedOrder, bestBranch: $bestBranch)';
}


}

/// @nodoc
abstract mixin class _$StatisticResponseCopyWith<$Res> implements $StatisticResponseCopyWith<$Res> {
  factory _$StatisticResponseCopyWith(_StatisticResponse value, $Res Function(_StatisticResponse) _then) = __$StatisticResponseCopyWithImpl;
@override @useResult
$Res call({
@DecimalConverter() Decimal totalRevenue, int totalProductSold, List<ProductSummaryResponse> topProducts, int cancelledOrder, int completedOrder, BranchInfoResponse? bestBranch
});


@override $BranchInfoResponseCopyWith<$Res>? get bestBranch;

}
/// @nodoc
class __$StatisticResponseCopyWithImpl<$Res>
    implements _$StatisticResponseCopyWith<$Res> {
  __$StatisticResponseCopyWithImpl(this._self, this._then);

  final _StatisticResponse _self;
  final $Res Function(_StatisticResponse) _then;

/// Create a copy of StatisticResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRevenue = null,Object? totalProductSold = null,Object? topProducts = null,Object? cancelledOrder = null,Object? completedOrder = null,Object? bestBranch = freezed,}) {
  return _then(_StatisticResponse(
totalRevenue: null == totalRevenue ? _self.totalRevenue : totalRevenue // ignore: cast_nullable_to_non_nullable
as Decimal,totalProductSold: null == totalProductSold ? _self.totalProductSold : totalProductSold // ignore: cast_nullable_to_non_nullable
as int,topProducts: null == topProducts ? _self._topProducts : topProducts // ignore: cast_nullable_to_non_nullable
as List<ProductSummaryResponse>,cancelledOrder: null == cancelledOrder ? _self.cancelledOrder : cancelledOrder // ignore: cast_nullable_to_non_nullable
as int,completedOrder: null == completedOrder ? _self.completedOrder : completedOrder // ignore: cast_nullable_to_non_nullable
as int,bestBranch: freezed == bestBranch ? _self.bestBranch : bestBranch // ignore: cast_nullable_to_non_nullable
as BranchInfoResponse?,
  ));
}

/// Create a copy of StatisticResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BranchInfoResponseCopyWith<$Res>? get bestBranch {
    if (_self.bestBranch == null) {
    return null;
  }

  return $BranchInfoResponseCopyWith<$Res>(_self.bestBranch!, (value) {
    return _then(_self.copyWith(bestBranch: value));
  });
}
}

// dart format on
