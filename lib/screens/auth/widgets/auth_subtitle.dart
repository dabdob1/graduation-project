import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

/// Renders the complete subtitle on exactly two lines, scaling it only if needed.
class AuthSubtitle extends StatelessWidget {
  const AuthSubtitle({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          maxLines: 2,
          softWrap: false,
          textScaler: TextScaler.noScaling,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Nunito',
            color: AppColors.mutedText,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.25,
          ),
        ),
      ),
    );
  }
}
