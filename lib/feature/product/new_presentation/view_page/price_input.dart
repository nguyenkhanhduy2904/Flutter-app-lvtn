import 'package:decimal/decimal.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

final _digitsOnly = RegExp(r'^\d+$');
final _vnd = NumberFormat.currency(
  locale: 'vi_VN',
  symbol: '₫',
  decimalDigits: 0,
);

/// "1000000" -> "1.000.000"
String groupThousands(String digits) =>
    digits.replaceAll(RegExp(r'\B(?=(\d{3})+$)'), '.');

String stripGrouping(String text) => text.replaceAll('.', '');

/// Accepts digits only and adds the thousands dots while typing.
class ThousandsFormatter extends TextInputFormatter {
  const ThousandsFormatter();

  static final _nonDigits = RegExp(r'\D');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = groupThousands(newValue.text.replaceAll(_nonDigits, ''));

    // keep the cursor after the same number of digits
    final end = newValue.selection.end.clamp(0, newValue.text.length);
    var digitsLeft = newValue.text
        .substring(0, end)
        .replaceAll(_nonDigits, '')
        .length;
    var offset = 0;
    while (offset < text.length && digitsLeft > 0) {
      if (text[offset] != '.') digitsLeft--;
      offset++;
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}

/// VND has no decimals, and "50.000" would otherwise parse as 50.
bool hasSeparator(String raw) => raw.contains('.') || raw.contains(',');

/// The price typed in [raw], or null if it isn't plain digits.
Decimal? parsePrice(String raw) {
  final text = raw.trim();
  return _digitsOnly.hasMatch(text) ? Decimal.parse(text) : null;
}

/// [raw] shown as money, or null if it isn't a valid price.
String? formatPrice(String raw) {
  final price = parsePrice(raw);
  return price == null ? null : _vnd.format(price.toDouble());
}
