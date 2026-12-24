import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/statistic/data/repo/statistic_repository.dart';
import 'package:restaurant_app_fe/feature/statistic/presentation/state/statistic_state.dart';

final statisticViewModelProvider =
    NotifierProvider.autoDispose<StatisticViewModel, StatisticState>(
      StatisticViewModel.new,
    );

class StatisticViewModel extends Notifier<StatisticState> {
  /// Number of the newest request. The user can change the range while one is
  /// still in flight, so older responses are dropped.
  int _latestRequest = 0;

  @override
  StatisticState build() {
    return StatisticState();
  }

  /// Loads the figures from the start of [fromDay] to the end of [toDay].
  Future<void> getStatistic({
    required DateTime fromDay,
    required DateTime toDay,
  }) async {
    final request = ++_latestRequest;
    final isSameRange = fromDay == state.fromDay && toDay == state.toDay;

    state = state.copyWith(
      loadStatus: StatisticLoadStatus.loading,
      error: null,
      fromDay: fromDay,
      toDay: toDay,
      // keep the figures on refresh, but never show them under another range
      statistic: isSameRange ? state.statistic : null,
    );

    try {
      final repo = ref.read(statisticRepositoryProvider);
      final response = await repo.getStatisticInfo(
        from: DateTime(fromDay.year, fromDay.month, fromDay.day),
        // last millisecond of the chosen day
        to: DateTime(
          toDay.year,
          toDay.month,
          toDay.day + 1,
        ).subtract(const Duration(milliseconds: 1)),
      );
      if (!ref.mounted || request != _latestRequest) return;

      final statistic = response.data;
      if (statistic == null) throw StateError('Empty statistic response');

      state = state.copyWith(
        loadStatus: StatisticLoadStatus.success,
        statistic: statistic,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || request != _latestRequest) return;

      state = state.copyWith(
        loadStatus: StatisticLoadStatus.failure,
        error: "Can't load statistics",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
