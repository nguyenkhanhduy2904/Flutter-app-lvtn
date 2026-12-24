import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';

part 'address_setting_state.freezed.dart';

enum AddressSettingStatus { initial, submitting, failure, success }

@freezed
abstract class AddressSettingState with _$AddressSettingState {
  const factory AddressSettingState({
    @Default(AddressSettingStatus.initial) AddressSettingStatus status,
    Object? errorMessage,
    UserInfoResponse? response,
  }) = _AddressSettingState;
}
