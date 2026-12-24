import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';

/// Translated text for a failed request. The server's `message` is English only,
/// so it is never shown; its `code` and `params` are translated instead.
String apiErrorText(AppLocalizations l10n, Object? error) {
  if (error is! DioException) return l10n.api_error_internal_error;

  final response = error.response;
  if (response == null) {
    return switch (error.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => l10n.api_error_network,
      _ => l10n.api_error_internal_error,
    };
  }

  final body = response.data;
  if (body is! Map) return l10n.api_error_internal_error;

  final code = body['code'];
  if (code == 'VALIDATION_FAILED') {
    return _validationText(l10n, body['fields']);
  }
  final params = body['params'];
  return _codeText(l10n, code, params is Map ? params : const {});
}

String _codeText(
  AppLocalizations l10n,
  Object? code,
  Map<dynamic, dynamic> params,
) {
  String field() => _fieldLabel(l10n, params['field']);
  Object param(String name) => params[name] ?? '';

  return switch (code) {
    'VALIDATION_FAILED' => l10n.api_error_validation_failed,
    'MALFORMED_REQUEST' => l10n.api_error_malformed_request,
    'SIGN_IN_REQUIRED' => l10n.api_error_sign_in_required,
    'ACCESS_DENIED' => l10n.api_error_access_denied,
    'ENDPOINT_NOT_FOUND' => l10n.api_error_endpoint_not_found,
    'METHOD_NOT_ALLOWED' => l10n.api_error_method_not_allowed,
    'INTERNAL_ERROR' => l10n.api_error_internal_error,
    'FIELD_REQUIRED' => l10n.api_error_field_required(field()),
    'FIELD_TOO_LONG' => l10n.api_error_field_too_long(field(), param('max')),
    'VALUE_MUST_BE_POSITIVE' => l10n.api_error_value_must_be_positive(field()),
    'INVALID_DATE_RANGE' => l10n.api_error_invalid_date_range,
    'DATE_IN_PAST' => l10n.api_error_date_in_past(field()),
    'INVALID_CREDENTIALS' => l10n.api_error_invalid_credentials,
    'ACCOUNT_DISABLED' => l10n.api_error_account_disabled,
    'INVALID_REFRESH_TOKEN' => l10n.api_error_invalid_refresh_token,
    'REFRESH_TOKEN_EXPIRED' => l10n.api_error_refresh_token_expired,
    'EMAIL_ALREADY_EXISTS' => l10n.api_error_email_already_exists,
    'EMAIL_NOT_FOUND' => l10n.api_error_email_not_found,
    'EMAIL_NOT_VERIFIED' => l10n.api_error_email_not_verified,
    'LOCAL_CREDENTIAL_NOT_FOUND' => l10n.api_error_local_credential_not_found,
    'INCORRECT_OLD_PASSWORD' => l10n.api_error_incorrect_old_password,
    'OTP_INVALID' => l10n.api_error_otp_invalid,
    'OTP_EXPIRED' => l10n.api_error_otp_expired,
    'USER_NOT_FOUND' => l10n.api_error_user_not_found,
    'STAFF_NOT_FOUND' => l10n.api_error_staff_not_found,
    'ADDRESS_NOT_FOUND' => l10n.api_error_address_not_found,
    'BRANCH_NOT_FOUND' => l10n.api_error_branch_not_found,
    'INGREDIENT_NOT_FOUND' => l10n.api_error_ingredient_not_found,
    'PRODUCT_NOT_FOUND' => l10n.api_error_product_not_found,
    'TAG_NOT_FOUND' => l10n.api_error_tag_not_found,
    'ORDER_NOT_FOUND' => l10n.api_error_order_not_found,
    'ORDER_ITEM_NOT_FOUND' => l10n.api_error_order_item_not_found,
    'COMPLAINT_NOT_FOUND' => l10n.api_error_complaint_not_found,
    'UPLOAD_NOT_FOUND' => l10n.api_error_upload_not_found,
    'VOUCHER_NOT_FOUND' => l10n.api_error_voucher_not_found,
    'INGREDIENT_ALREADY_EXISTS' => l10n.api_error_ingredient_already_exists,
    'INSUFFICIENT_STOCK' => l10n.api_error_insufficient_stock,
    'TAG_ALREADY_EXISTS' => l10n.api_error_tag_already_exists,
    'EXCLUDED_BRANCHES_REQUIRED' => l10n.api_error_excluded_branches_required,
    'DATE_RANGE_REQUIRED' => l10n.api_error_date_range_required,
    'ORDER_NOT_READY' => l10n.api_error_order_not_ready,
    'ORDER_CANNOT_BE_CANCELLED' => l10n.api_error_order_cannot_be_cancelled,
    'ORDER_STATUS_CHANGE_NOT_ALLOWED' =>
      l10n.api_error_order_status_change_not_allowed,
    'ORDER_NOT_PAID' => l10n.api_error_order_not_paid,
    'COMPLAINT_WINDOW_CLOSED' => l10n.api_error_complaint_window_closed,
    'REVIEW_EMPTY' => l10n.api_error_review_empty,
    'REVIEW_DUPLICATE_ITEM' => l10n.api_error_review_duplicate_item,
    'REVIEW_RATING_OUT_OF_RANGE' => l10n.api_error_review_rating_out_of_range(
      param('max'),
      param('min'),
    ),
    'REVIEW_ORDER_NOT_COMPLETED' => l10n.api_error_review_order_not_completed,
    'REVIEW_ALREADY_POSTED' => l10n.api_error_review_already_posted,
    'UNSUPPORTED_IMAGE_TYPE' => l10n.api_error_unsupported_image_type(
      param('fileName'),
    ),
    'FILE_TOO_LARGE' => l10n.api_error_file_too_large(
      param('fileName'),
      param('maxMb'),
    ),
    'UPLOAD_NOT_OWNED' => l10n.api_error_upload_not_owned,
    'NOTHING_TO_UPDATE' => l10n.api_error_nothing_to_update,
    'INVALID_STATUS' => l10n.api_error_invalid_status,
    'VOUCHER_CODE_ALREADY_EXISTS' => l10n.api_error_voucher_code_already_exists,
    'VOUCHER_ALREADY_CLAIMED' => l10n.api_error_voucher_already_claimed,
    'VOUCHER_CLAIM_LIMIT_REACHED' => l10n.api_error_voucher_claim_limit_reached,
    'VOUCHER_EXPIRED' => l10n.api_error_voucher_expired,
    'VOUCHER_INACTIVE' => l10n.api_error_voucher_inactive,
    'VOUCHER_NOT_OWNED' => l10n.api_error_voucher_not_owned,
    'VOUCHER_NOT_USABLE' => l10n.api_error_voucher_not_usable,
    'UNSUPPORTED_VOUCHER_TYPE' => l10n.api_error_unsupported_voucher_type,
    'VOUCHER_TARGET_MISMATCH' => l10n.api_error_voucher_target_mismatch,
    'INVALID_VOUCHER_PARAMS' => l10n.api_error_invalid_voucher_params,
    // no code, or one this version of the app doesn't know yet
    _ => l10n.api_error_internal_error,
  };
}

/// One line for each invalid field.
String _validationText(AppLocalizations l10n, Object? fields) {
  if (fields is! List || fields.isEmpty) {
    return l10n.api_error_validation_failed;
  }
  final lines = <String>{
    for (final entry in fields.whereType<Map<dynamic, dynamic>>())
      _ruleText(l10n, entry),
  };
  return lines.isEmpty ? l10n.api_error_validation_failed : lines.join('\n');
}

String _ruleText(AppLocalizations l10n, Map<dynamic, dynamic> entry) {
  final field = _fieldLabel(l10n, entry['field']);
  final rule = entry['rule'];
  final raw = entry['params'];
  final params = raw is Map ? raw : const <dynamic, dynamic>{};
  final min = params['min'];
  final max = params['max'];
  final value = params['value'];

  switch (rule) {
    case 'NotBlank' || 'NotNull' || 'NotEmpty':
      return l10n.api_rule_required(field);
    case 'Email':
      return l10n.api_rule_email;
    case 'Size' when min is int && max is int:
      // 2147483647 is the server's "no upper limit"
      return min > 0 && max < 2147483647
          ? l10n.api_rule_size(field, max, min)
          : max < 2147483647
          ? l10n.api_rule_max_length(field, max)
          : l10n.api_rule_invalid(field);
    case 'Min' || 'DecimalMin' when value != null:
      return l10n.api_rule_min(field, value);
    case 'Max' || 'DecimalMax' when value != null:
      return l10n.api_rule_max(field, value);
    case 'Positive':
      return l10n.api_rule_positive(field);
    default:
      return l10n.api_rule_invalid(field);
  }
}

/// The name of a request field. A list or map entry such as `tagIds[0]` uses the
/// name before the bracket.
String _fieldLabel(AppLocalizations l10n, Object? field) {
  final name = field?.toString().split(RegExp(r'[\[.<]')).first;
  return switch (name) {
    'email' => l10n.api_field_email,
    'password' => l10n.api_field_password,
    'oldPass' => l10n.api_field_oldPass,
    'newPass' => l10n.api_field_newPass,
    'displayName' => l10n.api_field_displayName,
    'phone' => l10n.api_field_phone,
    'gender' => l10n.api_field_gender,
    'name' => l10n.api_field_name,
    'description' => l10n.api_field_description,
    'address' => l10n.api_field_address,
    'longitude' => l10n.api_field_longitude,
    'latitude' => l10n.api_field_latitude,
    'unit' => l10n.api_field_unit,
    'quantity' => l10n.api_field_quantity,
    'amount' => l10n.api_field_amount,
    'unitPrice' => l10n.api_field_unitPrice,
    'tagIds' => l10n.api_field_tagIds,
    'images' => l10n.api_field_images,
    'code' => l10n.api_field_code,
    'voucherName' => l10n.api_field_voucherName,
    'maxClaim' => l10n.api_field_maxClaim,
    'startAt' => l10n.api_field_startAt,
    'endAt' => l10n.api_field_endAt,
    'comment' => l10n.api_field_comment,
    'orderItemId' => l10n.api_field_orderItemId,
    'fromLastDays' => l10n.api_field_fromLastDays,
    _ => l10n.api_field_unknown,
  };
}
