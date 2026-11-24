import 'package:freezed_annotation/freezed_annotation.dart';

part 'ingredient_list_request.freezed.dart';
part 'ingredient_list_request.g.dart';

@freezed
abstract class IngredientListRequest with _$IngredientListRequest {
  const factory IngredientListRequest({
    @Default([]) List<String> ingredientIds,
  }) = _IngredientListRequest;

  factory IngredientListRequest.fromJson(Map<String, dynamic> json) =>
      _$IngredientListRequestFromJson(json);
}
