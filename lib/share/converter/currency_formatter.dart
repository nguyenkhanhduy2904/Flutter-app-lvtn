import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static final NumberFormat _vndFormat = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );

  static String format(Decimal? value) {
    if (value == null) return '—';

    return _vndFormat.format(value.toDouble());
  }
}
