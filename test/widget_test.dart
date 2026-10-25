import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_test/app.dart';
import 'package:flutter_application_test/screens/onboarding/onboarding_screen.dart';
import 'package:flutter_application_test/screens/onboarding/widgets/onboarding_controls.dart';
import 'package:flutter_application_test/screens/onboarding/widgets/onboarding_illustration.dart';
import 'package:flutter_application_test/screens/splash/splash_screen.dart';

void main() {
  testWidgets('shows splash before onboarding', (tester) async {
    await tester.pumpWidget(const CareLoopApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(OnboardingScreen), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Stay Connected'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('onboarding centers and fits common screen sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final size in [
      const Size(320, 568),
      const Size(415, 900),
      const Size(640, 850),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: 'Screen size: $size');
      expect(find.text('Next'), findsOneWidget);
      expect(
        tester.getSize(find.byType(AnimatedContainer).at(0)),
        const Size(24, 7),
      );
      expect(
        tester.getSize(find.byType(AnimatedContainer).at(1)),
        const Size(15, 7),
      );
      expect(
        tester.getSize(find.byType(AnimatedContainer).at(2)),
        const Size(15, 7),
      );
      for (var index = 0; index < 3; index++) {
        final marker = tester.widget<AnimatedContainer>(
          find.byType(AnimatedContainer).at(index),
        );
        expect(
          (marker.decoration! as BoxDecoration).color,
          const Color(0xFFD2EAF7),
        );
      }
      expect(
        tester.getCenter(find.byType(OnboardingIllustration)).dx,
        closeTo(size.width / 2, 1),
      );
      expect(
        tester.getCenter(find.byType(OnboardingButton)).dx,
        closeTo(size.width / 2, 1),
      );
    }
  });

  testWidgets('all onboarding pages retain centered controls', (tester) async {
    tester.view.physicalSize = const Size(415, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
    for (final title in [
      'Stay Connected',
      'Smart Fall Detection',
      'Quick Emergency Response',
    ]) {
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(tester.takeException(), isNull);
      expect(
        tester.getCenter(find.byType(OnboardingIllustration)).dx,
        closeTo(415 / 2, 1),
      );
      expect(
        tester.getCenter(find.byType(OnboardingButton).last).dx,
        closeTo(415 / 2, 1),
      );

      if (title != 'Quick Emergency Response') {
        await tester.tap(find.text('Next'));
      }
    }
  });
}
