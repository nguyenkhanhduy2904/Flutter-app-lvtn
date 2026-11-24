import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
part 'tag_submit_form_state.freezed.dart';

@freezed
abstract class TagSubmitFormState with _$TagSubmitFormState {
  const factory TagSubmitFormState({
    @Default(TagSubmitStatus.idle) TagSubmitStatus status,
    String? errorMessage,
    TagResponse? tagResponse,
  }) = _TagSubmitFormState;
}
