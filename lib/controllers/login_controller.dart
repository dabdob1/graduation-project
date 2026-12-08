import 'package:flutter/material.dart';

import '../models/login_credentials.dart';
import '../services/careloop_auth_service.dart';

/// Coordinates Login form state and delegates authentication to a service.
class LoginController extends ChangeNotifier {
  LoginController({CareLoopAuthService? authService})
    : _authService = authService ?? CareLoopAuthService.instance;

  final CareLoopAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isSubmitting = false;
  String? errorMessage;

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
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
      await _authService.signIn(
        LoginCredentials(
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
    super.dispose();
  }
}
