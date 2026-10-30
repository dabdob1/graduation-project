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

// Holds app-wide configuration and the first screen shown at launch.
class CareLoopApp extends StatelessWidget {
  const CareLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareLoop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
      routes: {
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
    );
  }
}
