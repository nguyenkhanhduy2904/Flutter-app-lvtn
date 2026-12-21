import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'address_response.freezed.dart';
part 'address_response.g.dart';

@freezed
abstract class AddressResponse with _$AddressResponse {
  const factory AddressResponse({
    required String id,
    required String name,
    required String address,
    required bool isDefault,
    @DecimalConverter() required Decimal longitude,
    @DecimalConverter() required Decimal latitude,
  }) = _AddressResponse;

  factory AddressResponse.fromJson(Map<String, dynamic> json) =>
      _$AddressResponseFromJson(json);
}
