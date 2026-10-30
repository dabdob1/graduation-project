import 'package:flutter/material.dart';

import '../models/signup_details.dart';
import '../services/mock_auth_service.dart';

/// Coordinates first-step sign-up validation and delegates to the auth service.
class SignUp1Controller extends ChangeNotifier {
  SignUp1Controller({MockAuthService? authService})
    : _authService = authService ?? MockAuthService();

  final MockAuthService _authService;
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();
  final addressController = TextEditingController();
  bool isSubmitting = false;

  Future<SignUpDetails?> submit() async {
    if (isSubmitting || !(formKey.currentState?.validate() ?? false)) {
      return null;
    }

    final details = SignUpDetails(
      fullName: fullNameController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      age: ageController.text.trim(),
      address: addressController.text.trim(),
    );
    isSubmitting = true;
    notifyListeners();
    try {
      return await _authService.continueSignUp(details) ? details : null;
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    ageController.dispose();
    addressController.dispose();
    super.dispose();
  }
}
