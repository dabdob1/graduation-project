import 'patient_profile.dart';

const demoPatientRecord = PatientProfile(
  fullName: 'Bishoy Ashraf',
  gender: 'Male',
  age: '41',
  phoneNumber: '01122334444',
  address: 'Villa 27 - El-Shrouk city - Cairo',
  medicalNotes: 'No comments',
  patientId: 'K12qk09kx66m',
  avatarAsset: 'assets/figma/patients/screens/patient_bishoy_list.png',
  detailAvatarAsset: 'assets/figma/patients/screens/patient_bishoy.png',
);

const demoPatients = <PatientProfile>[
  PatientProfile(
    fullName: 'Bishoy Ashraf',
    gender: 'Male',
    age: '72',
    phoneNumber: '01122334444',
    address: 'Villa 27 - El-Shrouk city - Cairo',
    medicalNotes: 'No comments',
    patientId: 'K12qk09kx66m',
    avatarAsset: 'assets/figma/patients/screens/patient_bishoy_list.png',
    detailAvatarAsset: 'assets/figma/patients/screens/patient_bishoy.png',
  ),
  PatientProfile(
    fullName: 'John Wahid',
    gender: 'Male',
    age: '70',
    phoneNumber: '01022334455',
    address: 'Cairo, Egypt',
    patientId: 'J70wHid002',
    avatarAsset: 'assets/figma/patients/screens/patient_john.png',
  ),
  PatientProfile(
    fullName: 'Samy Magdy',
    gender: 'Male',
    age: '66',
    phoneNumber: '01022334466',
    address: 'Cairo, Egypt',
    patientId: 'S66mGdy003',
    avatarAsset: 'assets/figma/patients/screens/patient_samy.png',
  ),
  PatientProfile(
    fullName: 'Charle Joseph',
    gender: 'Male',
    age: '77',
    phoneNumber: '01022334477',
    address: 'Cairo, Egypt',
    patientId: 'C77jSph004',
    avatarAsset: 'assets/figma/patients/screens/patient_charle.png',
  ),
];
