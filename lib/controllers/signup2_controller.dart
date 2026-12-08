import 'package:flutter/material.dart';

import '../models/login_credentials.dart';
import '../models/signup_account_credentials.dart';
import '../models/signup_details.dart';
import '../services/careloop_auth_service.dart';

/// Coordinates credentials validation and account creation for sign-up step 2.
class SignUp2Controller extends ChangeNotifier {
  SignUp2Controller({required this.details, CareLoopAuthService? authService})
    : _authService = authService ?? CareLoopAuthService.instance;

  final SignUpDetails details;
  final CareLoopAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isSubmitting = false;
  String? errorMessage;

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
    errorMessage = null;
    notifyListeners();
    try {
      await _authService.register(
        details: details,
        credentials: LoginCredentials(
          email: emailController.text.trim(),
          password: passwordController.text,
        ),
      );
      return true;
    } on AuthApiException catch (error) {
      errorMessage = error.message;
      return false;
    } on Exception {
      errorMessage = 'Could not save the login session securely.';
      return false;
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
