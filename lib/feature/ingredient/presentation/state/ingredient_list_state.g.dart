// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_list_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IngredientListState _$IngredientListStateFromJson(Map<String, dynamic> json) =>
    _IngredientListState(
      status:
          $enumDecodeNullable(
            _$IngredientListLoadStatusEnumMap,
            json['status'],
          ) ??
          IngredientListLoadStatus.initial,
      ingredients:
          (json['ingredients'] as List<dynamic>?)
              ?.map((e) => IngredientDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
      totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
      searchName: json['searchName'] as String?,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$IngredientListStateToJson(
  _IngredientListState instance,
) => <String, dynamic>{
  'status': _$IngredientListLoadStatusEnumMap[instance.status]!,
  'ingredients': instance.ingredients,
  'page': instance.page,
  'pageSize': instance.pageSize,
  'totalItems': instance.totalItems,
  'searchName': instance.searchName,
  'errorMessage': instance.errorMessage,
};

const _$IngredientListLoadStatusEnumMap = {
  IngredientListLoadStatus.initial: 'initial',
  IngredientListLoadStatus.loading: 'loading',
  IngredientListLoadStatus.success: 'success',
  IngredientListLoadStatus.failure: 'failure',
};
