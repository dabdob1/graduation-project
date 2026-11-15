import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/auth/login_screen.dart';

void main() {
  testWidgets('successful login opens the patient home page', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const LoginScreen(),
        routes: {
          '/patients': (_) => const Scaffold(body: Text('Patient home page')),
        },
      ),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'david@example.com');
    await tester.enterText(fields.at(1), 'password123');
    await tester.tap(find.text('Login'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Patient home page'), findsOneWidget);
    expect(find.text('Login'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
