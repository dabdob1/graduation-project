import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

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
  // Stores the timer used to wait a short time before switching to onboarding.
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    // Starts a 2-second delay so the splash screen remains visible before navigation.
    _navigationTimer = Timer(const Duration(seconds: 2), _openOnboarding);
  }

  // Navigates from the splash screen to the onboarding screen after the delay ends.
  void _openOnboarding() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement<void, void>(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const OnboardingScreen(),
        // Avoid showing both screens together during a web route fade.
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  void dispose() {
    // Cancels the delayed navigation if the screen is removed before it fires.
    _navigationTimer?.cancel();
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
