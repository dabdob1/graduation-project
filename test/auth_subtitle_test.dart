import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/auth/widgets/auth_subtitle.dart';

void main() {
  testWidgets(
    'auth subtitles stay on two lines at narrow widths and larger text',
    (tester) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const subtitle =
          "Create a new password to secure your account.\nMake sure it's strong and easy for you to remember.";
      await tester.pumpWidget(
        const MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(1.4)),
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 273,
                  child: AuthSubtitle(text: subtitle),
                ),
              ),
            ),
          ),
        ),
      );

      final subtitleWidget = tester.widget<Text>(find.byType(Text));
      expect(subtitleWidget.data, subtitle);
      expect(subtitleWidget.maxLines, 2);
      expect(subtitleWidget.softWrap, isFalse);
      expect(find.byType(FittedBox), findsOneWidget);
      expect(tester.getSize(find.byType(FittedBox)).width, 273);
      expect(tester.takeException(), isNull);
    },
  );
}
