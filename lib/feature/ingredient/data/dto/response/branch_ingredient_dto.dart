import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'branch_ingredient_dto.freezed.dart';
part 'branch_ingredient_dto.g.dart';

@freezed
abstract class BranchIngredientDto with _$BranchIngredientDto {
  const factory BranchIngredientDto({
    required IngredientDto ingredient,
    @DecimalConverter() required Decimal quantity,
    required String status,
  }) = _BranchIngredientDto;

  factory BranchIngredientDto.fromJson(Map<String, dynamic> json) =>
      _$BranchIngredientDtoFromJson(json);
}
