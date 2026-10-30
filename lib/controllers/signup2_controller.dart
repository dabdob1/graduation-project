import 'package:flutter/material.dart';

import '../models/login_credentials.dart';
import '../models/signup_account_credentials.dart';
import '../models/signup_details.dart';
import '../services/mock_auth_service.dart';

/// Coordinates credentials validation and account creation for sign-up step 2.
class SignUp2Controller extends ChangeNotifier {
  SignUp2Controller({required this.details, MockAuthService? authService})
    : _authService = authService ?? MockAuthService();

  final SignUpDetails details;
  final MockAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isSubmitting = false;

  String? validateConfirmation(String? value) =>
      SignUpAccountValidation.confirmPassword(value, passwordController.text);

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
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
      return await _authService.createAccount(
        details: details,
        credentials: LoginCredentials(
          email: emailController.text.trim(),
          password: passwordController.text,
        ),
      );
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
