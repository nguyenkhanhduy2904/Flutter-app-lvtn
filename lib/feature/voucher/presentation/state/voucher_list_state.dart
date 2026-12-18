import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';

part 'voucher_list_state.freezed.dart';

enum VoucherListLoadStatus { initial, loading, success, failure }

@freezed
abstract class VoucherListState with _$VoucherListState {
  const factory VoucherListState({
    @Default(VoucherListLoadStatus.initial) VoucherListLoadStatus listStatus,
    String? errorMessage,
    @Default([]) List<VoucherResponse> vouchers,
    @Default(20) int pageSize,
    @Default(0) int currentPage,
    @Default(0) int totalPage,
    String? status,
  }) = _VoucherListState;
}
