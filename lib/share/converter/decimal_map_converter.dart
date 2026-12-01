import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

class DecimalMapConverter
    implements JsonConverter<Map<String, Decimal>, Map<String, dynamic>> {
  const DecimalMapConverter();

  @override
  Map<String, Decimal> fromJson(Map<String, dynamic> json) {
    return json.map(
      (key, value) => MapEntry(key, Decimal.parse(value.toString())),
    );
  }

  @override
  Map<String, dynamic> toJson(Map<String, Decimal> object) {
    return object.map((key, value) => MapEntry(key, value.toString()));
  }
}
