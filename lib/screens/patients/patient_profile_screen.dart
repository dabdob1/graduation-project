import 'package:flutter/material.dart';

import 'widgets/patient_widgets.dart';

class PatientProfilePage extends StatelessWidget {
  const PatientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scale = (MediaQuery.sizeOf(context).width / 375)
        .clamp(0.7, 1.0)
        .toDouble();
    return PatientScaffold(
      showCaregiverHeader: true,
      caregiverHeaderScale: scale,
      contentTop: 100 * scale,
      contentMaxWidth: 358 * scale,
      body: Column(
        children: [
          SizedBox(height: 40 * scale),
          ClipOval(
            child: Image.asset(
              '${patientAssetPath}screens/caregiver_large.png',
              width: 100 * scale,
              height: 100 * scale,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 16 * scale),
          Text(
            'David Usama',
            style: TextStyle(
              color: patientBlue,
              fontSize: 18 * scale,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 2 * scale),
          Text(
            'Davidusama20@gmail.com',
            style: TextStyle(
              color: Color(0xFF434242),
              fontSize: 16 * scale,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 40 * scale),
          _ProfileInformation(
            scale: scale,
            label: 'Phone number',
            value: '01122334444',
          ),
          _ProfileInformation(scale: scale, label: 'Age', value: '41'),
          _ProfileInformation(
            scale: scale,
            label: 'Address',
            value: 'Villa 27 - El-Shrouk city - Cairo',
          ),
        ],
      ),
      bottomNavigationBar: PatientBottomNavigation(
        onPatientTap: () => Navigator.pushNamed(context, '/patients'),
        onProfileTap: () => Navigator.pushNamed(context, '/patients/profile'),
        profileActive: true,
        redCallButton: true,
        scale: scale,
        patientIcon: 'assets/figma/patients/wheelchair_l.svg',
        profileIcon: 'assets/figma/patients/basil_user-s.svg',
        patientIconWidth: 18.7487,
        patientIconHeight: 24.8287,
        profileIconWidth: 21,
        profileIconHeight: 24,
        iconGap: 4,
      ),
    );
  }
}

class _ProfileInformation extends StatelessWidget {
  const _ProfileInformation({
    required this.label,
    required this.value,
    required this.scale,
  });

  final String label;
  final String value;
  final double scale;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 8 * scale),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: patientBlue,
            fontSize: 16 * scale,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 4 * scale),
        Text(
          value,
          style: TextStyle(
            color: Color(0xFF808080),
            fontSize: 16 * scale,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8 * scale),
        Divider(
          height: 1 * scale,
          thickness: 0.7 * scale,
          color: const Color(0xFFD0D0D0),
        ),
      ],
    ),
  );
}
