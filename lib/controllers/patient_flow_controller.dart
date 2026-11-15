import 'package:flutter/foundation.dart';

import '../models/patient_profile.dart';

/// Local presentation state for the post-signup patient setup flow.
class PatientFlowController extends ChangeNotifier {
  final List<PatientProfile> patients = <PatientProfile>[];

  void addPatient(PatientProfile patient) {
    patients.add(patient);
    notifyListeners();
  }
}

/// Shared patient setup state used by all patient screens.
final PatientFlowController patientFlowController = PatientFlowController();
