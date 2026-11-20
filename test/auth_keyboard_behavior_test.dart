import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_test/models/signup_details.dart';
import 'package:flutter_application_test/screens/auth/forgot_password_screen.dart';
import 'package:flutter_application_test/screens/auth/otp_screen.dart';
import 'package:flutter_application_test/screens/auth/reset_password_screen.dart';
import 'package:flutter_application_test/screens/auth/signup1_screen.dart';
import 'package:flutter_application_test/screens/auth/signup2_screen.dart';

const _details = SignUpDetails(
  fullName: 'Amina Hassan',
  phoneNumber: '+201012345678',
  age: '32',
  address: 'Cairo, Egypt',
);

void main() {
  testWidgets('auth forms stay stable and can scroll above the keyboard', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);

    final screens = [
      (
        screen: const SignUp1Screen(),
        title: 'Create Your Account',
        action: 'Next',
      ),
      (
        screen: const SignUp2Screen(details: _details),
        title: 'Almost There!',
        action: 'Sign up',
      ),
      (
        screen: const ForgotPasswordScreen(),
        title: 'Forget Password',
        action: 'Continue',
      ),
      (
        screen: const OtpScreen(email: 'amina@example.com'),
        title: 'Enter OTP',
        action: 'Continue',
      ),
      (
        screen: const ResetPasswordScreen(email: 'amina@example.com'),
        title: 'Reset Password',
        action: 'Submit',
      ),
    ];

    for (final screen in screens) {
      tester.view.viewInsets = FakeViewPadding.zero;
      await tester.pumpWidget(MaterialApp(home: screen.screen));
      await tester.pumpAndSettle();

      final title = find.text(screen.title);
      final topBeforeKeyboard = tester.getTopLeft(title).dy;
      tester.view.viewInsets = const FakeViewPadding(bottom: 280);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(tester.getTopLeft(title).dy, closeTo(topBeforeKeyboard, 0.1));
      expect(find.byType(SingleChildScrollView), findsOneWidget);

      final action = find.text(screen.action);
      final button = find
          .ancestor(of: action, matching: find.byType(FilledButton))
          .first;
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      expect(
        tester.getRect(button).bottom,
        lessThanOrEqualTo(812 - 280 + 1),
        reason: '${screen.title}: action should be above the keyboard',
      );
      expect(tester.takeException(), isNull, reason: screen.title);
    }
  });
}
