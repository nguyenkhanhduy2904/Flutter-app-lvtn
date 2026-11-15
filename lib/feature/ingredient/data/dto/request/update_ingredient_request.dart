import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';

part 'update_ingredient_request.freezed.dart';

part 'update_ingredient_request.g.dart';



@freezed
abstract class UpdateIngredientRequest with _$UpdateIngredientRequest {
  const factory UpdateIngredientRequest({
    String? name,
    String? description,
    String? unit,
    IngredientStatus? status,
  }) = _UpdateIngredientRequest;

  factory UpdateIngredientRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateIngredientRequestFromJson(json);
}
