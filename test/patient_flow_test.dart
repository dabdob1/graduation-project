import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_test/screens/patients/patient_pages.dart';

void main() {
  testWidgets('signup continuation reaches the new patient details page', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _loadNunito();

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'Nunito'),
        home: const PatientHomePage(),
        routes: {
          '/patients/add': (_) => const AddPatientPage(),
          '/patients/list': (_) => const PatientListPage(),
          '/patients/details': (_) => const PatientDetailsFormPage(),
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('David Usama'), findsOneWidget);
    await tester.tap(find.text('Add Patient'));
    await tester.pumpAndSettle();
    expect(find.text('Existing Patient'), findsOneWidget);

    await tester.tap(find.text('New Patient'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '192.168.1.2');
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Upload Photo'), findsOneWidget);
    expect(find.text('Medical Notes'), findsOneWidget);
  });

  testWidgets('existing patient form validates and returns to patient list', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _loadNunito();

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(fontFamily: 'Nunito'),
        home: const AddPatientPage(),
        routes: {'/patients/list': (_) => const PatientListPage()},
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add').last);
    await tester.pumpAndSettle();
    expect(find.text('This field is required'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'CARE-102');
    await tester.tap(find.text('Add').last);
    await tester.pumpAndSettle();
    expect(find.text('My Patients'), findsOneWidget);
    expect(find.text('Bishoy Ashraf'), findsOneWidget);
  });

  testWidgets('the entire long patient form scrolls as one page', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: PatientDetailsFormPage()));
    await tester.pumpAndSettle();

    final title = find.text('Add Patient').first;
    final initialTop = tester.getTopLeft(title).dy;
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -240),
    );
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(title).dy, lessThan(initialTop));
    expect(tester.takeException(), isNull);
  });
}

Future<void> _loadNunito() async {
  final loader = FontLoader('Nunito')
    ..addFont(rootBundle.load('assets/fonts/Nunito-Variable.ttf'));
  await loader.load();
}
