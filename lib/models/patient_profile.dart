class PatientProfile {
  const PatientProfile({
    required this.fullName,
    required this.gender,
    required this.age,
    required this.phoneNumber,
    required this.address,
    this.medicalNotes = '',
    this.patientId = 'K12qk09kx66m',
    this.email = '',
    this.avatarAsset,
    this.detailAvatarAsset,
  });

  final String fullName;
  final String gender;
  final String age;
  final String phoneNumber;
  final String address;
  final String medicalNotes;
  final String patientId;
  final String email;
  final String? avatarAsset;
  final String? detailAvatarAsset;
}
