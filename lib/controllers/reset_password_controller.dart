import 'package:flutter/material.dart';

import '../models/reset_password.dart';
import '../services/mock_auth_service.dart';

/// Coordinates new password validation and the demo reset request.
class ResetPasswordController extends ChangeNotifier {
  ResetPasswordController({required this.email, MockAuthService? authService})
    : _authService = authService ?? MockAuthService();

  final String email;
  final MockAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscureNewPassword = true;
  bool obscureConfirmPassword = true;
  bool isSubmitting = false;

  String? validateConfirmation(String? value) =>
      ResetPasswordValidation.confirmPassword(
        value,
        newPasswordController.text,
      );

  void toggleNewPasswordVisibility() {
    obscureNewPassword = !obscureNewPassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword = !obscureConfirmPassword;
    notifyListeners();
  }

  Future<bool> submit() async {
    if (isSubmitting || !(formKey.currentState?.validate() ?? false)) {
      return false;
    }

    isSubmitting = true;
    notifyListeners();
    try {
      return await _authService.resetPassword(
        email: email,
        newPassword: newPasswordController.text,
      );
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
