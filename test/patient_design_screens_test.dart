import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_test/models/patient_demo_data.dart';
import 'package:flutter_application_test/models/patient_profile.dart';
import 'package:flutter_application_test/screens/notifications/notification_screen.dart';
import 'package:flutter_application_test/screens/patients/all_patients_screen.dart';
import 'package:flutter_application_test/screens/patients/patient_profile_screen.dart';
import 'package:flutter_application_test/screens/patients/patient_record_screen.dart';

void main() {
  testWidgets(
    'patient details display values and align all labels to the left',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 812);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(home: PatientRecordScreen(patient: demoPatientRecord)),
      );
      await tester.pumpAndSettle();

      expect(find.text('01122334444'), findsOneWidget);
      expect(find.text('Villa 27 - El-Shrouk city - Cairo'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Medical Notes')).dx,
        closeTo(tester.getTopLeft(find.text('Gender')).dx, 1),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('legacy Bishoy records use the complete Figma profile', (
    tester,
  ) async {
    final legacyRecord = PatientProfile(
      fullName: 'Bishoy Ashraf',
      gender: 'Male',
      age: '72',
      phoneNumber: '',
      address: '',
      patientId: 'K12qk09kx66m',
    );
    await tester.pumpWidget(
      MaterialApp(home: PatientRecordScreen(patient: legacyRecord)),
    );
    await tester.pumpAndSettle();

    expect(find.text('41'), findsOneWidget);
    expect(find.text('01122334444'), findsOneWidget);
    expect(find.text('Villa 27 - El-Shrouk city - Cairo'), findsOneWidget);
    expect(tester.getSize(find.byType(ClipOval).first), const Size(104, 104));
    expect(find.text('Not provided'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('patient design screens fit phone, tablet, and desktop widths', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final screens = <Widget>[
      const PatientProfilePage(),
      PatientRecordScreen(patient: demoPatientRecord),
      const NotificationPage(),
      const AllPatientsPage(),
    ];
    for (final size in [
      const Size(320, 568),
      const Size(393, 852),
      const Size(1024, 768),
    ]) {
      tester.view.physicalSize = size;
      for (final screen in screens) {
        await tester.pumpWidget(MaterialApp(home: screen));
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: '${screen.runtimeType} at $size',
        );
      }
    }
  });
}
