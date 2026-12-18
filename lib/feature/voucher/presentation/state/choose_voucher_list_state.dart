import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/pickable_voucher.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';

part 'choose_voucher_list_state.freezed.dart';

enum ChooseVoucherListLoadStatus { initial, loading, success, failure }

@freezed
abstract class ChooseVoucherListState with _$ChooseVoucherListState {
  const factory ChooseVoucherListState({
    @Default(ChooseVoucherListLoadStatus.initial)
    ChooseVoucherListLoadStatus listStatus,
    String? errorMessage,
    @Default([]) List<PickableVoucher> pickableVoucher,
    @Default(20) int pageSize,
    @Default(0) int currentPage,
    @Default(0) int totalPage,

    VoucherResponse? orderVoucher,
    VoucherResponse? deliveryVoucher,
  }) = _ChooseVoucherListState;
}
