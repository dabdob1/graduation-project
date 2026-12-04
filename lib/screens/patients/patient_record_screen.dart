import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../models/patient_demo_data.dart';
import '../../models/patient_profile.dart';
import 'widgets/patient_widgets.dart';

class PatientRecordScreen extends StatelessWidget {
  const PatientRecordScreen({this.patient, super.key});

  final PatientProfile? patient;

  @override
  Widget build(BuildContext context) {
    final record = _resolvePatient(patient);
    final avatar =
        record.detailAvatarAsset ??
        record.avatarAsset ??
        '${patientAssetPath}screens/patient_bishoy.png';

    return PatientScaffold(
      showBack: true,
      showNotification: true,
      contentTop: 108,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: SizedBox.square(
              dimension: 104,
              child: ClipOval(
                child: Image.asset(
                  avatar,
                  width: 104,
                  height: 104,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            record.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: patientBlue,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: record.patientId));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Patient ID copied')),
                );
              }
            },
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: patientBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'ID : ${record.patientId}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  SvgPicture.asset(
                    '${patientAssetPath}screens/detail_copy.svg',
                    width: 18,
                    height: 18,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: PatientAction(
                  label: 'Live Camera',
                  icon: '${patientAssetPath}camera.svg',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PatientAction(
                  label: 'Location',
                  icon: '${patientAssetPath}location.svg',
                  onTap: () => openPatientLocation(context, record.address),
                ),
              ),
            ],
          ),
          const SizedBox(height: 37),
          _RecordValue(label: 'Gender', value: _displayValue(record.gender)),
          _RecordValue(label: 'Age', value: _displayValue(record.age)),
          _RecordValue(
            label: 'Phone number',
            value: _displayValue(record.phoneNumber),
          ),
          _RecordValue(label: 'Address', value: _displayValue(record.address)),
          _RecordValue(
            label: 'Medical Notes',
            value: record.medicalNotes.isEmpty
                ? 'No comments'
                : record.medicalNotes,
            showDivider: false,
          ),
        ],
      ),
    );
  }
}

PatientProfile _resolvePatient(PatientProfile? patient) {
  if (patient == null) return demoPatientRecord;
  final isLegacyEmptyBishoy =
      patient.fullName == demoPatientRecord.fullName &&
      patient.patientId == demoPatientRecord.patientId &&
      patient.phoneNumber.trim().isEmpty &&
      patient.address.trim().isEmpty;
  return isLegacyEmptyBishoy ? demoPatientRecord : patient;
}

String _displayValue(String value) =>
    value.trim().isEmpty ? 'Not provided' : value;

class _RecordValue extends StatelessWidget {
  const _RecordValue({
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: showDivider ? 12 : 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: patientBlue,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF808080),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        if (showDivider) ...[
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 0.7, color: Color(0xFFD0D0D0)),
        ],
      ],
    ),
  );
}
