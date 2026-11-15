import 'package:flutter/material.dart';
import 'widgets/patient_widgets.dart';

class PatientProfilePage extends StatelessWidget {
  const PatientProfilePage({super.key});

  @override
  Widget build(BuildContext context) => PatientScaffold(
    showBack: true,
    showNotification: true,
    body: const Center(
      child: Text(
        'Profile',
        style: TextStyle(
          color: patientBlue,
          fontSize: 28,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
