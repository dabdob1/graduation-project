import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/auth/forgot_password_screen.dart';
import 'package:flutter_application_test/screens/auth/login_screen.dart';
import 'package:flutter_application_test/screens/auth/otp_screen.dart';

void main() {
  testWidgets('Login recovery link opens Forgot Password and back returns', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const LoginScreen(),
        routes: {
          '/forgot-password': (_) => const ForgotPasswordScreen(),
          '/otp': (context) => OtpScreen(
            email: ModalRoute.of(context)!.settings.arguments! as String,
          ),
        },
      ),
    );
    await tester.tap(find.text('Forget password?'));
    await tester.pumpAndSettle();
    expect(find.text('Forget Password'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Forgot Password validates email and completes mock request', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const ForgotPasswordScreen(),
        routes: {
          '/otp': (context) => OtpScreen(
            email: ModalRoute.of(context)!.settings.arguments! as String,
          ),
        },
      ),
    );
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(
      find.text('Enter a valid email address to continue.'),
      findsOneWidget,
    );
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .hideCurrentSnackBar();
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'amina@example.com');
    await tester.tap(find.text('Continue'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(find.text('Enter OTP'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
