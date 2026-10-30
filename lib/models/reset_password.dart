import 'login_credentials.dart';

abstract final class ResetPasswordValidation {
  static String? password(String? value) => LoginValidation.password(value);

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return 'Confirm your new password';
    if (value != password) return 'Passwords do not match';
    return null;
  }
}
