// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_search_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSearchState _$ProductSearchStateFromJson(Map<String, dynamic> json) =>
    _ProductSearchState(
      status:
          $enumDecodeNullable(_$ProductSearchStatusEnumMap, json['status']) ??
          ProductSearchStatus.initial,
      query: json['query'] as String? ?? '',
      results:
          (json['results'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ProductSummaryResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$ProductSearchStateToJson(_ProductSearchState instance) =>
    <String, dynamic>{
      'status': _$ProductSearchStatusEnumMap[instance.status]!,
      'query': instance.query,
      'results': instance.results,
      'errorMessage': instance.errorMessage,
    };

const _$ProductSearchStatusEnumMap = {
  ProductSearchStatus.initial: 'initial',
  ProductSearchStatus.loading: 'loading',
  ProductSearchStatus.success: 'success',
  ProductSearchStatus.failure: 'failure',
};
