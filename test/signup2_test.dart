import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/models/signup_details.dart';
import 'package:flutter_application_test/screens/auth/signup2_screen.dart';

const _details = SignUpDetails(
  fullName: 'Amina Hassan',
  phoneNumber: '+201012345678',
  age: '32',
  address: 'Cairo, Egypt',
);

void main() {
  testWidgets(
    'SignUp 2 shows the Figma fields and independent visibility toggles',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(home: SignUp2Screen(details: _details)),
      );

      expect(find.text('Almost There!'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Confirm Password'), findsOneWidget);
      expect(find.text('Sign up'), findsOneWidget);

      final fields = find.byType(EditableText);
      expect(
        tester
            .widgetList<EditableText>(fields)
            .map((field) => field.obscureText),
        [false, true, true],
      );

      await tester.tap(find.bySemanticsLabel('Show password').first);
      await tester.pump();
      expect(
        tester
            .widgetList<EditableText>(fields)
            .map((field) => field.obscureText),
        [false, false, true],
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('validates credentials and completes local mock sign-up', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const SignUp2Screen(details: _details),
        routes: {
          '/patients': (_) => const Scaffold(body: Text('Patient home page')),
        },
      ),
    );
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'amina@example.com');
    await tester.enterText(fields.at(1), 'securePass1');
    await tester.enterText(fields.at(2), 'differentPass');
    await tester.tap(find.text('Sign up'));
    await tester.pump();
    expect(find.text('Please check your email and passwords.'), findsOneWidget);
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .hideCurrentSnackBar();
    await tester.pumpAndSettle();

    await tester.enterText(fields.at(2), 'securePass1');
    await tester.ensureVisible(find.text('Sign up'));
    await tester.tap(find.text('Sign up'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();

    expect(find.text('Patient home page'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('back arrow returns to the prior sign-up step', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SignUp2Screen(details: _details),
                ),
              ),
              child: const Text('Open second step'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open second step'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Open second step'), findsOneWidget);
  });
}
