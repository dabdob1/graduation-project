import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/auth/otp_screen.dart';
import 'package:flutter_application_test/screens/auth/reset_password_screen.dart';

void main() {
  testWidgets('OTP screen shows four boxes, continue, and resend', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const OtpScreen(email: 'amina@example.com'),
        routes: {
          '/reset-password': (context) => ResetPasswordScreen(
            email: ModalRoute.of(context)!.settings.arguments! as String,
          ),
        },
      ),
    );

    expect(find.text('Enter OTP'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(4));
    expect(find.text('Continue'), findsOneWidget);
    expect(
      find.text("Didn't get OTP ? Resend OTP", findRichText: true),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('OTP paste fills all cells and verifies through the mock', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const OtpScreen(email: 'amina@example.com'),
        routes: {
          '/reset-password': (context) => ResetPasswordScreen(
            email: ModalRoute.of(context)!.settings.arguments! as String,
          ),
        },
      ),
    );
    final fields = find.byType(TextField);
    await tester.enterText(fields.first, '1234');
    final otpValues = tester
        .widgetList<TextField>(fields)
        .map((field) => field.controller!.text)
        .toList();
    expect(otpValues, ['1', '2', '3', '4']);

    await tester.tap(find.text('Continue'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(find.text('Reset Password'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('OTP subtitle grows instead of clipping when it wraps', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const subtitle =
        "We've sent a verification code to your email. Enter\nthe code below to verify your identity and continue.";
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(1.35)),
          child: OtpScreen(email: 'amina@example.com'),
        ),
      ),
    );

    expect(
      tester.getRect(find.byType(TextField).first).top,
      greaterThan(tester.getRect(find.text(subtitle)).bottom + 20),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('resend requests another demo verification code', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: OtpScreen(email: 'amina@example.com')),
    );
    await tester.tap(
      find.text("Didn't get OTP ? Resend OTP", findRichText: true),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(
      find.text('A new verification code was sent in demo mode.'),
      findsOneWidget,
    );
  });
}
