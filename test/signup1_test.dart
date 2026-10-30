import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/models/signup_details.dart';
import 'package:flutter_application_test/screens/auth/signup1_screen.dart';
import 'package:flutter_application_test/screens/auth/signup2_screen.dart';

void main() {
  testWidgets('sign-up route shows the Figma first-step fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pushNamed('/signup'),
                child: const Text('Open sign up'),
              ),
            ),
          ),
        ),
        routes: {
          '/signup': (_) => const SignUp1Screen(),
          '/signup2': (_) => SignUp2Screen(
            details: const SignUpDetails(
              fullName: 'Amina Hassan',
              phoneNumber: '+201012345678',
              age: '32',
              address: 'Cairo, Egypt',
            ),
          ),
        },
      ),
    );

    await tester.tap(find.text('Open sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Create Your Account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Age'), findsOneWidget);
    expect(find.text('Address'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sign-up validates details and advances to step two', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const SignUp1Screen(),
        routes: {
          '/signup2': (_) => SignUp2Screen(
            details: const SignUpDetails(
              fullName: 'Amina Hassan',
              phoneNumber: '+201012345678',
              age: '32',
              address: 'Cairo, Egypt',
            ),
          ),
        },
      ),
    );
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(
      find.text('Please check the information you entered.'),
      findsOneWidget,
    );
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .hideCurrentSnackBar();
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    for (var index = 0; index < 4; index++) {
      await tester.enterText(
        fields.at(index),
        ['Amina Hassan', '+201012345678', '32', 'Cairo, Egypt'][index],
      );
    }
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.byType(SignUp2Screen), findsOneWidget);
    expect(find.text('Almost There!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
