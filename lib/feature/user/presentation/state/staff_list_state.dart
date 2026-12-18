import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';

part 'staff_list_state.freezed.dart';

enum StaffListLoadStatus { initial, loading, failure, success }

@freezed
abstract class StaffListState with _$StaffListState {
  const factory StaffListState({
    @Default(StaffListLoadStatus.initial) StaffListLoadStatus status,
    String? errorMessage,
    @Default([]) List<StaffInfo> response,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(1) int totalPage,
  }) = _StaffListState;
}
