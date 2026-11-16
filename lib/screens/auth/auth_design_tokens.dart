import 'package:flutter/material.dart';

/// Shared sizing and spacing values for the CareLoop authentication screens.
abstract final class AuthDesignTokens {
  static const referenceWidth = 375.0;
  static const referenceHeight = 812.0;
  static const loginFormWidth = 328.0;
  static const loginVerticalOffset = -15.5;
  static const minimumScreenScale = 0.85;

  static const loginLogoSlot = Size(106, 114);
  static const loginLogoArtwork = Size(134.434, 133.934);
  static const loginLogoOffset = Offset(-8.99, -16.52);
  static const headerLogoGap = 24.0;
  static const titleSlotHeight = 34.0;
  static const titleSize = 28.0;
  static const titleSubtitleGap = 8.0;

  static const fieldHeight = 50.0;
  static const fieldRadius = 10.0;
  static const fieldHorizontalPadding = 16.0;
  static const fieldIconGap = 16.0;
  static const fieldLabelHeight = 14.0;
  static const fieldLabelGap = 12.0;
  static const fieldFontSize = 14.0;
  static const emailIconSize = Size(20, 16);
  static const lockIconSize = Size(16, 18);
  static const visibilityIconSize = Size(20, 20);

  static const primaryButtonHeight = 43.0;
  static const primaryButtonRadius = 10.0;
  static const primaryButtonFontSize = 16.0;
  static const auxiliaryFontSize = 12.0;
}
