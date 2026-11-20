import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../controllers/patient_flow_controller.dart';
import '../../models/patient_demo_data.dart';
import '../../models/patient_profile.dart';
import 'widgets/patient_widgets.dart';

class AllPatientsPage extends StatefulWidget {
  const AllPatientsPage({super.key});

  @override
  State<AllPatientsPage> createState() => _AllPatientsPageState();
}

class _AllPatientsPageState extends State<AllPatientsPage> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    patientFlowController.addListener(_refresh);
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    patientFlowController.removeListener(_refresh);
    _searchController.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final patients = patientFlowController.patients.isEmpty
        ? demoPatients
        : patientFlowController.patients;
    final visible = patients
        .where((patient) => patient.fullName.toLowerCase().contains(_query))
        .toList();

    return PatientScaffold(
      showBack: true,
      showNotification: true,
      contentTop: 127,
      body: Column(
        children: [
          SizedBox(
            height: 47,
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: patientBlue, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search for patient',
                hintStyle: const TextStyle(color: patientMuted, fontSize: 14),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SvgPicture.asset(
                    '${patientAssetPath}screens/patient_search.svg',
                  ),
                ),
                filled: true,
                fillColor: const Color(0xFFE4F2FB),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: patientBlue),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          for (final patient in visible) ...[
            _PatientRow(patient: patient),
            const SizedBox(height: 16),
          ],
          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Text(
                'No patients found',
                style: TextStyle(color: patientMuted, fontSize: 14),
              ),
            ),
        ],
      ),
    );
  }
}

class _PatientRow extends StatelessWidget {
  const _PatientRow({required this.patient});

  final PatientProfile patient;

  @override
  Widget build(BuildContext context) {
    final avatar =
        patient.avatarAsset ?? '${patientAssetPath}patient_avatar.png';
    return Material(
      color: const Color(0xE6FFFFFF),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.pushNamed(
          context,
          '/patients/record',
          arguments: patient,
        ),
        child: SizedBox(
          height: 87,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                ClipOval(
                  child: Image.asset(
                    avatar,
                    width: 55,
                    height: 55,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patient.fullName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: patientBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Age : ${patient.age}    ${patient.gender}',
                        style: const TextStyle(
                          color: Color(0xB5353535),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const SizedBox(
                  width: 8,
                  height: 14,
                  child: ArrowIcon(asset: 'list_arrow_small.svg'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
