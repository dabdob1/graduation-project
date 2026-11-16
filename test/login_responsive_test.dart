import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/auth/login_screen.dart';

void main() {
  testWidgets('login layout fits common phone, tablet, and desktop sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const screenSizes = [
      Size(320, 480),
      Size(320, 568),
      Size(375, 812),
      Size(768, 1024),
      Size(1440, 900),
    ];

    for (final screenSize in screenSizes) {
      tester.view.physicalSize = screenSize;
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
      await tester.pump();

      expect(find.text('Welcome back'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Login'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'Size: $screenSize');
    }
  });

  testWidgets('login remains usable above a visible keyboard', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    tester.view.viewInsets = const FakeViewPadding(bottom: 270);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.tap(find.byType(TextFormField).first);
    await tester.showKeyboard(find.byType(TextFormField).first);
    await tester.pump();

    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
