import 'package:flutter/material.dart';

import 'models/signup_details.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/signup1_screen.dart';
import 'screens/auth/signup2_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/auth/reset_password_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'theme/app_theme.dart';
import 'screens/patients/patient_home_screen.dart';
import 'screens/patients/patient_list_screen.dart';
import 'screens/patients/add_patient_screen.dart';
import 'screens/patients/patient_details_screen.dart';
import 'screens/patients/patient_profile_screen.dart';
import 'screens/patients/patient_record_screen.dart';
import 'screens/patients/all_patients_screen.dart';
import 'screens/notifications/notification_screen.dart';
import 'models/patient_profile.dart';

// Holds app-wide configuration and the first screen shown at launch.
class CareLoopApp extends StatelessWidget {
  const CareLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Care Loop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
      routes: {
        '/patients': (context) => const PatientHomePage(),
        '/patients/list': (context) => const PatientListPage(),
        '/patients/add': (context) => const AddPatientPage(),
        '/patients/profile': (context) => const PatientProfilePage(),
        '/patients/record': (context) => PatientRecordScreen(
          patient:
              ModalRoute.of(context)?.settings.arguments as PatientProfile?,
        ),
        '/patients/all': (context) => const AllPatientsPage(),
        '/notifications': (context) => const NotificationPage(),
        '/patients/details': (context) => const PatientDetailsFormPage(),
        '/login': (context) => const LoginScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/signup': (context) => const SignUp1Screen(),
        '/signup2': (context) => SignUp2Screen(
          details: ModalRoute.of(context)!.settings.arguments! as SignUpDetails,
        ),
        '/otp': (context) => OtpScreen(
          email: ModalRoute.of(context)!.settings.arguments! as String,
        ),
        '/reset-password': (context) => ResetPasswordScreen(
          email: ModalRoute.of(context)!.settings.arguments! as String,
        ),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/patients/add-new') {
          return MaterialPageRoute<void>(
            builder: (_) => const AddPatientPage(startNew: true),
          );
        }
        return null;
      },
    );
  }
}
