
final class Validators {
  // Phone: simple national format, 10 digits
  static final RegExp phoneRegExp = RegExp(r'^\d{10}$');
  // Email: RFC 5322 Official Standard (simplified)
  static final RegExp emailRegExp = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'
  );
  // Text limit: at least 2 chars, max 40 (example)
  static RegExp textLimitRegExp(int min, int max) =>
      RegExp('^.{$min,$max}\$');
  // Password: at least 8 chars, at least 1 letter and 1 number
  static final RegExp passwordRegExp =
  RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@\$!%*#?&]{8,}$');

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';
    if (!phoneRegExp.hasMatch(value)) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!emailRegExp.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validateText(String? value, {int min = 1, int max = 40}) {
    if (value == null || value.isEmpty) return 'Text is required';
    if (!textLimitRegExp(min, max).hasMatch(value)) {
      return 'Text must be between $min and $max characters';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (!passwordRegExp.hasMatch(value)) {
      return 'Password must be at least 8 characters and include a letter and a number';
    }
    return null;
  }
}
