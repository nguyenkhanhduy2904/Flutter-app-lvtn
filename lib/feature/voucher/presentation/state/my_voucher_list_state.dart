import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';

part 'my_voucher_list_state.freezed.dart';

enum MyVoucherListLoadStatus { initial, loading, success, failure }

@freezed
abstract class MyVoucherListState with _$MyVoucherListState {
  const factory MyVoucherListState({
    @Default(MyVoucherListLoadStatus.initial)
    MyVoucherListLoadStatus listStatus,
    String? errorMessage,
    @Default([]) List<VoucherResponse> myVouchers,
    @Default(20) int pageSize,
    @Default(0) int currentPage,
    @Default(0) int totalPage,
    String? status,
  }) = _MyVoucherListState;
}
