// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_ingredient_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImportIngredientState _$ImportIngredientStateFromJson(
  Map<String, dynamic> json,
) => _ImportIngredientState(
  importStatus:
      $enumDecodeNullable(
        _$ImportIngredientSubmitStatusEnumMap,
        json['importStatus'],
      ) ??
      ImportIngredientSubmitStatus.idle,
  errorMessage: json['errorMessage'] as String?,
  response: json['response'] == null
      ? null
      : IngredientDto.fromJson(json['response'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ImportIngredientStateToJson(
  _ImportIngredientState instance,
) => <String, dynamic>{
  'importStatus': _$ImportIngredientSubmitStatusEnumMap[instance.importStatus]!,
  'errorMessage': instance.errorMessage,
  'response': instance.response,
};

const _$ImportIngredientSubmitStatusEnumMap = {
  ImportIngredientSubmitStatus.idle: 'idle',
  ImportIngredientSubmitStatus.submitting: 'submitting',
  ImportIngredientSubmitStatus.success: 'success',
  ImportIngredientSubmitStatus.failure: 'failure',
};
