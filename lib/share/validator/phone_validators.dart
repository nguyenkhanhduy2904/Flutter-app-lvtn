/// Returns the normalized number, or null if it isn't a valid VN mobile number.
String? normalizeVnPhone(String input) {
  final cleaned = input.replaceAll(RegExp(r'[\s.\-()]'), '');
  // +84 / 84 prefix -> 0
  final local = cleaned.replaceFirst(RegExp(r'^(\+84|84)'), '0');
  return RegExp(r'^0[35789]\d{8}$').hasMatch(local) ? local : null;
}
