import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

// Reusable onboarding action button used for primary and secondary actions in the onboarding flow.
class OnboardingButton extends StatelessWidget {
  // Creates a button with the label, action callback, optional outline style, and fixed width.
  const OnboardingButton({
    required this.label,
    required this.onPressed,
    this.outlined = false,
    this.width = 327,
    super.key,
  });

  // Displays the text shown inside the button.
  final String label;

  // Runs when the user taps the button.
  final VoidCallback onPressed;

  // Switches between filled and outlined appearance.
  final bool outlined;

  // Sets the button width so it matches the onboarding layout spacing.
  final double width;

  @override
  Widget build(BuildContext context) {
    // Wraps the button in a fixed-size container to keep the onboarding controls consistent.
    return SizedBox(
      width: width,
      height: 43,
      child: outlined
          // Uses an outlined style for secondary actions like cancel or back.
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.shadowBlue,
                side: const BorderSide(color: AppColors.shadowBlue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(label, style: _labelStyle),
            )
          // Uses a filled style for primary actions like continue or next.
          : FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.shadowBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(label, style: _labelStyle),
            ),
    );
  }

  // Shared text styling used for all onboarding action labels.
  static const _labelStyle = TextStyle(
    fontFamily: 'Nunito',
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );
}

// Small skip control that lets users leave the onboarding flow without finishing.
class SkipButton extends StatelessWidget {
  // Creates a compact text button tied to a skip action callback.
  const SkipButton({required this.onPressed, super.key});

  // Stores the function triggered when the skip button is tapped.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Renders a compact text button styled to match the onboarding theme.
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.shadowBlue,
        padding: const EdgeInsets.all(8),
        minimumSize: const Size(49, 38),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: const Text(
        'Skip',
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
