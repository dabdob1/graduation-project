import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/mock_auth_service.dart';

/// Coordinates OTP entry, keyboard focus, resend, and demo verification.
class OtpController extends ChangeNotifier {
  OtpController({required this.email, MockAuthService? authService})
    : _authService = authService ?? MockAuthService();

  final String email;
  final MockAuthService _authService;
  final codeControllers = List.generate(4, (_) => TextEditingController());
  final focusNodes = List.generate(4, (_) => FocusNode());
  bool isVerifying = false;
  bool isResending = false;

  String get code =>
      codeControllers.map((controller) => controller.text).join();

  void handleDigitChanged(int index, String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) {
      if (codeControllers[index].text.isNotEmpty) {
        codeControllers[index].clear();
      }
      if (index > 0) focusNodes[index - 1].requestFocus();
      notifyListeners();
      return;
    }

    final available = codeControllers.length - index;
    final count = digits.length < available ? digits.length : available;
    for (var offset = 0; offset < count; offset++) {
      final controller = codeControllers[index + offset];
      controller.value = TextEditingValue(
        text: digits[offset],
        selection: const TextSelection.collapsed(offset: 1),
      );
    }

    final lastChangedIndex = index + count - 1;
    if (lastChangedIndex < focusNodes.length - 1) {
      focusNodes[lastChangedIndex + 1].requestFocus();
    } else {
      focusNodes[lastChangedIndex].unfocus();
    }
    notifyListeners();
  }

  KeyEventResult handleKey(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        codeControllers[index].text.isEmpty &&
        index > 0) {
      focusNodes[index - 1].requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Future<bool> verify() async {
    if (isVerifying || code.length != codeControllers.length) return false;

    isVerifying = true;
    notifyListeners();
    try {
      return await _authService.verifyOtp(email: email, code: code);
    } finally {
      isVerifying = false;
      notifyListeners();
    }
  }

  Future<bool> resend() async {
    if (isResending) return false;
    isResending = true;
    notifyListeners();
    try {
      return await _authService.resendOtp(email);
    } finally {
      isResending = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    for (final controller in codeControllers) {
      controller.dispose();
    }
    for (final focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}
