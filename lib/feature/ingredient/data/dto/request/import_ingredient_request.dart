import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'import_ingredient_request.freezed.dart';
part 'import_ingredient_request.g.dart';

@freezed
abstract class ImportIngredientRequest with _$ImportIngredientRequest {
  const factory ImportIngredientRequest({
    required String ingredientId,
    required String branchId,
    @DecimalConverter() required Decimal quantity,
  }) = _ImportIngredientRequest;

  factory ImportIngredientRequest.fromJson(Map<String, dynamic> json) =>
      _$ImportIngredientRequestFromJson(json);
}
