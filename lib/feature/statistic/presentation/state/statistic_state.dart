import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/statistic/data/dto/response/statistic_response.dart';

part 'statistic_state.freezed.dart';

enum StatisticLoadStatus { initial, loading, success, failure }

@freezed
abstract class StatisticState with _$StatisticState {
  const factory StatisticState({
    @Default(StatisticLoadStatus.initial) StatisticLoadStatus loadStatus,
    String? error,

    /// First and last day of the requested range (local, both included).
    DateTime? fromDay,
    DateTime? toDay,

    /// Figures for [fromDay] to [toDay], null until they have loaded.
    StatisticResponse? statistic,
  }) = _StatisticState;
}
