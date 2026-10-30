import 'package:flutter/material.dart';

import '../services/mock_auth_service.dart';

/// Coordinates email validation and reset-code requests for password recovery.
class ForgotPasswordController extends ChangeNotifier {
  ForgotPasswordController({MockAuthService? authService})
    : _authService = authService ?? MockAuthService();

  final MockAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  bool isSubmitting = false;

  Future<bool> submit() async {
    if (isSubmitting || !(formKey.currentState?.validate() ?? false)) {
      return false;
    }

    isSubmitting = true;
    notifyListeners();
    try {
      return await _authService.requestPasswordReset(
        emailController.text.trim(),
      );
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
