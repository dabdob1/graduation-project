import 'package:flutter/material.dart';
import '../../controllers/patient_flow_controller.dart';
import 'widgets/patient_widgets.dart';

class PatientHomePage extends StatefulWidget {
  const PatientHomePage({super.key});

  @override
  State<PatientHomePage> createState() => _PatientHomePageState();
}

class _PatientHomePageState extends State<PatientHomePage> {
  @override
  void initState() {
    super.initState();
    patientFlowController.addListener(_refresh);
  }

  @override
  void dispose() {
    patientFlowController.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) => PatientScaffold(
    body: Column(
      children: [
        SizedBox(
          width: patientPageWidth,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              '${patientAssetPath}patient_list_banner.png',
              width: patientPageWidth,
              height: 171,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: patientPageWidth,
          child: FilledButton(
            onPressed: () => Navigator.pushNamed(context, '/patients/add'),
            style: patientButtonStyle(),
            child: const Text('Add Patient'),
          ),
        ),
      ],
    ),
    showCaregiverHeader: true,
    contentTop: 124,
    bottomNavigationBar: PatientBottomNavigation(
      onPatientTap: () => Navigator.pushNamed(context, '/patients/list'),
      onProfileTap: () => Navigator.pushNamed(context, '/patients/profile'),
    ),
  );
}
