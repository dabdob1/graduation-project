import 'package:flutter/material.dart';
import '../../controllers/patient_flow_controller.dart';
import 'widgets/patient_widgets.dart';

class PatientListPage extends StatefulWidget {
  const PatientListPage({super.key});

  @override
  State<PatientListPage> createState() => _PatientListPageState();
}

class _PatientListPageState extends State<PatientListPage> {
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
  Widget build(BuildContext context) {
    final patients = patientFlowController.patients;
    return PatientScaffold(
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'My Patients',
                  style: TextStyle(
                    color: patientNavy,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.pushNamed(context, '/patients/all'),
                  child: const Row(
                    children: [
                      Text(
                        'View all',
                        style: TextStyle(
                          color: Color(0xFF6B6B6B),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      SizedBox(
                        width: 6,
                        height: 10,
                        child: ArrowIcon(asset: 'list_arrow.svg'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (patients.isEmpty)
            const PatientListCard()
          else
            for (final patient in patients.take(2))
              PatientListCard(patient: patient),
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
        onPatientTap: () => Navigator.pushNamed(context, '/patients'),
        onProfileTap: () => Navigator.pushNamed(context, '/patients/profile'),
        patientActive: true,
      ),
    );
  }
}
