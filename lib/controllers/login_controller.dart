import 'package:flutter/material.dart';

import '../models/login_credentials.dart';
import '../services/mock_auth_service.dart';

/// Coordinates Login form state and delegates authentication to a service.
class LoginController extends ChangeNotifier {
  LoginController({MockAuthService? authService})
    : _authService = authService ?? MockAuthService();

  final MockAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isSubmitting = false;

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<bool> submit() async {
    if (isSubmitting || !(formKey.currentState?.validate() ?? false)) {
      return false;
    }

    isSubmitting = true;
    notifyListeners();
    try {
      return await _authService.signIn(
        LoginCredentials(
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
    super.dispose();
  }
}
