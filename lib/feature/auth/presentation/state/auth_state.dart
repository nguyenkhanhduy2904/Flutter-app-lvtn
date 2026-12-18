import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';

part 'auth_state.freezed.dart';

enum AuthStatus { authenticate, unauthenticate, loading }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.loading) AuthStatus authStatus,
    UserInfoResponse? userInfo,
    StaffInfo? staffInfo,
  }) = _AuthState;
}
