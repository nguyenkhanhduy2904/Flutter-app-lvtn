// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistic_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatisticResponse _$StatisticResponseFromJson(
  Map<String, dynamic> json,
) => _StatisticResponse(
  totalRevenue: const DecimalConverter().fromJson(json['totalRevenue'] as num),
  totalProductSold: (json['totalProductSold'] as num).toInt(),
  topProducts:
      (json['topProducts'] as List<dynamic>?)
          ?.map(
            (e) => ProductSummaryResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  cancelledOrder: (json['cancelledOrder'] as num).toInt(),
  completedOrder: (json['completedOrder'] as num).toInt(),
  bestBranch: json['bestBranch'] == null
      ? null
      : BranchInfoResponse.fromJson(json['bestBranch'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StatisticResponseToJson(_StatisticResponse instance) =>
    <String, dynamic>{
      'totalRevenue': const DecimalConverter().toJson(instance.totalRevenue),
      'totalProductSold': instance.totalProductSold,
      'topProducts': instance.topProducts,
      'cancelledOrder': instance.cancelledOrder,
      'completedOrder': instance.completedOrder,
      'bestBranch': instance.bestBranch,
    };
