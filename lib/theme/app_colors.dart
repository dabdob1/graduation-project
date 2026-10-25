import 'package:flutter/material.dart';

// Shared brand colors. Add new design colors here instead of duplicating hex values.
abstract final class AppColors {
  static const backgroundBlue = Color(0xFF5BB5E8);
  static const navy = Color(0xFF0F2A47);
  static const glowBlue = Color(0xFFBDEBFF);
  static const glowWhite = Color(0xFFDAF3FF);
  static const shadowBlue = Color(0xFF1F6FB2);
  static const shadowBlack = Color(0xFF080109);
  static const onboardingBackground = Color(0xFFF1F9FD);
  static const mutedText = Color(0xFF838383);
  // The Figma onboarding indicator uses the same pale blue for each marker.
  static const pageIndicator = Color(0xFFD2EAF7);
}
