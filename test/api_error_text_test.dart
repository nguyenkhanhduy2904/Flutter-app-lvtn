import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/api_error_text.dart';

DioException _failed(Object? body) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    response: Response(requestOptions: options, data: body),
  );
}

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final vi = lookupAppLocalizations(const Locale('vi'));

  test('translates a code and fills its params', () {
    final error = _failed({
      'code': 'FIELD_TOO_LONG',
      'params': {'field': 'voucherName', 'max': 255},
      'message': 'server english',
    });
    expect(
      apiErrorText(en, error),
      'Voucher name must be at most 255 characters',
    );
    expect(apiErrorText(vi, error), 'Tên voucher tối đa 255 ký tự');
  });

  test('keeps params in the right places', () {
    final error = _failed({
      'code': 'FILE_TOO_LARGE',
      'params': {'fileName': 'a.png', 'maxMb': 5},
    });
    expect(apiErrorText(en, error), 'a.png is larger than 5 MB');
  });

  test('keeps min and max in the right places', () {
    final error = _failed({
      'code': 'REVIEW_RATING_OUT_OF_RANGE',
      'params': {'min': 1, 'max': 5},
    });
    expect(apiErrorText(en, error), 'Rating must be from 1 to 5');
    expect(apiErrorText(vi, error), 'Điểm đánh giá phải từ 1 đến 5');
  });

  test('lists each invalid field', () {
    final error = _failed({
      'code': 'VALIDATION_FAILED',
      'fields': [
        {'field': 'email', 'rule': 'NotBlank', 'params': {}},
        {
          'field': 'password',
          'rule': 'Size',
          'params': {'min': 8, 'max': 72},
        },
      ],
    });
    expect(
      apiErrorText(en, error),
      'Email is required\nPassword must be 8 to 72 characters',
    );
  });

  test('never shows server or exception text', () {
    for (final error in [
      _failed({'message': 'server english'}),
      _failed({'code': 'SOMETHING_NEW', 'message': 'server english'}),
      _failed('<html>'),
      StateError('boom'),
    ]) {
      expect(apiErrorText(en, error), en.api_error_internal_error);
    }
  });

  test('says when the server cannot be reached', () {
    final error = DioException(
      requestOptions: RequestOptions(path: '/x'),
      type: DioExceptionType.connectionError,
    );
    expect(apiErrorText(en, error), en.api_error_network);
  });
}
