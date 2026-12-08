import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../services/careloop_auth_service.dart';
import '../patients/patient_list_screen.dart';
import '../../theme/app_colors.dart';
import '../../widgets/decorative_glow.dart';
import '../../widgets/orbiting_care_loop_logo.dart';
import '../onboarding/onboarding_screen.dart';

// This is the app's first screen, shown briefly before the onboarding flow begins.
class SplashScreen extends StatefulWidget {
  // Creates the splash screen widget.
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _navigating = false;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    final user = await CareLoopAuthService.instance.restoreSession();
    if (!mounted || _navigating) return;
    _navigating = true;
    Navigator.of(context).pushReplacement<void, void>(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            user == null ? const OnboardingScreen() : const PatientListPage(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Builds the full splash layout with background glows, logo, and app name.
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          // Stack layers the soft background glows, shadow, and centered brand mark.
          return ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: AppColors.backgroundBlue),
                Positioned(
                  left: -width * .34,
                  top: -height * .39,
                  child: Transform.rotate(
                    angle: -.718,
                    child: DecorativeGlow(
                      width: width * 1.28,
                      height: height * 1.05,
                      color: AppColors.glowBlue.withValues(alpha: .35),
                    ),
                  ),
                ),
                Positioned(
                  right: -width * .62,
                  top: -height * .34,
                  child: Transform.rotate(
                    angle: -.19,
                    child: DecorativeGlow(
                      width: width * 1.23,
                      height: height * .78,
                      color: AppColors.glowWhite.withValues(alpha: .34),
                    ),
                  ),
                ),
                Positioned(
                  left: -width * .09,
                  bottom: -height * .12,
                  child: ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                    child: Container(
                      width: width * 1.23,
                      height: height * .17,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.elliptical(240, 70),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.shadowBlue, AppColors.shadowBlack],
                          stops: [0, .93],
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Displays the animated CareLoop brand logo in the center of the splash screen.
                      const OrbitingCareLoopLogo(),
                      const SizedBox(height: 24),
                      const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Care',
                              style: TextStyle(color: AppColors.navy),
                            ),
                            TextSpan(
                              text: 'Loop',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          // Explicitly keeps the Figma wordmark on Nunito.
                          fontFamily: 'Nunito',
                          fontSize: 32,
                          height: 1,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
