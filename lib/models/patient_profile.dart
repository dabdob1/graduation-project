class PatientProfile {
  const PatientProfile({
    required this.fullName,
    required this.gender,
    required this.age,
    required this.phoneNumber,
    required this.address,
    this.medicalNotes = '',
  });

  final String fullName;
  final String gender;
  final String age;
  final String phoneNumber;
  final String address;
  final String medicalNotes;
}
