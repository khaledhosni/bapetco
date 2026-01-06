/// Provides validation functions used in forms.
class Validators {
  /// Ensures the value is not empty.
  static String? required(String? value, [String message = 'This field is required']) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  /// Ensures the value can be parsed as a number.
  static String? numeric(String? value, [String message = 'Invalid number']) {
    if (value == null || value.trim().isEmpty) return null;
    final num? parsed = num.tryParse(value.trim());
    if (parsed == null) {
      return message;
    }
    return null;
  }

  /// Ensures the value can be parsed as an integer.
  static String? integer(String? value, [String message = 'Invalid integer']) {
    if (value == null || value.trim().isEmpty) return null;
    final int? parsed = int.tryParse(value.trim());
    if (parsed == null) {
      return message;
    }
    return null;
  }
}