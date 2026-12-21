import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_request.freezed.dart';
part 'address_request.g.dart';

@freezed
abstract class AddressRequest with _$AddressRequest {
  const factory AddressRequest({
    required String address,
    required double longitude,
    required double latitude,
    required String name,
    bool? isDefault,
  }) = _AddressRequest;

  factory AddressRequest.fromJson(Map<String, dynamic> json) =>
      _$AddressRequestFromJson(json);
}
