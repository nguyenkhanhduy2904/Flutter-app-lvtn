import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_ingredient_request.freezed.dart';

part 'create_ingredient_request.g.dart';

@freezed
abstract class CreateIngredientRequest with _$CreateIngredientRequest {
  const factory CreateIngredientRequest({
    required String name,
    String? description,
    required String unit,
  }) = _CreateIngredientRequest;

  factory CreateIngredientRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateIngredientRequestFromJson(json);
}
