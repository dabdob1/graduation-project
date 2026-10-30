import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/auth/reset_password_screen.dart';

void main() {
  testWidgets('Reset Password matches the form design and toggles each field', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ResetPasswordScreen(email: 'amina@example.com')),
    );

    expect(find.text('Reset Password'), findsOneWidget);
    expect(find.text('New Password'), findsOneWidget);
    expect(find.text('Confirm new Password'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
    final fields = find.byType(EditableText);
    expect(
      tester.widgetList<EditableText>(fields).map((field) => field.obscureText),
      [true, true],
    );
    await tester.tap(find.bySemanticsLabel('Show password').first);
    await tester.pump();
    expect(
      tester.widgetList<EditableText>(fields).map((field) => field.obscureText),
      [false, true],
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Reset Password subtitle expands instead of being clipped', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const subtitle =
        "Create a new password to secure your account.\nMake sure it's strong and easy for you to remember.";
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(1.35)),
          child: ResetPasswordScreen(email: 'amina@example.com'),
        ),
      ),
    );

    expect(
      tester.getRect(find.byType(TextFormField).first).top,
      greaterThan(tester.getRect(find.text(subtitle)).bottom + 20),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('validates confirmation and returns to Login after mock reset', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const ResetPasswordScreen(email: 'amina@example.com'),
        routes: {'/login': (_) => const Scaffold(body: Text('Login screen'))},
      ),
    );
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'securePass1');
    await tester.enterText(fields.at(1), 'differentPass');
    await tester.tap(find.text('Submit'));
    await tester.pump();
    expect(find.text('Please check your new passwords.'), findsOneWidget);
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .hideCurrentSnackBar();
    await tester.pumpAndSettle();

    await tester.enterText(fields.at(1), 'securePass1');
    await tester.ensureVisible(find.text('Submit'));
    await tester.tap(find.text('Submit'));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('Login screen'), findsOneWidget);
    expect(
      find.text('Password reset successfully in demo mode.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('back arrow returns to the prior recovery step', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const ResetPasswordScreen(email: 'amina@example.com'),
                ),
              ),
              child: const Text('Open reset'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open reset'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Open reset'), findsOneWidget);
  });
}
