import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';


part 'ingredient_dto.freezed.dart';

part 'ingredient_dto.g.dart';



@freezed
abstract class IngredientDto with _$IngredientDto {
  const factory IngredientDto({
    required String id,
    required String name,
    required String description,
    required String unit,
    IngredientStatus? status,
  }) = _IngredientDto;

  factory IngredientDto.fromJson(Map<String, dynamic> json) =>
      _$IngredientDtoFromJson(json);
}
